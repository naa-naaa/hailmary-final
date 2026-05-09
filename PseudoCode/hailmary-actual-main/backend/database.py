import os
from pathlib import Path

from sqlalchemy import create_engine
from sqlalchemy import inspect, text
from sqlalchemy.orm import DeclarativeBase, sessionmaker


BASE_DIR = Path(__file__).resolve().parent
DATA_DIR = BASE_DIR / "data"
DATA_DIR.mkdir(exist_ok=True)

DATABASE_URL = os.getenv(
    "DATABASE_URL",
    "sqlite:///data/pulsetrack.db",
)

connect_args = {"connect_timeout": 5}
if DATABASE_URL.startswith("sqlite"):
    connect_args = {"check_same_thread": False}

engine = create_engine(
    DATABASE_URL,
    pool_pre_ping=True,
    connect_args=connect_args,
    future=True,
)

SessionLocal = sessionmaker(
    bind=engine,
    autoflush=False,
    autocommit=False,
    future=True,
)


class Base(DeclarativeBase):
    pass


def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()


def init_db() -> None:
    import models  # noqa: F401

    Base.metadata.create_all(bind=engine)
    _ensure_schema_compat()


def _ensure_schema_compat() -> None:
    """Add columns introduced after the first prototype DB was created."""
    inspector = inspect(engine)
    if "symptom_entries" not in inspector.get_table_names():
        return

    existing = {column["name"] for column in inspector.get_columns("symptom_entries")}
    column_defs = {
        "spo2": "FLOAT",
        "heart_rate": "FLOAT",
        "symptom_score": "FLOAT",
    }

    with engine.begin() as conn:
        for name, ddl_type in column_defs.items():
            if name not in existing:
                conn.execute(text(f"ALTER TABLE symptom_entries ADD COLUMN {name} {ddl_type}"))
