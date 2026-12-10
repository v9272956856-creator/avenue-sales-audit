from __future__ import annotations

import json
import re
from datetime import datetime, timezone
from typing import Any

SAFE_SCHEMA = re.compile(r"^[a-z_][a-z0-9_]{0,62}$")

def _jsonb_safe(value: Any) -> Any:
    """Escape NUL as a reversible visible sequence; PostgreSQL text/jsonb rejects NUL."""
    if isinstance(value, str):
        return value.replace("\x00", r"\u0000")
    if isinstance(value, list):
        return [_jsonb_safe(item) for item in value]
    if isinstance(value, dict):
        return {_jsonb_safe(key): _jsonb_safe(item) for key, item in value.items()}
    return value


class PostgresStore:
    def __init__(self, database_url: str, schema: str = "amocrm_raw"):
        if not SAFE_SCHEMA.fullmatch(schema):
            raise ValueError("DB_SCHEMA должен содержать только строчные латинские буквы, цифры и _")
        import psycopg
        self.schema = schema
        self.database_url = database_url
        self.conn = psycopg.connect(self.database_url, autocommit=False)

    def _ensure_connection(self) -> None:
        """Ping the database and reconnect if a long API collection outlived the socket."""
        import psycopg

        closed = getattr(self.conn, "closed", None)
        if closed is None:
            return
        if closed:
            self.conn = psycopg.connect(self.database_url, autocommit=False)
            return
        try:
            self.conn.execute("SELECT 1")
            self.conn.commit()
        except psycopg.Error:
            try:
                self.conn.rollback()
                self.conn.execute("SELECT 1")
                self.conn.commit()
                return
            except psycopg.Error:
                try:
                    self.conn.close()
                except psycopg.Error:
                    pass
                self.conn = psycopg.connect(self.database_url, autocommit=False)

    def heartbeat(self) -> None:
        """Keep the database session alive while related entities are fetched from amoCRM."""
        self._ensure_connection()

    def close(self) -> None:
        self.conn.close()

    def install_schema(self) -> None:
        self._ensure_connection()
        # Render schema from our fixed template using safely-quoted identifier.
        from psycopg import sql
        qschema = sql.Identifier(self.schema)
        self.conn.execute(sql.SQL("CREATE SCHEMA IF NOT EXISTS {} ").format(qschema))
        self.conn.execute(sql.SQL("""
          CREATE TABLE IF NOT EXISTS {}.records (
            entity_type text NOT NULL, external_id text NOT NULL,
            source_updated_at timestamptz, raw jsonb NOT NULL,
            ingested_at timestamptz NOT NULL DEFAULT now(),
            PRIMARY KEY (entity_type, external_id))
        """).format(qschema))
        self.conn.execute(sql.SQL("CREATE INDEX IF NOT EXISTS records_updated_idx ON {}.records (entity_type, source_updated_at)").format(qschema))
        self.conn.execute(sql.SQL("""
          CREATE TABLE IF NOT EXISTS {}.sync_state (
            entity_type text PRIMARY KEY, last_success_at timestamptz NOT NULL,
            max_source_timestamp bigint, complete boolean NOT NULL DEFAULT false,
            rows_seen bigint NOT NULL DEFAULT 0)
        """).format(qschema))
        self.conn.execute(sql.SQL("""
          CREATE TABLE IF NOT EXISTS {}.sync_runs (
            id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
            started_at timestamptz NOT NULL DEFAULT now(), finished_at timestamptz,
            mode text NOT NULL, status text NOT NULL, records_seen bigint NOT NULL DEFAULT 0,
            details jsonb NOT NULL DEFAULT '{{}}'::jsonb)
        """).format(qschema))
        self.conn.commit()

    def start_run(self, mode: str) -> int:
        self._ensure_connection()
        cur = self.conn.execute(
            f'INSERT INTO "{self.schema}".sync_runs(mode,status) VALUES (%s,%s) RETURNING id',
            (mode, "running"),
        )
        run_id = cur.fetchone()[0]
        self.conn.commit()
        return run_id

    def upsert_page(self, entity_type: str, rows: list[dict[str, Any]]) -> int:
        from psycopg.types.json import Jsonb
        if not rows:
            return 0
        self._ensure_connection()
        values = []
        max_ts = None
        for row in rows:
            record_id = row.get("id", row.get("talk_id", row.get("key", row.get("code"))))
            if record_id is None:
                # Skip invalid rows rather than inventing a non-source identifier.
                continue
            updated = row.get("created_at") if entity_type == "events" else row.get("updated_at")
            if isinstance(updated, int):
                max_ts = max(max_ts or updated, updated)
                updated_at = datetime.fromtimestamp(updated, timezone.utc)
            else:
                updated_at = None
            values.append((entity_type, str(record_id), updated_at, Jsonb(_jsonb_safe(row))))
        if not values:
            return 0
        try:
            with self.conn.cursor() as cur:
                cur.executemany(
                    f'''INSERT INTO "{self.schema}".records(entity_type,external_id,source_updated_at,raw)
                        VALUES (%s,%s,%s,%s)
                        ON CONFLICT(entity_type,external_id) DO UPDATE SET
                          source_updated_at=EXCLUDED.source_updated_at,
                          raw=EXCLUDED.raw, ingested_at=now()''',
                    values,
                )
                cur.execute(
                    f'''INSERT INTO "{self.schema}".sync_state(entity_type,last_success_at,max_source_timestamp,complete,rows_seen)
                        VALUES (%s,now(),%s,false,%s)
                        ON CONFLICT(entity_type) DO UPDATE SET last_success_at=now(),
                          max_source_timestamp=GREATEST("{self.schema}".sync_state.max_source_timestamp, EXCLUDED.max_source_timestamp),
                          rows_seen="{self.schema}".sync_state.rows_seen+EXCLUDED.rows_seen,
                          complete=false''',
                    (entity_type, max_ts, len(values)),
                )
            self.conn.commit()
        except Exception as exc:
            self.conn.rollback()
            raise RuntimeError(f"Не удалось сохранить {entity_type}: {exc}") from exc
        return len(values)

    def get_state(self, entity_type: str) -> tuple[int | None, bool] | None:
        self._ensure_connection()
        row = self.conn.execute(
            f'SELECT max_source_timestamp,complete FROM "{self.schema}".sync_state WHERE entity_type=%s',
            (entity_type,),
        ).fetchone()
        return row if row else None

    def mark_complete(self, entity_type: str) -> None:
        self._ensure_connection()
        self.conn.execute(
            f'''INSERT INTO "{self.schema}".sync_state(entity_type,last_success_at,max_source_timestamp,complete,rows_seen)
                VALUES (%s,now(),NULL,true,0) ON CONFLICT(entity_type) DO UPDATE SET last_success_at=now(),complete=true''',
            (entity_type,),
        )
        self.conn.commit()

    def mark_started(self, entity_type: str) -> None:
        self._ensure_connection()
        self.conn.execute(
            f'''INSERT INTO "{self.schema}".sync_state(entity_type,last_success_at,max_source_timestamp,complete,rows_seen)
                VALUES (%s,now(),NULL,false,0) ON CONFLICT(entity_type) DO UPDATE SET complete=false''',
            (entity_type,),
        )
        self.conn.commit()

    def finish_run(self, run_id: int, status: str, records_seen: int, details: dict[str, Any]) -> None:
        from psycopg.types.json import Jsonb

        self._ensure_connection()
        self.conn.execute(
            f'UPDATE "{self.schema}".sync_runs SET finished_at=now(),status=%s,records_seen=%s,details=%s WHERE id=%s',
            (status, records_seen, Jsonb(details), run_id),
        )
        self.conn.commit()

