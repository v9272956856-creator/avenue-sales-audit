from __future__ import annotations

import json
import os
import re
from datetime import date, datetime, time, timezone
from typing import Any

from psycopg import sql
from psycopg.types.json import Jsonb


SOURCE = "amoCRM"


def _date_start_epoch(env_name: str, default: str) -> int:
    start = date.fromisoformat(os.environ.get(env_name, default))
    return int(datetime.combine(start, time.min, timezone.utc).timestamp())


ACTIVITY_START_EPOCH = _date_start_epoch("AMOCRM_ACTIVITY_START_DATE", "2026-01-01")
DEAL_START_EPOCH = _date_start_epoch("AMOCRM_DEAL_START_DATE", "2024-01-01")

# (section_id, record_kind, identity field number)
RESOURCE_SECTIONS: dict[str, tuple[int, str, str]] = {
    "contacts": (1, "amocrm_contact", "1"),
    "leads": (2, "amocrm_lead", "22"),
    "tasks": (8, "amocrm_task", "162"),
    "leads_notes": (6, "amocrm_note", "130"),
    "contacts_notes": (6, "amocrm_note", "130"),
    "talks": (10, "amocrm_talk", "201"),
    "users": (11, "amocrm_user", "223"),
    "pipelines": (12, "amocrm_pipeline", "230"),
    "pipeline_statuses": (12, "amocrm_pipeline_status", "232"),
    "lead_custom_fields": (13, "amocrm_lead_custom_field", "241"),
    "contact_custom_fields": (13, "amocrm_contact_custom_field", "241"),
    "event_types": (14, "amocrm_event_type", "258"),
    "task_types": (14, "amocrm_task_type", "256"),
}


def _json_safe(value: Any) -> Any:
    """Replace PostgreSQL-incompatible NUL characters while preserving other source data."""
    if isinstance(value, str):
        return value.replace("\\x00", "\\uFFFD")
    if isinstance(value, list):
        return [_json_safe(item) for item in value]
    if isinstance(value, tuple):
        return tuple(_json_safe(item) for item in value)
    if isinstance(value, dict):
        return {
            (key.replace("\\x00", "\\uFFFD") if isinstance(key, str) else key): _json_safe(item)
            for key, item in value.items()
        }
    return value


def _epoch(value: Any) -> int | None:
    if isinstance(value, bool) or value is None:
        return None
    if isinstance(value, (int, float)):
        return int(value)
    if isinstance(value, str):
        text = value.strip()
        if not text:
            return None
        try:
            return int(float(text))
        except ValueError:
            try:
                parsed = datetime.fromisoformat(text.replace("Z", "+00:00"))
                if parsed.tzinfo is None:
                    parsed = parsed.replace(tzinfo=timezone.utc)
                return int(parsed.timestamp())
            except ValueError:
                return None
    return None


def _source_datetime(value: Any) -> datetime | None:
    timestamp = _epoch(value)
    return datetime.fromtimestamp(timestamp, timezone.utc) if timestamp is not None else None


def _record_id(row: dict[str, Any]) -> str | None:
    value = row.get("id")
    if value is None:
        value = row.get("talk_id", row.get("key", row.get("code")))
    return str(value) if value is not None and str(value).strip() else None


def _event_section(row: dict[str, Any]) -> tuple[int, str, str] | None:
    entity = str(row.get("_collector_entity_type") or row.get("entity_type") or "").lower()
    if entity in {"lead", "leads"}:
        return (4, "amocrm_lead_event", "83")
    if entity in {"contact", "contacts"}:
        return (5, "amocrm_contact_event", "109")
    if entity in {"task", "tasks"}:
        return (9, "amocrm_task_event", "181")
    return None


def _identity_for(resource: str, row: dict[str, Any]) -> tuple[int, str, str] | None:
    if resource == "events":
        return _event_section(row)
    config = RESOURCE_SECTIONS.get(resource)
    if not config:
        return None
    if resource == "talks":
        if row.get("talk_id") is not None:
            return (10, "amocrm_talk", "201")
        if row.get("chat_id") is not None:
            return (10, "amocrm_chat", "202")
        if row.get("message_id") is not None:
            return (10, "amocrm_message", "213")
    return config


class PostgresStore:
    """Writes raw amoCRM records into the project's source_records and typed tables."""

    def __init__(self, database_url: str, schema: str = "public") -> None:
        if schema != "public":
            raise ValueError("AmoCRM source data must use the project's public schema")
        import psycopg
        if not database_url:
            raise ValueError("DATABASE_URL is required")
        self.conn = psycopg.connect(
            database_url.replace("postgresql+psycopg://", "postgresql://", 1),
            autocommit=True,
        )
        self._registry: dict[tuple[int, str], dict[str, Any]] = {}
        self._run_id: int | None = None
        self._seen = 0
        self._saved = 0
        self._completed: set[str] = set()

    def close(self) -> None:
        self.conn.close()

    def validate_schema(self) -> None:
        missing = self.conn.execute(
            """SELECT required.section_id
               FROM (VALUES (1),(2),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14)) AS required(section_id)
               LEFT JOIN field_sections fs USING (section_id)
               WHERE fs.section_id IS NULL"""
        ).fetchall()
        if missing:
            raise RuntimeError("Target database is missing amoCRM field sections: " +
                               ", ".join(str(row[0]) for row in missing))
        for table in ("source_records", "field_registry", "record_identity_fields",
                      "ingestion_runs", "ingestion_checkpoints", "ingestion_quarantine"):
            exists = self.conn.execute(
                "SELECT to_regclass(%s)", (f"public.{table}",)
            ).fetchone()[0]
            if exists is None:
                raise RuntimeError(f"Target database is missing public.{table}")

    def _field(self, section_id: int, field_number: str) -> dict[str, Any]:
        key = (section_id, field_number)
        if key not in self._registry:
            row = self.conn.execute(
                """SELECT registry_id, storage_table, physical_columns, update_policy
                   FROM field_registry
                   WHERE section_id=%s AND source_field_number=%s AND is_identity_field""",
                key,
            ).fetchone()
            if not row:
                raise RuntimeError(
                    f"Missing identity field {field_number} for amoCRM section {section_id}"
                )
            columns = row[2] if isinstance(row[2], dict) else json.loads(row[2])
            self._registry[key] = {
                "registry_id": int(row[0]),
                "table": str(row[1]),
                "columns": columns,
                "policy": str(row[3]).split(":", 1)[0].strip(),
            }
        return self._registry[key]

    def start_run(self, mode: str) -> int:
        row = self.conn.execute(
            """INSERT INTO ingestion_runs(source_name,status,cursor_start,cursor_end,details)
               VALUES (%s,'running',%s,%s,%s) RETURNING run_id""",
            (SOURCE, mode, "contacts=all;deals=2024-01-01;activities=2026-01-01",
             Jsonb({"activity_start_epoch": ACTIVITY_START_EPOCH,
                    "deal_start_epoch": DEAL_START_EPOCH})),
        ).fetchone()
        self._run_id = int(row[0])
        return self._run_id

    def get_state(self, stream: str) -> tuple[int | None, bool] | None:
        row = self.conn.execute(
            """SELECT checkpoint_value FROM ingestion_checkpoints
               WHERE source_name=%s AND stream_name=%s""",
            (SOURCE, stream),
        ).fetchone()
        if not row or row[0] is None:
            return None
        return (_epoch(row[0]), True)

    def mark_started(self, _stream: str) -> None:
        return None

    def mark_complete(self, stream: str) -> None:
        self._completed.add(stream)

    def _quarantine(self, stream: str, row: dict[str, Any], reason: str) -> None:
        self.conn.execute(
            """INSERT INTO ingestion_quarantine
               (source_name,stream_name,reason,raw_payload,external_record_id,ingestion_run_id)
               VALUES (%s,%s,%s,%s,%s,%s)""",
            (SOURCE, stream, reason, Jsonb(_json_safe(row)), None, self._run_id),
        )

    def _save_one(
        self,
        stream: str,
        row: dict[str, Any],
        section_id: int,
        record_kind: str,
        field_number: str,
        external_id: str,
    ) -> None:
        identity = self._field(section_id, field_number)
        table = identity["table"]
        if not re.fullmatch(r"src_[a-z0-9_]+", table):
            raise RuntimeError(f"Unsafe generated table name: {table!r}")
        column = identity["columns"].get("value")
        if not column or not re.fullmatch(r"f_[a-z0-9_]+", str(column)):
            raise RuntimeError(f"Invalid identity column for section {section_id}")

        source_created_at = _source_datetime(row.get("created_at"))
        source_updated_at = _source_datetime(row.get("updated_at"))
        raw = {k: v for k, v in row.items() if k != "_collector_entity_type"}
        conflict = sql.SQL(
            "ON CONFLICT (section_id,record_kind,record_key) "
            "WHERE analysis_run_id IS NULL "
        )
        if identity["policy"] == "A2":
            conflict += sql.SQL("DO NOTHING")
        else:
            conflict += sql.SQL(
                """DO UPDATE SET raw_payload=EXCLUDED.raw_payload,
                   source_created_at=EXCLUDED.source_created_at,
                   source_updated_at=EXCLUDED.source_updated_at,
                   ingestion_run_id=EXCLUDED.ingestion_run_id, ingested_at=now()
                   WHERE source_records.raw_payload IS DISTINCT FROM EXCLUDED.raw_payload"""
            )
        insert = sql.SQL(
            """INSERT INTO source_records
               (section_id,record_kind,record_key,identity_origin,external_record_id,
                key_registry_id,update_policy,raw_payload,source_created_at,source_updated_at,
                source_timezone,timezone_resolution,ingestion_run_id,is_deleted)
               VALUES (%s,%s,%s,'source',%s,%s,%s,%s,%s,%s,'UTC',%s,%s,%s) """
        ) + conflict + sql.SQL(" RETURNING record_id")
        with self.conn.transaction():
            result = self.conn.execute(
                insert,
                (section_id, record_kind, external_id, external_id, identity["registry_id"],
                 identity["policy"], Jsonb(_json_safe(raw)), source_created_at, source_updated_at,
                 "unix_epoch" if source_created_at or source_updated_at else "unknown",
                 self._run_id, row.get("is_deleted")),
            ).fetchone()
            if result:
                record_id = int(result[0])
            else:
                found = self.conn.execute(
                    """SELECT record_id FROM source_records
                       WHERE section_id=%s AND record_kind=%s AND record_key=%s
                         AND analysis_run_id IS NULL""",
                    (section_id, record_kind, external_id),
                ).fetchone()
                if not found:
                    raise RuntimeError(f"Failed to persist amoCRM {stream} record {external_id}")
                record_id = int(found[0])

            self.conn.execute(
                sql.SQL("INSERT INTO {} (record_id,section_id,{}) VALUES (%s,%s,%s) "
                        "ON CONFLICT (record_id) DO UPDATE SET {}=EXCLUDED.{}").format(
                    sql.Identifier("public", table), sql.Identifier(column),
                    sql.Identifier(column), sql.Identifier(column),
                ),
                (record_id, section_id, external_id),
            )

    def _save_resource_record(self, stream: str, row: dict[str, Any]) -> int:
        mapping = _identity_for(stream, row)
        if mapping is None:
            self._quarantine(stream, row, "unsupported_amoCRM_record_kind")
            return 0
        section_id, record_kind, field_number = mapping
        external_id = _record_id(row)
        if external_id is None:
            self._quarantine(stream, row, "missing_source_id")
            return 0

        self._save_one(stream, row, section_id, record_kind, field_number, external_id)
        saved = 1
        if stream in {"leads_notes", "contacts_notes"}:
            note_type = str(row.get("note_type") or row.get("type") or "").lower()
            if note_type.startswith("call_") or note_type == "call":
                self._save_one(stream, row, 7, "amocrm_call_note", "147", external_id)
                saved += 1
        return saved

    def upsert_page(self, stream: str, rows: list[dict[str, Any]]) -> int:
        saved = 0
        for original in rows:
            self._seen += 1
            row = dict(original)
            if stream in {"events", "tasks"} or stream.endswith("_notes"):
                created = _epoch(row.get("created_at"))
                if created is None or created < ACTIVITY_START_EPOCH:
                    continue
            if stream == "leads":
                created = _epoch(row.get("created_at"))
                if created is None or created < DEAL_START_EPOCH:
                    continue
            saved += self._save_resource_record(stream, row)
        self._saved += saved
        return saved

    def finish_run(self, run_id: int, status: str, records_seen: int,
                   details: dict[str, Any], error: str | None = None) -> None:
        detail = dict(details)
        detail.setdefault("records_seen", max(records_seen, self._seen))
        detail.setdefault("records_saved", self._saved)
        with self.conn.transaction():
            self.conn.execute(
                """UPDATE ingestion_runs SET finished_at=now(),status=%s,records_seen=%s,
                   records_saved=%s,details=%s,error_summary=%s WHERE run_id=%s""",
                (status, max(records_seen, self._seen), self._saved, Jsonb(_json_safe(detail)), error, run_id),
            )
            if status == "succeeded":
                now_epoch = str(int(datetime.now(timezone.utc).timestamp()))
                for stream in sorted(self._completed):
                    self.conn.execute(
                        """INSERT INTO ingestion_checkpoints(source_name,stream_name,checkpoint_value)
                           VALUES (%s,%s,%s)
                           ON CONFLICT (source_name,stream_name) DO UPDATE SET
                             checkpoint_value=EXCLUDED.checkpoint_value,updated_at=now()""",
                        (SOURCE, stream, now_epoch),
                    )
