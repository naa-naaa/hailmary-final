from __future__ import annotations

import json
import re
import shutil
import uuid
from datetime import date, datetime, timedelta, timezone
from pathlib import Path

from fastapi import UploadFile
from sqlalchemy import and_, func, select
from sqlalchemy.orm import Session

from models import Alert, Medicine, MedicineLog, Patient, Report, SymptomEntry, TPSRecord, Xray
from services.orchestrator import orchestrator


DEFAULT_PATIENT_ID = 1
BACKEND_DIR = Path(__file__).resolve().parents[1]
DATA_DIR = BACKEND_DIR / "data"
UPLOAD_DIR = DATA_DIR / "uploads"
OUTPUT_DIR = DATA_DIR / "outputs"
UPLOAD_DIR.mkdir(parents=True, exist_ok=True)
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)


def dumps(value) -> str:
    return json.dumps(value, default=str)


def loads(value: str | None, default):
    if not value:
        return default
    return json.loads(value)


def save_upload_file(upload: UploadFile, patient_id: int, category: str) -> Path:
    suffix = Path(upload.filename or "").suffix.lower()
    filename = f"{uuid.uuid4().hex}{suffix}"
    target_dir = UPLOAD_DIR / str(patient_id) / category
    target_dir.mkdir(parents=True, exist_ok=True)
    target = target_dir / filename
    with target.open("wb") as out:
        shutil.copyfileobj(upload.file, out)
    return target


def ensure_patient(db: Session, patient_id: int) -> Patient:
    patient = db.get(Patient, patient_id)
    if patient is None:
        if patient_id == DEFAULT_PATIENT_ID:
            patient = Patient(id=DEFAULT_PATIENT_ID, external_id="DEFAULT_PATIENT_1", name="Default Patient")
            db.add(patient)
            db.commit()
            db.refresh(patient)
            return patient
        raise ValueError(f"Patient not found: {patient_id}")
    return patient


def symptom_score(symptoms: dict | None) -> float | None:
    if not symptoms:
        return None
    weighted = {
        "cough": 12,
        "fever": 12,
        "night_sweats": 16,
        "weight_loss": 18,
        "chest_pain": 14,
        "fatigue": 8,
        "shortness_of_breath": 14,
        "blood_in_sputum": 22,
    }
    score = 0.0
    for key, weight in weighted.items():
        value = symptoms.get(key)
        if isinstance(value, bool):
            score += weight if value else 0
        elif isinstance(value, (int, float)):
            score += weight * max(0.0, min(1.0, float(value) / 10.0))
    free_text = str(symptoms.get("notes", "")).lower()
    for key, weight in weighted.items():
        if re.sub("_", " ", key) in free_text:
            score += weight * 0.5
    return round(min(score, 100.0), 2)


def adherence_percentage(db: Session, patient_id: int, days: int = 7) -> float | None:
    since = date.today() - timedelta(days=days - 1)
    rows = db.execute(
        select(MedicineLog)
        .join(Medicine)
        .where(and_(Medicine.patient_id == patient_id, MedicineLog.date >= since))
    ).scalars().all()
    if not rows:
        return None
    taken = sum(1 for row in rows if row.taken)
    return round((taken / len(rows)) * 100, 2)


def latest_xray(db: Session, patient_id: int) -> Xray | None:
    return db.execute(
        select(Xray).where(Xray.patient_id == patient_id).order_by(Xray.created_at.desc())
    ).scalars().first()


def latest_report(db: Session, patient_id: int) -> Report | None:
    return db.execute(
        select(Report).where(Report.patient_id == patient_id).order_by(Report.created_at.desc())
    ).scalars().first()


def latest_symptoms(db: Session, patient_id: int) -> SymptomEntry | None:
    return db.execute(
        select(SymptomEntry).where(SymptomEntry.patient_id == patient_id).order_by(SymptomEntry.recorded_at.desc())
    ).scalars().first()


def latest_spo2_entry(db: Session, patient_id: int) -> SymptomEntry | None:
    return db.execute(
        select(SymptomEntry)
        .where(SymptomEntry.patient_id == patient_id, SymptomEntry.spo2.is_not(None))
        .order_by(SymptomEntry.recorded_at.desc())
    ).scalars().first()


def latest_symptom_score_entry(db: Session, patient_id: int) -> SymptomEntry | None:
    return db.execute(
        select(SymptomEntry)
        .where(
            SymptomEntry.patient_id == patient_id,
            (SymptomEntry.symptom_score.is_not(None) | SymptomEntry.severity_score.is_not(None)),
        )
        .order_by(SymptomEntry.recorded_at.desc())
    ).scalars().first()


def latest_tps_record(db: Session, patient_id: int) -> TPSRecord | None:
    return db.execute(
        select(TPSRecord).where(TPSRecord.patient_id == patient_id).order_by(TPSRecord.created_at.desc())
    ).scalars().first()


def previous_values(db: Session, patient_id: int) -> dict:
    spo2_rows = db.execute(
        select(SymptomEntry)
        .where(SymptomEntry.patient_id == patient_id, SymptomEntry.spo2.is_not(None))
        .order_by(SymptomEntry.recorded_at.desc())
        .limit(2)
    ).scalars().all()
    tps_rows = db.execute(
        select(TPSRecord)
        .where(TPSRecord.patient_id == patient_id, TPSRecord.tps_score.is_not(None))
        .order_by(TPSRecord.created_at.desc())
        .limit(2)
    ).scalars().all()
    return {
        "previous_spo2": spo2_rows[1].spo2 if len(spo2_rows) > 1 else None,
        "previous_tps": tps_rows[1].tps_score if len(tps_rows) > 1 else None,
    }


def public_output_url(path: str | None) -> str | None:
    if not path:
        return None
    name = Path(path).name
    return f"/outputs/{name}"


def upsert_medicines_from_report(db: Session, patient_id: int, report_id: int, medicines: list[dict]) -> None:
    for item in medicines:
        name = (item.get("name") or "").strip()
        if not name:
            continue
        existing = db.execute(
            select(Medicine).where(
                and_(
                    Medicine.patient_id == patient_id,
                    func.lower(Medicine.name) == name.lower(),
                    Medicine.active.is_(True),
                )
            )
        ).scalars().first()
        if existing:
            existing.dosage = item.get("dosage") or existing.dosage
            existing.timing = item.get("timing") or existing.timing
            existing.source_report_id = report_id
        else:
            db.add(Medicine(
                patient_id=patient_id,
                name=name,
                dosage=item.get("dosage"),
                timing=item.get("timing"),
                source_report_id=report_id,
            ))


def analyze_and_store_uploads(
    db: Session,
    patient_id: int,
    xray_file: UploadFile | None,
    prescription_pdf: UploadFile | None,
    report_files: list[UploadFile] | None,
    symptoms: dict | None,
) -> dict:
    patient_id = DEFAULT_PATIENT_ID
    ensure_patient(db, patient_id)
    xray_record = None
    report_records: list[Report] = []

    if xray_file and xray_file.filename:
        xray_path = save_upload_file(xray_file, patient_id, "xrays")
        xray_result = orchestrator.analyze_xray(str(xray_path))
        print("Saving TB:", xray_result.get("tb_score"))
        xray_record = Xray(
            patient_id=patient_id,
            original_filename=xray_file.filename,
            file_path=str(xray_path),
            heatmap_path=xray_result.get("heatmap_path"),
            tb_score=xray_result.get("tb_score"),
            confidence=xray_result.get("confidence"),
            severity=xray_result.get("severity"),
            prediction=xray_result.get("prediction"),
            findings_json=dumps(xray_result),
            analyzed_at=datetime.now(timezone.utc),
        )
        db.add(xray_record)
        db.flush()
        db.refresh(xray_record)

    all_pdfs = []
    if prescription_pdf and prescription_pdf.filename:
        all_pdfs.append(("prescription", prescription_pdf))
    for report in report_files or []:
        if report and report.filename:
            all_pdfs.append(("medical_report", report))

    for report_type, upload in all_pdfs:
        pdf_path = save_upload_file(upload, patient_id, "reports")
        parsed = orchestrator.analyze_pdf(str(pdf_path))
        report_record = Report(
            patient_id=patient_id,
            report_type=report_type,
            original_filename=upload.filename,
            file_path=str(pdf_path),
            extracted_text=parsed.get("extracted_text"),
            key_values_json=dumps({
                "key_values": parsed.get("key_values"),
                "test_results": parsed.get("test_results"),
                "patient_info": parsed.get("patient_info"),
            }),
            report_score=parsed.get("report_score"),
            severity=parsed.get("severity"),
            tb_prediction=parsed.get("tb_prediction"),
            parsed_at=datetime.now(timezone.utc),
        )
        db.add(report_record)
        db.flush()
        upsert_medicines_from_report(db, patient_id, report_record.id, parsed.get("medicines", []))
        report_records.append(report_record)

    if symptoms:
        score = symptom_score(symptoms)
        print("Saving Symptom Score:", score)
        db.add(SymptomEntry(
            patient_id=patient_id,
            symptoms_json=dumps(symptoms),
            symptom_score=score,
            severity_score=score,
            recorded_at=datetime.now(timezone.utc),
        ))

    db.commit()
    if xray_record is not None:
        db.refresh(xray_record)
    for report_record in report_records:
        db.refresh(report_record)
    print("Committed upload data for patient:", patient_id)
    store_tps_snapshot(db, patient_id)
    create_alerts(db, patient_id)
    return dashboard_payload(db, patient_id)


def store_tps_snapshot(db: Session, patient_id: int) -> TPSRecord:
    xray = latest_xray(db, patient_id)
    report = latest_report(db, patient_id)
    symptoms = latest_symptom_score_entry(db, patient_id)
    adherence = adherence_percentage(db, patient_id)
    tps = orchestrator.calculate_tps(
        xray_score=xray.tb_score if xray else None,
        symptom_score=(symptoms.symptom_score if symptoms and symptoms.symptom_score is not None else symptoms.severity_score if symptoms else None),
        report_score=report.report_score if report else None,
        adherence_percentage=adherence,
    )
    print("Saving TPS:", tps["tps"])
    record = TPSRecord(
        patient_id=patient_id,
        tps_score=tps["tps"],
        status=tps["status"],
        breakdown_json=dumps(tps["breakdown"]),
    )
    db.add(record)
    db.commit()
    db.refresh(record)
    return record


def save_spo2(
    db: Session,
    patient_id: int,
    spo2: float,
    heart_rate: float | None = None,
    symptoms: dict | None = None,
) -> dict:
    patient_id = DEFAULT_PATIENT_ID
    ensure_patient(db, patient_id)
    payload = symptoms or {"source": "spo2_monitor"}
    print("Saving SpO2:", spo2)
    entry = SymptomEntry(
        patient_id=patient_id,
        symptoms_json=dumps(payload),
        spo2=spo2,
        heart_rate=heart_rate,
        recorded_at=datetime.now(timezone.utc),
    )
    db.add(entry)
    db.commit()
    db.refresh(entry)
    store_tps_snapshot(db, patient_id)
    return dashboard_payload(db, patient_id)


def dashboard_payload(db: Session, patient_id: int) -> dict:
    patient_id = DEFAULT_PATIENT_ID
    ensure_patient(db, patient_id)
    xray = latest_xray(db, patient_id)
    report = latest_report(db, patient_id)
    symptoms = latest_symptom_score_entry(db, patient_id)
    spo2_entry = latest_spo2_entry(db, patient_id)
    adherence = adherence_percentage(db, patient_id)
    tps_record = latest_tps_record(db, patient_id)
    print("Fetching TB:", xray.tb_score if xray else None)
    print("Fetching TPS:", tps_record.tps_score if tps_record else None)
    print("Fetching SpO2:", spo2_entry.spo2 if spo2_entry else None)
    fallback_tps = orchestrator.calculate_tps(
        xray_score=xray.tb_score if xray else None,
        symptom_score=(symptoms.symptom_score if symptoms and symptoms.symptom_score is not None else symptoms.severity_score if symptoms else None),
        report_score=report.report_score if report else None,
        adherence_percentage=adherence,
    )
    tps_score = tps_record.tps_score if tps_record else fallback_tps["tps"]
    tps_status = tps_record.status if tps_record else fallback_tps["status"]
    tps_breakdown = loads(tps_record.breakdown_json, {}) if tps_record else fallback_tps["breakdown"]
    previous = previous_values(db, patient_id)
    alerts = db.execute(
        select(Alert).where(Alert.patient_id == patient_id).order_by(Alert.created_at.desc()).limit(10)
    ).scalars().all()
    sources = {
        "tb_score": "real" if xray and xray.tb_score is not None else "missing",
        "tps": "real" if tps_record and tps_record.tps_score is not None else "computed" if tps_score is not None else "missing",
        "spo2": "real" if spo2_entry and spo2_entry.spo2 is not None else "missing",
        "symptom_score": "real" if symptoms and (symptoms.symptom_score is not None or symptoms.severity_score is not None) else "missing",
        "heatmap_url": "real" if xray and xray.heatmap_path else "missing",
    }
    return {
        "patient_id": patient_id,
        "tb_score": xray.tb_score if xray else None,
        "tps": tps_score,
        "tps_score": tps_score,
        "tps_status": tps_status,
        "spo2": spo2_entry.spo2 if spo2_entry else None,
        "heart_rate": spo2_entry.heart_rate if spo2_entry else None,
        "symptom_score": (symptoms.symptom_score if symptoms and symptoms.symptom_score is not None else symptoms.severity_score if symptoms else None),
        "previous_spo2": previous["previous_spo2"],
        "previous_tps": previous["previous_tps"],
        "heatmap_url": public_output_url(xray.heatmap_path if xray else None),
        "latest_xray": serialize_xray(xray) if xray else None,
        "latest_report": serialize_report(report) if report else None,
        "symptoms": serialize_symptoms(symptoms) if symptoms else None,
        "adherence_percentage": adherence,
        "breakdown": tps_breakdown,
        "sources": sources,
        "trends": trends_payload(db, patient_id),
        "alerts": [serialize_alert(alert) for alert in alerts],
    }


def trends_payload(db: Session, patient_id: int) -> dict:
    xrays = db.execute(select(Xray).where(Xray.patient_id == patient_id).order_by(Xray.created_at)).scalars().all()
    symptoms = db.execute(select(SymptomEntry).where(SymptomEntry.patient_id == patient_id).order_by(SymptomEntry.recorded_at)).scalars().all()
    meds = db.execute(
        select(MedicineLog)
        .join(Medicine)
        .where(Medicine.patient_id == patient_id)
        .order_by(MedicineLog.date)
    ).scalars().all()
    adherence_by_day = {}
    for log in meds:
        bucket = adherence_by_day.setdefault(log.date.isoformat(), {"taken": 0, "total": 0})
        bucket["taken"] += 1 if log.taken else 0
        bucket["total"] += 1
    return {
        "tb_scores": [{"date": row.created_at.isoformat(), "value": row.tb_score} for row in xrays if row.tb_score is not None],
        "symptom_severity": [{"date": row.recorded_at.isoformat(), "value": row.severity_score} for row in symptoms if row.severity_score is not None],
        "spo2": [{"date": row.recorded_at.isoformat(), "value": row.spo2} for row in symptoms if row.spo2 is not None],
        "adherence": [
            {"date": day, "value": round((item["taken"] / item["total"]) * 100, 2)}
            for day, item in sorted(adherence_by_day.items())
            if item["total"]
        ],
    }


def create_alerts(db: Session, patient_id: int) -> None:
    xrays = db.execute(
        select(Xray).where(Xray.patient_id == patient_id, Xray.tb_score.is_not(None)).order_by(Xray.created_at.desc()).limit(2)
    ).scalars().all()
    if len(xrays) == 2 and xrays[0].tb_score is not None and xrays[1].tb_score is not None:
        if xrays[0].tb_score - xrays[1].tb_score >= 5:
            db.add(Alert(patient_id=patient_id, type="tb_score_increase", severity="high", message="TB score increased by 5 or more points."))

    adherence = adherence_percentage(db, patient_id)
    if adherence is not None and adherence < 80:
        db.add(Alert(patient_id=patient_id, type="adherence_drop", severity="medium", message="Medication adherence is below 80%."))

    symptoms = db.execute(
        select(SymptomEntry)
        .where(SymptomEntry.patient_id == patient_id, SymptomEntry.severity_score.is_not(None))
        .order_by(SymptomEntry.recorded_at.desc())
        .limit(2)
    ).scalars().all()
    if len(symptoms) == 2 and symptoms[0].severity_score - symptoms[1].severity_score >= 10:
        db.add(Alert(patient_id=patient_id, type="symptoms_worsened", severity="medium", message="Symptom severity increased by 10 or more points."))
    db.commit()


def refresh_patient(db: Session, patient_id: int) -> dict:
    patient_id = DEFAULT_PATIENT_ID
    ensure_patient(db, patient_id)
    changed = False
    xray = latest_xray(db, patient_id)
    if xray and xray.analyzed_at is None:
        result = orchestrator.analyze_xray(xray.file_path)
        xray.heatmap_path = result.get("heatmap_path")
        xray.tb_score = result.get("tb_score")
        xray.confidence = result.get("confidence")
        xray.severity = result.get("severity")
        xray.prediction = result.get("prediction")
        xray.findings_json = dumps(result)
        xray.analyzed_at = datetime.now(timezone.utc)
        changed = True

    for report in db.execute(select(Report).where(Report.patient_id == patient_id, Report.parsed_at.is_(None))).scalars():
        parsed = orchestrator.analyze_pdf(report.file_path)
        report.extracted_text = parsed.get("extracted_text")
        report.key_values_json = dumps({"key_values": parsed.get("key_values"), "test_results": parsed.get("test_results")})
        report.report_score = parsed.get("report_score")
        report.severity = parsed.get("severity")
        report.tb_prediction = parsed.get("tb_prediction")
        report.parsed_at = datetime.now(timezone.utc)
        upsert_medicines_from_report(db, patient_id, report.id, parsed.get("medicines", []))
        changed = True

    db.commit()
    if changed:
        store_tps_snapshot(db, patient_id)
        create_alerts(db, patient_id)
    payload = dashboard_payload(db, patient_id)
    payload["refreshed"] = changed
    return payload


def serialize_xray(row: Xray) -> dict:
    return {
        "id": row.id,
        "tb_score": row.tb_score,
        "prediction": row.prediction,
        "severity": row.severity,
        "confidence": row.confidence,
        "heatmap_url": public_output_url(row.heatmap_path),
        "created_at": row.created_at.isoformat(),
        "findings": loads(row.findings_json, {}),
    }


def serialize_report(row: Report) -> dict:
    return {
        "id": row.id,
        "type": row.report_type,
        "report_score": row.report_score,
        "severity": row.severity,
        "tb_prediction": row.tb_prediction,
        "key_values": loads(row.key_values_json, {}),
        "created_at": row.created_at.isoformat(),
    }


def serialize_symptoms(row: SymptomEntry) -> dict:
    return {
        "id": row.id,
        "spo2": row.spo2,
        "heart_rate": row.heart_rate,
        "symptom_score": row.symptom_score,
        "severity_score": row.severity_score,
        "symptoms": loads(row.symptoms_json, {}),
        "recorded_at": row.recorded_at.isoformat(),
    }


def serialize_alert(row: Alert) -> dict:
    return {
        "id": row.id,
        "type": row.type,
        "severity": row.severity,
        "message": row.message,
        "created_at": row.created_at.isoformat(),
    }
