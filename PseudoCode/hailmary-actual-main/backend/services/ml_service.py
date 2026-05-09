from __future__ import annotations

import math


def process_vitals(
    red_signal: list[float],
    blue_signal: list[float],
    duration: float,
    user_id: str,
) -> dict:
    if not red_signal or duration <= 0:
        return {"heart_rate": None, "spo2_estimate": None, "confidence": 0.0}

    crossings = 0
    mean_red = sum(red_signal) / len(red_signal)
    for previous, current in zip(red_signal, red_signal[1:]):
        if previous < mean_red <= current:
            crossings += 1
    heart_rate = round((crossings / duration) * 60) if crossings else None

    spo2_estimate = None
    if blue_signal:
        red_ac = max(red_signal) - min(red_signal)
        blue_ac = max(blue_signal) - min(blue_signal)
        red_dc = abs(sum(red_signal) / len(red_signal)) or 1.0
        blue_dc = abs(sum(blue_signal) / len(blue_signal)) or 1.0
        ratio = (red_ac / red_dc) / ((blue_ac / blue_dc) or 1.0)
        spo2_estimate = round(max(70.0, min(100.0, 110.0 - 25.0 * ratio)), 1)

    signal_quality = min(1.0, math.sqrt(len(red_signal)) / 20.0)
    return {
        "heart_rate": heart_rate,
        "spo2_estimate": spo2_estimate,
        "confidence": round(signal_quality, 2),
    }
