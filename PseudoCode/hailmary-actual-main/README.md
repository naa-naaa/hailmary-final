# HailMary Health Platform

The **HailMary Health Platform** is an emergency-first, AI-assisted health monitoring and response system architected for real-time diagnostic triage and continuous patient surveillance.

## System Architecture Overview

The system is composed of a decoupled, service-oriented architecture:
1. **Frontend (Flutter)**: A high-performance, cross-platform client with hardware-accelerated rendering.
2. **Backend (FastAPI)**: An asynchronous API gateway and business logic orchestrator.
3. **ML Inference Pipeline (MLTB)**: A deterministic and stochastic hybrid engine for diagnostic signal analysis.

### High-Level Topology

```mermaid
graph TD
    subgraph Client Tier
        F[Flutter Application]
        HW[Native Hardware: Mic/Camera]
    end

    subgraph API Gateway
        B[FastAPI Backend]
        DB[(PostgreSQL / SQLite)]
    end

    subgraph Intelligence Layer
        ML[ML Orchestrator]
        XR[X-Ray CNN]
        CA[Cough Acoustic Extractor]
        PDF[Diagnostic Parser]
        TPS[TPS Heuristic Engine]
    end

    HW -- "Audio/Video Streams" --> F
    F -- "Multipart/form-data (REST)" --> B
    B -- "CRUD Operations" --> DB
    B -- "Inference Request" --> ML
    ML --> XR
    ML --> CA
    ML --> PDF
    XR --> TPS
    CA --> TPS
    PDF --> TPS
    TPS -- "Aggregated Diagnostic Payload" --> B
```

## Core Modules

* **`/frontend`**: Dart/Flutter codebase implementing the glassmorphic UI, network layer, and native hardware bindings.
* **`/backend`**: Python/FastAPI codebase handling concurrency, SQLAlchemy ORM mappings, and WebSocket/REST endpoints.
* **`/mltb-main`**: Machine learning sub-modules containing the acoustic processing, computer vision, and NLP extraction pipelines.

## Build and Deployment

### 1. Database Provisioning
The platform utilizes a containerized PostgreSQL 16 instance.
```bash
docker compose up -d
```
*(Note: The system automatically falls back to a local SQLite database if the Docker daemon is unreachable, ensuring zero-configuration local development.)*

### 2. API Gateway Initialization
```bash
cd backend
uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

### 3. Client Compilation
Ensure the Android `minSdkVersion` is aligned with hardware dependencies (API Level 23+).
```bash
cd frontend
flutter run -d <DEVICE_ID>
```

## Diagnostic Triage Workflow

1. **Signal Acquisition**: The client captures photoplethysmography (PPG) signals via the camera, acoustic waveforms via the microphone, and radiographic imaging.
2. **Asynchronous Dispatch**: Signals are streamed to the `/ml/orchestrate` endpoint.
3. **Multi-modal Inference**: The `MLOrchestrator` distributes tasks across isolated ML modules.
4. **Treatment Priority Score (TPS) Calculation**: Feature extraction vectors are normalized and weighted to compute the final TPS severity index, updating the patient's state vector in the database.
