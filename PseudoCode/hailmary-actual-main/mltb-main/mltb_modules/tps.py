from __future__ import annotations


def calculate_tps(
    xray_score: float | None = None,
    symptom_score: float | None = None,
    report_score: float | None = None,
    adherence_percentage: float | None = None,
    cough_score: float | None = None,
) -> dict:
    components = {}
    if xray_score is not None:
        components["xray"] = {"value": float(xray_score), "weight": 0.35}
    if symptom_score is not None:
        components["symptoms"] = {"value": float(symptom_score), "weight": 0.20}
    if report_score is not None:
        components["reports"] = {"value": float(report_score), "weight": 0.15}
    if adherence_percentage is not None:
        adherence_risk = max(0.0, min(100.0, 100.0 - float(adherence_percentage)))
        components["adherence"] = {"value": adherence_risk, "weight": 0.15}
    if cough_score is not None:
        components["cough"] = {"value": float(cough_score), "weight": 0.15}

    total_weight = sum(item["weight"] for item in components.values())
    if total_weight == 0:
        return {"tps": None, "breakdown": {}, "status": None}

    tps = sum(item["value"] * item["weight"] for item in components.values()) / total_weight
    tps = round(max(0.0, min(100.0, tps)), 2)
    status = "High Risk" if tps >= 70 else "Moderate Risk" if tps >= 40 else "Low Risk"
    return {"tps": tps, "breakdown": components, "status": status}

