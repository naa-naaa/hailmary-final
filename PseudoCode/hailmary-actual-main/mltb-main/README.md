# Machine Learning Inference Pipeline (MLTB)

This directory contains the standalone Machine Learning and signal processing algorithms that power the diagnostic intelligence of the HailMary platform. These modules are structurally decoupled from the backend framework, allowing them to be imported natively or executed as serverless functions.

## Pipeline Architecture

```mermaid
graph LR
    Input([Raw Signals]) --> Extractors

    subgraph Extractor Nodes
        XR[X-Ray CV Model]
        CA[Acoustic Spectral Analyzer]
        PDF[Diagnostic Regex Parser]
    end

    Extractors --> Aggregator

    subgraph Aggregator
        TPS_Calc[TPS Heuristic Formula]
    end

    Aggregator --> Output([Diagnostic Vector JSON])

    XR -- "tb_score (35%)" --> TPS_Calc
    CA -- "voice_score (15%)" --> TPS_Calc
    PDF -- "report_score (15%)" --> TPS_Calc
```

## Module Specifications

### 1. Acoustic Feature Extraction (`cough_analysis.py`)
Rather than relying on computationally expensive deep learning models for edge cases, the cough analysis module employs robust Digital Signal Processing (DSP) via `numpy` and `scipy`.
*   **Zero-Crossing Rate (ZCR)**: Isolates the distinct mid-frequency characteristics of a cough against background speech/noise.
*   **RMS Energy Envelopes**: Analyzes the waveform amplitude to detect sudden bursts of energy, effectively counting distinct "cough events" within the audio sample.
*   **Spectral Centroid & Rolloff**: Identifies the frequency distribution center of mass, penalizing harsh, high-frequency "productive" cough sounds.

### 2. Treatment Priority Score (`tps.py`)
The TPS algorithm is a weighted, deterministic heuristic engine. It aggregates outputs from disparate, asynchronous ML modules into a normalized scalar value `[0.0, 100.0]`.
The weighting distribution dynamically adjusts based on payload presence:
*   `xray`: 0.35
*   `symptoms`: 0.20
*   `reports`: 0.15
*   `adherence`: 0.15
*   `cough`: 0.15

This flexibility ensures the platform can still calculate a reliable risk index even if the patient only uploads a cough sample without an accompanying X-ray.

### 3. Radiographic Detection (`tb_detection.py`)
This module implements the computer vision pipeline. It ingests patient chest X-ray images, executing preprocessing normalization techniques before running inference against a trained convolutional neural network (CNN) to detect pulmonary tuberculosis anomalies, generating both a confidence matrix and a localized spatial heatmap.
