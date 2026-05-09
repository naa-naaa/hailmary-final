"""
Cough / Voice Analysis Module — PulseTrack TB
Analyses an uploaded WAV audio file and returns a cough-severity score
suitable for feeding into the TPS calculation.

The analyser uses lightweight spectral-feature extraction (scipy + numpy)
rather than a heavy deep-learning model, keeping the dependency footprint
small and the module fast enough for real-time API responses.
"""

from __future__ import annotations

import json
import os
import struct
import wave
from pathlib import Path

import numpy as np

# ---------------------------------------------------------------------------
# Feature helpers
# ---------------------------------------------------------------------------

def _read_wav(path: str) -> tuple[np.ndarray, int]:
    """Read a mono WAV file and return (samples_float32, sample_rate)."""
    with wave.open(path, "rb") as wf:
        n_channels = wf.getnchannels()
        sampwidth = wf.getsampwidth()
        framerate = wf.getframerate()
        n_frames = wf.getnframes()
        raw = wf.readframes(n_frames)

    if sampwidth == 2:
        fmt = f"<{n_frames * n_channels}h"
        samples = np.array(struct.unpack(fmt, raw), dtype=np.float32)
    elif sampwidth == 4:
        fmt = f"<{n_frames * n_channels}i"
        samples = np.array(struct.unpack(fmt, raw), dtype=np.float32)
    else:
        # fallback: treat as unsigned 8-bit
        samples = np.frombuffer(raw, dtype=np.uint8).astype(np.float32) - 128.0

    # Mix to mono if stereo
    if n_channels > 1:
        samples = samples.reshape(-1, n_channels).mean(axis=1)

    # Normalise to [-1, 1]
    peak = np.max(np.abs(samples)) or 1.0
    samples = samples / peak
    return samples, framerate


def _zero_crossing_rate(signal: np.ndarray) -> float:
    """Zero-crossing rate (proportion of sign changes)."""
    signs = np.sign(signal)
    changes = np.abs(np.diff(signs))
    return float(np.mean(changes > 0))


def _rms_energy(signal: np.ndarray) -> float:
    return float(np.sqrt(np.mean(signal ** 2)))


def _spectral_centroid(signal: np.ndarray, sr: int) -> float:
    """Spectral centroid in Hz."""
    spectrum = np.abs(np.fft.rfft(signal))
    freqs = np.fft.rfftfreq(len(signal), d=1.0 / sr)
    total = np.sum(spectrum)
    if total == 0:
        return 0.0
    return float(np.sum(freqs * spectrum) / total)


def _spectral_rolloff(signal: np.ndarray, sr: int, pct: float = 0.85) -> float:
    """Frequency below which *pct* of total spectral energy is concentrated."""
    spectrum = np.abs(np.fft.rfft(signal))
    freqs = np.fft.rfftfreq(len(signal), d=1.0 / sr)
    cumsum = np.cumsum(spectrum)
    total = cumsum[-1] if len(cumsum) else 1.0
    if total == 0:
        return 0.0
    idx = np.searchsorted(cumsum, pct * total)
    return float(freqs[min(idx, len(freqs) - 1)])


def _count_cough_events(signal: np.ndarray, sr: int) -> int:
    """Estimate number of distinct cough bursts via energy envelope peaks."""
    # Frame-level energy with 50 ms frames, 25 ms hop
    frame_len = int(0.05 * sr)
    hop = int(0.025 * sr)
    if frame_len == 0:
        return 0

    energies = []
    for start in range(0, len(signal) - frame_len, hop):
        frame = signal[start : start + frame_len]
        energies.append(np.sum(frame ** 2))
    if not energies:
        return 0

    energies = np.array(energies)
    threshold = np.mean(energies) + 1.5 * np.std(energies)
    above = energies > threshold

    # Count rising edges (transition from below to above threshold)
    events = 0
    prev = False
    for val in above:
        if val and not prev:
            events += 1
        prev = val
    return events


# ---------------------------------------------------------------------------
# Scoring
# ---------------------------------------------------------------------------

def _features_to_score(
    zcr: float,
    rms: float,
    centroid: float,
    rolloff: float,
    cough_count: int,
    duration_s: float,
) -> tuple[float, str]:
    """
    Map extracted features to a cough severity score (0-100)
    and a severity label.  Higher = more concerning.
    """
    score = 0.0

    # --- Energy component (max 25) ---
    # Loud, sustained audio suggests active coughing
    if rms > 0.25:
        score += 25
    elif rms > 0.15:
        score += 18
    elif rms > 0.08:
        score += 10
    else:
        score += 3

    # --- Zero-crossing rate (max 20) ---
    # Coughs have a distinctive mid-range ZCR
    if 0.05 < zcr < 0.35:
        score += 20  # typical cough range
    elif zcr >= 0.35:
        score += 10  # possibly speech or noise
    else:
        score += 5

    # --- Spectral centroid (max 15) ---
    # Coughs tend to have centroid in 500-3000 Hz
    if 500 < centroid < 3000:
        score += 15
    elif centroid >= 3000:
        score += 8
    else:
        score += 4

    # --- Cough count per minute (max 30) ---
    cpm = (cough_count / max(duration_s, 1)) * 60
    if cpm > 20:
        score += 30
    elif cpm > 10:
        score += 22
    elif cpm > 5:
        score += 14
    elif cpm > 1:
        score += 7
    else:
        score += 2

    # --- Spectral rolloff (max 10) ---
    if rolloff > 4000:
        score += 10  # harsh / productive cough
    elif rolloff > 2000:
        score += 6
    else:
        score += 2

    score = max(0.0, min(100.0, score))

    if score >= 70:
        severity = "severe"
    elif score >= 45:
        severity = "moderate"
    elif score >= 20:
        severity = "mild"
    else:
        severity = "minimal"

    return round(score, 2), severity


def _recovery_index(score: float) -> float:
    """
    Recovery index: 0 (worst) → 1 (fully recovered).
    Simple inverse of the normalised score.
    """
    return round(max(0.0, min(1.0, 1.0 - score / 100.0)), 3)


# ---------------------------------------------------------------------------
# Public API
# ---------------------------------------------------------------------------

def analyze_cough(audio_path: str, output_dir: str | None = None) -> dict:
    """
    Analyse a cough audio recording and return a structured result dict.

    Parameters
    ----------
    audio_path : str
        Path to a .wav file on disk.
    output_dir : str | None
        If provided, a JSON result file is saved here.

    Returns
    -------
    dict with keys:
        voice_score, cough_detected, cough_count_estimate,
        severity, spectral_features, recovery_index
    """
    path = Path(audio_path)
    if not path.exists():
        return {
            "voice_score": 0.0,
            "cough_detected": False,
            "cough_count_estimate": 0,
            "severity": "unknown",
            "spectral_features": {},
            "recovery_index": 1.0,
            "error": f"File not found: {audio_path}",
        }

    try:
        samples, sr = _read_wav(str(path))
    except Exception as exc:
        return {
            "voice_score": 0.0,
            "cough_detected": False,
            "cough_count_estimate": 0,
            "severity": "unknown",
            "spectral_features": {},
            "recovery_index": 1.0,
            "error": f"Failed to read WAV: {exc}",
        }

    duration_s = len(samples) / max(sr, 1)

    # Feature extraction
    zcr = _zero_crossing_rate(samples)
    rms = _rms_energy(samples)
    centroid = _spectral_centroid(samples, sr)
    rolloff = _spectral_rolloff(samples, sr)
    cough_count = _count_cough_events(samples, sr)

    score, severity = _features_to_score(zcr, rms, centroid, rolloff, cough_count, duration_s)
    recovery = _recovery_index(score)

    result = {
        "voice_score": score,
        "cough_detected": cough_count > 0,
        "cough_count_estimate": cough_count,
        "severity": severity,
        "spectral_features": {
            "zero_crossing_rate": round(zcr, 4),
            "rms_energy": round(rms, 4),
            "spectral_centroid_hz": round(centroid, 2),
            "spectral_rolloff_hz": round(rolloff, 2),
            "duration_seconds": round(duration_s, 2),
        },
        "recovery_index": recovery,
    }

    if output_dir:
        out = Path(output_dir)
        out.mkdir(parents=True, exist_ok=True)
        with open(out / "cough_result.json", "w") as f:
            json.dump(result, f, indent=2)

    return result
