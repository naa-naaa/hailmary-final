from __future__ import annotations

import uuid

from database import SessionLocal
from models import EmergencyEvent


def _serialize(event: EmergencyEvent) -> dict:
    return {
        "id": event.event_code,
        "user_id": event.user_id,
        "location": event.location,
        "description": event.description,
        "timestamp": event.created_at.isoformat(),
        "status": event.status,
    }


def trigger_emergency(user_id: str, location: str, description: str) -> dict:
    event = EmergencyEvent(
        event_code=f"EMG-{uuid.uuid4().hex[:8].upper()}",
        user_id=user_id,
        location=location,
        description=description,
        status="TRIGGERED",
    )
    with SessionLocal() as db:
        db.add(event)
        db.commit()
        db.refresh(event)
        return _serialize(event)


def get_emergencies(user_id: str | None = None) -> list:
    with SessionLocal() as db:
        query = db.query(EmergencyEvent)
        if user_id:
            query = query.filter(EmergencyEvent.user_id == user_id)
        return [_serialize(event) for event in query.order_by(EmergencyEvent.created_at.desc()).all()]
