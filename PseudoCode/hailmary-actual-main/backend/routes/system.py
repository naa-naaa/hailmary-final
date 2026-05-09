from __future__ import annotations

import time
from fastapi import APIRouter
from pydantic import BaseModel

from database import DATA_DIR, DATABASE_URL


router = APIRouter(prefix="/system", tags=["System Dashboard"])


class SystemStatusResponse(BaseModel):
    backend_status: str
    ml_model_status: str
    frontend_connection: str
    timestamp: float
    details: dict


@router.get("/dashboard", response_model=SystemStatusResponse)
async def get_system_dashboard():
    outputs_path = DATA_DIR / "outputs"
    return SystemStatusResponse(
        backend_status="Online",
        ml_model_status="Importable",
        frontend_connection="Ready for Connections",
        timestamp=time.time(),
        details={
            "database": DATABASE_URL.split("@")[-1],
            "database_engine": "postgresql",
            "outputs": str(outputs_path),
            "clinical_test_result": None,
        },
    )
