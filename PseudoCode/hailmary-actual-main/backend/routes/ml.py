from __future__ import annotations

import json

from fastapi import APIRouter, Depends, File, Form, UploadFile
from fastapi.concurrency import run_in_threadpool
from pydantic import BaseModel
from sqlalchemy.orm import Session

from database import get_db
from services.ml_service import process_vitals
from services.monitoring_service import analyze_and_store_uploads, public_output_url, save_upload_file
from services.orchestrator import orchestrator


router = APIRouter(prefix="/ml", tags=["ML / AI"])


@router.post("/analyze")
async def analyze_xray_endpoint(
    image: UploadFile = File(...),
    age: int = Form(0),
    gender: str = Form("Unknown"),
    symptoms: str = Form(""),
    duration: str = Form("Unknown"),
):
    from fastapi import HTTPException
    try:
        path = save_upload_file(image, patient_id=0, category="standalone_xrays")
        result = await run_in_threadpool(orchestrator.analyze_xray, str(path))
    except Exception as exc:
        import traceback
        traceback.print_exc()
        raise HTTPException(status_code=500, detail=f"X-ray analysis failed: {exc}") from exc
    tb_score = result.get("tb_score")
    prediction = result.get("prediction")
    return {
        "prediction": "TB_DETECTED" if prediction == "TB Positive" else "NORMAL",
        "confidence": result.get("confidence"),
        "risk_level": "HIGH" if tb_score is not None and tb_score >= 70 else "MEDIUM" if tb_score is not None and tb_score >= 40 else "LOW",
        "heatmap_url": public_output_url(result.get("heatmap_path")),
        "recommendation": None,
        "white_patch_score": result.get("white_patch_analysis", {}).get("patch_risk_score"),
        "affected_zones": [item["location"] for item in result.get("white_patch_analysis", {}).get("patches", [])],
        "symptom_risk": None,
        "tb_score": tb_score,
        "severity": result.get("severity"),
    }


class VitalsRequest(BaseModel):
    red_signal: list[float] = []
    blue_signal: list[float] = []
    duration: float = 0.0
    user_id: str = "patient_001"


@router.post("/vitals")
async def process_vitals_endpoint(req: VitalsRequest):
    return process_vitals(
        red_signal=req.red_signal,
        blue_signal=req.blue_signal,
        duration=req.duration,
        user_id=req.user_id,
    )


# ─── Cough / Voice Analysis ──────────────────────────────────────

@router.post("/cough")
async def analyze_cough_endpoint(
    audio: UploadFile = File(...),
    patient_id: int = Form(0),
):
    """
    Accept a WAV audio file, run cough acoustic analysis,
    and return the voice_score + spectral features.
    """
    path = save_upload_file(audio, patient_id=patient_id, category="cough_audio")
    result = await run_in_threadpool(orchestrator.analyze_cough, str(path))
    return result


# ─── Orchestrator (full diagnosis) ───────────────────────────────

@router.post("/orchestrate")
async def orchestrate_diagnosis(
    xray: UploadFile | None = File(None),
    pdf: UploadFile | None = File(None),
    audio: UploadFile | None = File(None),
    symptoms: str = Form("{}"),
    vitals: str = Form("{}"),
    voice_features: str = Form("{}"),
    patient_id: int | None = Form(None),
    db: Session = Depends(get_db),
):
    if patient_id is not None:
        return await run_in_threadpool(
            analyze_and_store_uploads,
            db,
            patient_id,
            xray,
            pdf,
            [],
            json.loads(symptoms or "{}"),
        )

    xray_path = save_upload_file(xray, 0, "standalone_xrays") if xray and xray.filename else None
    pdf_path = save_upload_file(pdf, 0, "standalone_reports") if pdf and pdf.filename else None
    audio_path = save_upload_file(audio, 0, "cough_audio") if audio and audio.filename else None

    symptom_payload = json.loads(symptoms or "{}")
    symptom_score = None
    if symptom_payload:
        from services.monitoring_service import symptom_score as calculate_symptom_score
        symptom_score = calculate_symptom_score(symptom_payload)

    return await run_in_threadpool(
        orchestrator.process_patient_data,
        {
            "xray_path": str(xray_path) if xray_path else None,
            "pdf_path": str(pdf_path) if pdf_path else None,
            "audio_path": str(audio_path) if audio_path else None,
            "symptom_score": symptom_score,
        },
    )

