from __future__ import annotations

from database import SessionLocal
from models import Report, Xray
from services.monitoring_service import serialize_report, serialize_xray


def get_records(user_id: str | None = None) -> list:
    patient_id = int(user_id) if user_id and str(user_id).isdigit() else None
    with SessionLocal() as db:
        xray_query = db.query(Xray)
        report_query = db.query(Report)
        if patient_id is not None:
            xray_query = xray_query.filter(Xray.patient_id == patient_id)
            report_query = report_query.filter(Report.patient_id == patient_id)
        records = []
        for row in xray_query.all():
            data = serialize_xray(row)
            records.append({
                "id": f"xray-{row.id}",
                "user_id": str(row.patient_id),
                "type": "xray",
                "date": row.created_at.isoformat(),
                "result_summary": row.prediction,
                "risk_level": row.severity,
                "details": data,
            })
        for row in report_query.all():
            data = serialize_report(row)
            records.append({
                "id": f"report-{row.id}",
                "user_id": str(row.patient_id),
                "type": row.report_type,
                "date": row.created_at.isoformat(),
                "result_summary": row.tb_prediction,
                "risk_level": row.severity,
                "details": data,
            })
        return sorted(records, key=lambda item: item["date"], reverse=True)


def create_record(user_id: str, record_type: str, result_summary: str, risk_level: str = "LOW", details: dict | None = None) -> dict:
    raise RuntimeError("Direct JSON record creation has been removed. Use /upload/{patient_id} so files and analysis are stored in SQLite.")


def create_record_from_analysis(user_id: str, analysis_result: dict) -> dict:
    raise RuntimeError("Use /upload/{patient_id} for persisted X-ray analysis.")


def create_record_from_vitals(user_id: str, vitals_result: dict) -> dict:
    raise RuntimeError("Vitals persistence must be added through the monitoring pipeline.")
