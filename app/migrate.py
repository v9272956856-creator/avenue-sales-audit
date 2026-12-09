"""Apply versioned PostgreSQL migrations before the API starts."""
from pathlib import Path

import psycopg
import sqlparse

from app.settings import settings

MIGRATION_VERSION = "001_initial_schema"
MIGRATION_FILES = sorted(
    (Path(__file__).resolve().parents[1] / "migrations").glob("001_initial_schema_part_*.sql")
)


def sqlalchemy_url_to_psycopg(url: str) -> str:
    return url.replace("postgresql+psycopg://", "postgresql://", 1)


def main() -> None:
    if not MIGRATION_FILES:
        raise RuntimeError("No initial schema migration parts were found")
    with psycopg.connect(sqlalchemy_url_to_psycopg(settings.database_url)) as connection:
        with connection.transaction():
            connection.execute("SELECT pg_advisory_xact_lock(7112042026)")
            connection.execute(
                "CREATE TABLE IF NOT EXISTS schema_migrations "
                "(version text PRIMARY KEY, applied_at timestamptz NOT NULL DEFAULT now())"
            )
            applied = connection.execute(
                "SELECT 1 FROM schema_migrations WHERE version = %s",
                (MIGRATION_VERSION,),
            ).fetchone()
            if applied:
                print(f"Migration {MIGRATION_VERSION} is already applied")
                return
            for migration_file in MIGRATION_FILES:
                migration_sql = migration_file.read_text(encoding="utf-8")
                for statement in sqlparse.split(migration_sql):
                    if statement.strip():
                        connection.execute(statement, prepare=False)
    print(f"Applied migration {MIGRATION_VERSION}")


if __name__ == "__main__":
    main()
