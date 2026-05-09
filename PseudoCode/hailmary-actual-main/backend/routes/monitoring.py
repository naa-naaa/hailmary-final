from __future__ import annotations

import json
from datetime import date

from fastapi import APIRouter, Depends, File, Form, HTTPException, UploadFile
from fastapi.concurrency import run_in_threadpool
from pydantic import BaseModel
from sqlalchemy import select
from sqlalchemy.orm import Session

from database import get_db
from models import Medicine, MedicineLog, Patient
from services.monitoring_service import (
    DEFAULT_PATIENT_ID,
    analyze_and_store_uploads,
    dashboard_payload,
    refresh_patient,
    save_spo2,
    serialize_alert,
)


router = APIRouter(tags=["Patient Monitoring"])


class PatientCreate(BaseModel):
    external_id: str | None = None
    name: str | None = None
    age: int | None = None
    gender: str | None = None
    phone: str | None = None


class MedicineLogRequest(BaseModel):
    date: date
    taken: bool


class SpO2Request(BaseModel):
    patient_id: int | None = None
    spo2: float
    heart_rate: float | None = None
    symptoms: dict | None = None


@router.post("/patients")
async def create_patient(req: PatientCreate, db: Session = Depends(get_db)):
    patient = db.get(Patient, DEFAULT_PATIENT_ID)
    if patient is None:
        patient = Patient(id=DEFAULT_PATIENT_ID, external_id=req.external_id or "DEFAULT_PATIENT_1")
        db.add(patient)
    patient.external_id = req.external_id or patient.external_id
    patient.name = req.name or patient.name
    patient.age = req.age or patient.age
    patient.gender = req.gender or patient.gender
    patient.phone = req.phone or patient.phone
    from sqlalchemy.exc import IntegrityError
    try:
        db.commit()
        db.refresh(patient)
    except IntegrityError:
        db.rollback()
        # If external_id exists, fetch the existing patient or just ignore the error.
        existing_patient = db.query(Patient).filter(Patient.external_id == req.external_id).first()
        if existing_patient:
            return {"id": existing_patient.id, "external_id": existing_patient.external_id}
    return {"id": patient.id, "external_id": patient.external_id}


@router.get("/dashboard/{patient_id}")
async def get_dashboard(patient_id: int, db: Session = Depends(get_db)):
    try:
        return dashboard_payload(db, patient_id)
    except ValueError as exc:
        raise HTTPException(status_code=404, detail=str(exc)) from exc


@router.post("/upload/{patient_id}")
async def upload_patient_data(
    patient_id: int,
    xray: UploadFile | None = File(None),
    prescription_pdf: UploadFile | None = File(None),
    reports: list[UploadFile] | None = File(None),
    symptoms: str = Form("{}"),
    db: Session = Depends(get_db),
):
    try:
        symptom_payload = json.loads(symptoms) if symptoms else {}
    except json.JSONDecodeError as exc:
        raise HTTPException(status_code=400, detail="symptoms must be valid JSON") from exc

    try:
        return await run_in_threadpool(
            analyze_and_store_uploads,
            db,
            DEFAULT_PATIENT_ID,
            xray,
            prescription_pdf,
            reports,
            symptom_payload,
        )
    except ValueError as exc:
        raise HTTPException(status_code=404, detail=str(exc)) from exc
    except Exception as exc:
        import traceback
        traceback.print_exc()
        raise HTTPException(status_code=500, detail=f"Analysis failed: {exc}") from exc


@router.post("/refresh/{patient_id}")
async def refresh(patient_id: int, db: Session = Depends(get_db)):
    try:
        return await run_in_threadpool(refresh_patient, db, patient_id)
    except ValueError as exc:
        raise HTTPException(status_code=404, detail=str(exc)) from exc


@router.post("/spo2")
async def save_spo2_endpoint(req: SpO2Request, db: Session = Depends(get_db)):
    if req.spo2 < 0 or req.spo2 > 100:
        raise HTTPException(status_code=400, detail="spo2 must be between 0 and 100")
    return await run_in_threadpool(
        save_spo2,
        db,
        DEFAULT_PATIENT_ID,
        req.spo2,
        req.heart_rate,
        req.symptoms,
    )


@router.get("/patients/{patient_id}/medicines")
async def list_medicines(patient_id: int, db: Session = Depends(get_db)):
    patient_id = DEFAULT_PATIENT_ID
    medicines = db.execute(
        select(Medicine).where(Medicine.patient_id == patient_id, Medicine.active.is_(True)).order_by(Medicine.name)
    ).scalars().all()
    return [
        {
            "id": med.id,
            "name": med.name,
            "dosage": med.dosage,
            "timing": med.timing,
            "created_at": med.created_at.isoformat(),
        }
        for med in medicines
    ]


class MedicineCreate(BaseModel):
    name: str
    dosage: str | None = None
    timing: str | None = None


@router.post("/patients/{patient_id}/medicines")
async def add_medicine(patient_id: int, req: MedicineCreate, db: Session = Depends(get_db)):
    """Add a manually entered medicine for a patient."""
    patient_id = DEFAULT_PATIENT_ID
    patient = db.get(Patient, patient_id)
    if patient is None:
        raise HTTPException(status_code=404, detail="Patient not found")
    med = Medicine(
        patient_id=patient_id,
        name=req.name.strip(),
        dosage=req.dosage,
        timing=req.timing,
        active=True,
    )
    db.add(med)
    db.commit()
    db.refresh(med)
    return {
        "id": med.id,
        "name": med.name,
        "dosage": med.dosage,
        "timing": med.timing,
        "created_at": med.created_at.isoformat(),
    }


@router.post("/medicines/{medicine_id}/logs")
async def mark_medicine(medicine_id: int, req: MedicineLogRequest, db: Session = Depends(get_db)):
    medicine = db.get(Medicine, medicine_id)
    if medicine is None:
        raise HTTPException(status_code=404, detail="Medicine not found")
    log = db.execute(
        select(MedicineLog).where(MedicineLog.medicine_id == medicine_id, MedicineLog.date == req.date)
    ).scalars().first()
    if log is None:
        log = MedicineLog(medicine_id=medicine_id, date=req.date, taken=req.taken)
        db.add(log)
    else:
        log.taken = req.taken
    db.commit()
    db.refresh(log)
    return {"id": log.id, "medicine_id": medicine_id, "date": log.date.isoformat(), "taken": log.taken}


@router.get("/patients/{patient_id}/alerts")
async def list_alerts(patient_id: int, db: Session = Depends(get_db)):
    patient = db.get(Patient, patient_id)
    if patient is None:
        raise HTTPException(status_code=404, detail="Patient not found")
    return [serialize_alert(alert) for alert in patient.alerts]
