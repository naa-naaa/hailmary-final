# HailMary API Gateway & Orchestrator

The backend infrastructure is built on **FastAPI**, providing an asynchronous, high-throughput gateway for the HailMary platform. It is responsible for bridging the gap between the mobile client's RESTful invocations and the computationally heavy ML inference pipeline.

## Architectural Design

The backend enforces a strict separation of concerns, decoupling route definitions, business logic services, and database schemas.

### Request Lifecycle & Concurrency Model

```mermaid
sequenceDiagram
    participant Client
    participant Router as API Router (ml.py)
    participant ThreadPool as ASGI ThreadPool
    participant Orchestrator as MLOrchestrator
    participant ML as MLTB Modules
    participant DB as SQLAlchemy (Postgres)

    Client->>Router: POST /ml/orchestrate (Multipart)
    Note over Router: I/O Bound: File staging
    Router->>ThreadPool: run_in_threadpool(orchestrator.process)
    Note over ThreadPool: CPU Bound Inference Shifted off Main Loop
    ThreadPool->>Orchestrator: process_patient_data()
    par Multi-modal Extraction
        Orchestrator->>ML: analyze_xray()
        Orchestrator->>ML: analyze_cough()
        Orchestrator->>ML: analyze_pdf()
    end
    ML-->>Orchestrator: Feature Vectors
    Orchestrator->>Orchestrator: calculate_tps()
    Orchestrator-->>ThreadPool: Aggregated Diagnosis
    ThreadPool-->>Router: Result Object
    Router->>DB: Session.commit() (TPS Snapshot)
    Router-->>Client: 200 OK (JSON Payload)
```

## Core Subsystems

### 1. Routing Layer (`/routes`)
Exposes HTTP interfaces. Heavy lifting is delegated. Endpoints like `/ml/orchestrate` and `/ml/cough` accept `multipart/form-data` to handle binary streams (WAV, JPEG, PDF) alongside JSON metadata payloads.

### 2. Service Layer (`/services`)
*   **`orchestrator.py`**: The central nervous system. It wraps the standalone ML modules from `mltb-main` into a unified interface, allowing partial data processing (e.g., scoring a patient even if only audio and symptoms are provided, but no X-ray).
*   **`monitoring_service.py`**: Handles database persistence, querying historical TPS snapshots, and formulating the dashboard payload logic.

### 3. Persistence Layer (`database.py` & `models.py`)
Utilizes SQLAlchemy 2.0 with a hybrid connection strategy. 
By default, it looks for the `DATABASE_URL` environment variable to connect to the Dockerized **PostgreSQL** instance via `psycopg`. If unavailable, it gracefully degrades to a local **SQLite** file with thread-checking disabled, ensuring high developer velocity without sacrificing production-readiness.

## Dependency Injection

The platform leverages FastAPI's `Depends` for localized dependency injection, specifically for yielding database `Session` objects:
```python
def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()
```
This guarantees transactional integrity and automatic connection pooling closure even if an ML inference thread panics.
