from __future__ import annotations

import json
import re
from datetime import date, datetime
from typing import Any

from psycopg import sql
from psycopg.types.json import Jsonb


SOURCE = "Radist"
STREAM = "messages"
SECTIONS = {17: "radist_message", 18: "radist_contact", 19: "radist_author"}


def _paired_temporal_value(value: Any, date_column: str, timestamp_column: str) -> tuple[str, Any]:
    """Choose one physical representation when a registry field has date and timestamp columns."""
    if isinstance(value, datetime):
        return timestamp_column, value
    if isinstance(value, date):
        return date_column, value
    if isinstance(value, str):
        text = value.strip()
        if len(text) > 10 and text[:10].count("-") == 2 and text[10] in {"T", " "}:
            return timestamp_column, value
        return date_column, value[:10]
    return timestamp_column, value


class PostgresStore:
    """Writes source-owned data to source_records and generated typed sections."""

    def __init__(self, database_url: str) -> None:
        import psycopg
        if not database_url:
            raise ValueError("DATABASE_URL is required")
        self.conn = psycopg.connect(database_url.replace("postgresql+psycopg://", "postgresql://", 1), autocommit=True)
        self._registry: dict[int, list[dict[str, Any]]] = {}

    def close(self) -> None:
        self.conn.close()

    def load_registry(self, section_id: int) -> list[dict[str, Any]]:
        if section_id not in self._registry:
            rows = self.conn.execute(
                """SELECT registry_id, source_field_number, storage_table, physical_columns,
                          is_identity_field
                   FROM field_registry WHERE section_id=%s ORDER BY registry_id""",
                (section_id,),
            ).fetchall()
            if not rows:
                raise RuntimeError(f"section_id={section_id} absent from field_registry; apply database migrations first")
            self._registry[section_id] = [
                {"registry_id": int(r[0]), "number": str(r[1]), "table": r[2],
                 "columns": r[3] if isinstance(r[3], dict) else json.loads(r[3]),
                 "identity": bool(r[4])} for r in rows
            ]
        return self._registry[section_id]

    def save(self, section_id: int, record_kind: str, external_id: str, raw: dict[str, Any], values: dict[str, Any], run_id: int, timezone_resolution: str = "unknown") -> None:
        registry = self.load_registry(section_id)
        identity = next((f for f in registry if f["identity"]), None)
        if identity is None:
            raise RuntimeError(f"section_id={section_id} has no identity field")
        with self.conn.transaction():
            row = self.conn.execute(
                """INSERT INTO source_records
                   (section_id,record_kind,record_key,identity_origin,external_record_id,
                    key_registry_id,update_policy,raw_payload,source_timezone,timezone_resolution,ingestion_run_id)
                   VALUES (%s,%s,%s,'source',%s,%s,'A1',%s,'UTC',%s,%s)
                   ON CONFLICT (section_id,record_kind,record_key) WHERE analysis_run_id IS NULL
                   DO UPDATE SET raw_payload=EXCLUDED.raw_payload,ingestion_run_id=EXCLUDED.ingestion_run_id,
                                 ingested_at=now()
                   WHERE source_records.raw_payload IS DISTINCT FROM EXCLUDED.raw_payload
                   RETURNING record_id""",
                (section_id, record_kind, external_id, external_id, identity["registry_id"], Jsonb(raw), timezone_resolution, run_id),
            ).fetchone()
            if row:
                record_id = int(row[0])
            else:
                record_id = int(self.conn.execute(
                    "SELECT record_id FROM source_records WHERE section_id=%s AND record_kind=%s AND record_key=%s AND analysis_run_id IS NULL",
                    (section_id, record_kind, external_id),
                ).fetchone()[0])
            table = registry[0]["table"]
            if not re.fullmatch(r"src_[a-z0-9_]+", table):
                raise RuntimeError(f"Unsafe generated table name: {table!r}")
            cols: dict[str, Any] = {}
            for field in registry:
                value = values.get(field["number"])
                if value is None:
                    continue
                field_columns = field["columns"]
                date_column = field_columns.get("date")
                timestamp_column = field_columns.get("timestamp") or field_columns.get("at")
                if date_column and timestamp_column:
                    column, stored_value = _paired_temporal_value(value, date_column, timestamp_column)
                    if not re.fullmatch(r"f_[a-z0-9_]+", column):
                        raise RuntimeError(f"Unsafe generated column name: {column!r}")
                    cols[column] = stored_value
                    continue
                for kind, column in field_columns.items():
                    if not re.fullmatch(r"f_[a-z0-9_]+", column):
                        raise RuntimeError(f"Unsafe generated column name: {column!r}")
                    if kind in {"reference_id", "id"}:
                        cols[column] = str(value)
                    elif kind == "display_name":
                        cols[column] = value if isinstance(value, str) else json.dumps(value, ensure_ascii=False)
                    elif kind in {"timestamp", "at"}:
                        cols[column] = value
                    elif kind == "date":
                        cols[column] = value[:10] if isinstance(value, str) else value
                    else:
                        cols[column] = Jsonb(value) if isinstance(value, (dict, list)) else value
            cols.update({"record_id": record_id, "section_id": section_id})
            identifiers = list(cols)
            updates = [c for c in identifiers if c not in {"record_id", "section_id"}]
            stmt = sql.SQL("INSERT INTO {} ({}) VALUES ({}) ON CONFLICT (record_id) DO UPDATE SET {}").format(
                sql.Identifier("public", table), sql.SQL(",").join(map(sql.Identifier, identifiers)),
                sql.SQL(",").join(sql.Placeholder() for _ in identifiers),
                sql.SQL(",").join(sql.SQL("{}=EXCLUDED.{}").format(sql.Identifier(c), sql.Identifier(c)) for c in updates),
            )
            self.conn.execute(stmt, [cols[c] for c in identifiers])

    def start_run(self) -> int:
        row = self.conn.execute(
            "INSERT INTO ingestion_runs(source_name,status,cursor_start,cursor_end) VALUES (%s,'running',%s,%s) RETURNING run_id",
            (SOURCE, None, None),
        ).fetchone()
        return int(row[0])

    def finish_run(self, run_id: int, status: str, seen: int, saved: int, details: dict[str, Any], error: str | None = None) -> None:
        self.conn.execute(
            "UPDATE ingestion_runs SET finished_at=now(),status=%s,records_seen=%s,records_saved=%s,details=%s,error_summary=%s WHERE run_id=%s",
            (status, seen, saved, Jsonb(details), error, run_id),
        )

    def chats_to_scan(self) -> set[str]:
        rows = self.conn.execute(
            "SELECT DISTINCT f_004_id_chata_radist FROM public.src_17_radist_1_dannye_soobshcheniya_radist WHERE f_004_id_chata_radist IS NOT NULL"
        ).fetchall()
        return {str(r[0]) for r in rows}

    def oldest_message_until(self, chat_id: str, start_date: date) -> str | None:
        row = self.conn.execute(
            """SELECT to_char(
                       COALESCE(f_009_data_otpravki_at,
                                f_009_data_otpravki_date::timestamp AT TIME ZONE 'UTC')
                           AT TIME ZONE 'UTC',
                       'YYYY-MM-DD"T"HH24:MI:SS.US"Z"')
               FROM public.src_17_radist_1_dannye_soobshcheniya_radist
               WHERE f_004_id_chata_radist=%s
                 AND COALESCE(f_009_data_otpravki_at,
                              f_009_data_otpravki_date::timestamp AT TIME ZONE 'UTC')
                     >= (%s::date::timestamp AT TIME ZONE 'UTC')
               ORDER BY COALESCE(f_009_data_otpravki_at,
                                 f_009_data_otpravki_date::timestamp AT TIME ZONE 'UTC') ASC,
                        f_001_id_soobshcheniya_radist ASC
               LIMIT 1""",
            (str(chat_id), start_date),
        ).fetchone()
        return str(row[0]) if row and row[0] else None

    def message_boundaries(self, start_date: date) -> dict[str, str]:
        """Load the oldest stored message timestamp for every chat in one query."""
        rows = self.conn.execute(
            """SELECT f_004_id_chata_radist::text,
                      to_char(
                          min(COALESCE(f_009_data_otpravki_at,
                                       f_009_data_otpravki_date::timestamp AT TIME ZONE 'UTC'))
                              AT TIME ZONE 'UTC',
                          'YYYY-MM-DD"T"HH24:MI:SS.US"Z"')
               FROM public.src_17_radist_1_dannye_soobshcheniya_radist
               WHERE f_004_id_chata_radist IS NOT NULL
                 AND COALESCE(f_009_data_otpravki_at,
                              f_009_data_otpravki_date::timestamp AT TIME ZONE 'UTC')
                     >= (%s::date::timestamp AT TIME ZONE 'UTC')
               GROUP BY f_004_id_chata_radist""",
            (start_date,),
        ).fetchall()
        return {str(row[0]): str(row[1]) for row in rows if row[0] is not None and row[1] is not None}

    def load_resume_chat_checkpoint(self, start_date: date) -> set[str]:
        row = self.conn.execute(
            """SELECT checkpoint_value
               FROM public.ingestion_checkpoints
               WHERE source_name=%s AND stream_name=%s""",
            (SOURCE, "messages_resume"),
        ).fetchone()
        if not row or not row[0]:
            return set()
        try:
            checkpoint = json.loads(row[0])
        except (TypeError, ValueError):
            return set()
        if checkpoint.get("status") != "in_progress" or checkpoint.get("start_date") != start_date.isoformat():
            return set()
        values = checkpoint.get("completed_chat_ids", [])
        return {str(value) for value in values if value is not None}

    def save_resume_chat_checkpoint(
        self,
        start_date: date,
        completed_chat_ids: set[str],
        complete: bool = False,
    ) -> None:
        checkpoint = {
            "status": "complete" if complete else "in_progress",
            "start_date": start_date.isoformat(),
            "completed_chat_ids": sorted(completed_chat_ids),
        }
        self.conn.execute(
            """INSERT INTO public.ingestion_checkpoints
                   (source_name, stream_name, checkpoint_value, updated_at)
               VALUES (%s, %s, %s, now())
               ON CONFLICT (source_name, stream_name)
               DO UPDATE SET checkpoint_value=EXCLUDED.checkpoint_value,
                             updated_at=now()""",
            (SOURCE, "messages_resume", json.dumps(checkpoint, separators=(",", ":"))),
        )

    def clear_resume_chat_checkpoint(self) -> None:
        self.conn.execute(
            """UPDATE public.ingestion_checkpoints
               SET checkpoint_value=NULL, updated_at=now()
               WHERE source_name=%s AND stream_name=%s""",
            (SOURCE, "messages_resume"),
        )

    def has_message(self, message_id: str) -> bool:
        return self.conn.execute(
            "SELECT 1 FROM source_records WHERE section_id=17 AND record_kind='radist_message' AND record_key=%s AND analysis_run_id IS NULL",
            (message_id,),
        ).fetchone() is not None
