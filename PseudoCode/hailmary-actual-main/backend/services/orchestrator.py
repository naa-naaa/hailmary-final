from __future__ import annotations

import sys
from pathlib import Path


BACKEND_DIR = Path(__file__).resolve().parents[1]
PROJECT_DIR = BACKEND_DIR.parent
MLTB_DIR = PROJECT_DIR / "mltb-main"
if str(MLTB_DIR) not in sys.path:
    sys.path.append(str(MLTB_DIR))

from mltb_modules.cough_analysis import analyze_cough as ml_analyze_cough
from mltb_modules.pdf_analysis import analyze_pdf as ml_analyze_pdf
from mltb_modules.tb_detection import analyze_xray as ml_analyze_xray
from mltb_modules.tps import calculate_tps


class MLOrchestrator:
    def __init__(self) -> None:
        self.outputs_dir = BACKEND_DIR / "data" / "outputs"
        self.outputs_dir.mkdir(parents=True, exist_ok=True)

    def analyze_xray(self, image_path: str) -> dict:
        return ml_analyze_xray(image_path=image_path, output_dir=str(self.outputs_dir))

    def analyze_pdf(self, pdf_path: str) -> dict:
        return ml_analyze_pdf(pdf_path)

    def analyze_cough(self, audio_path: str) -> dict:
        """Run cough/voice acoustic analysis on a WAV file."""
        return ml_analyze_cough(audio_path=audio_path, output_dir=str(self.outputs_dir))

    def calculate_tps(
        self,
        xray_score: float | None = None,
        symptom_score: float | None = None,
        report_score: float | None = None,
        adherence_percentage: float | None = None,
        cough_score: float | None = None,
    ) -> dict:
        return calculate_tps(
            xray_score=xray_score,
            symptom_score=symptom_score,
            report_score=report_score,
            adherence_percentage=adherence_percentage,
            cough_score=cough_score,
        )

    def process_patient_data(self, patient_data: dict) -> dict:
        xray_result = None
        report_result = None
        cough_result = None
        if patient_data.get("xray_path"):
            xray_result = self.analyze_xray(patient_data["xray_path"])
        if patient_data.get("pdf_path"):
            report_result = self.analyze_pdf(patient_data["pdf_path"])
        if patient_data.get("audio_path"):
            cough_result = self.analyze_cough(patient_data["audio_path"])

        symptom_score = patient_data.get("symptom_score")
        adherence = patient_data.get("adherence_percentage")
        tps = self.calculate_tps(
            xray_score=xray_result.get("tb_score") if xray_result else None,
            symptom_score=symptom_score,
            report_score=report_result.get("report_score") if report_result else None,
            adherence_percentage=adherence,
            cough_score=cough_result.get("voice_score") if cough_result else None,
        )
        return {
            "xray": xray_result,
            "report": report_result,
            "cough": cough_result,
            "tps_score": tps["tps"],
            "breakdown": tps["breakdown"],
            "status": tps["status"],
        }


orchestrator = MLOrchestrator()

