from fastapi import FastAPI, HTTPException

from app.db import database_status
from app.settings import settings

app = FastAPI(
    title="Avenue Sales Audit API",
    version="0.1.0",
    description="Новый независимый API для системы аудита продаж Avenue.",
)


@app.get("/health", tags=["service"])
def health() -> dict[str, str | int]:
    try:
        schema = database_status()
    except Exception as exc:
        raise HTTPException(status_code=503, detail="База данных или её схема недоступна") from exc
    return {"status": "ok", "database": "ok", "report_timezone": settings.report_timezone, **schema}
