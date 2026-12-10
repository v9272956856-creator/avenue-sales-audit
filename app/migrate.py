"""Apply ordered PostgreSQL migrations before the API starts."""
from pathlib import Path

import psycopg
import sqlparse

from app.settings import settings

ROOT = Path(__file__).resolve().parents[1]
MIGRATION_DIR = ROOT / "migrations"
INITIAL_PARTS = sorted(MIGRATION_DIR.glob("001_initial_schema_part_*.sql"))
FOLLOW_UP_MIGRATIONS = sorted(
    path
    for path in MIGRATION_DIR.glob("[0-9][0-9][0-9]_*.sql")
    if not path.name.startswith("001_initial_schema_part_")
)
MIGRATION_PLANS = [
    ("001_initial_schema", INITIAL_PARTS),
    *((path.stem, [path]) for path in FOLLOW_UP_MIGRATIONS),
]


def sqlalchemy_url_to_psycopg(url: str) -> str:
    return url.replace("postgresql+psycopg://", "postgresql://", 1)


def main() -> None:
    if not INITIAL_PARTS:
        raise RuntimeError("No initial schema migration parts were found")
    with psycopg.connect(sqlalchemy_url_to_psycopg(settings.database_url)) as connection:
        with connection.transaction():
            connection.execute("SELECT pg_advisory_xact_lock(7112042026)")
            connection.execute(
                "CREATE TABLE IF NOT EXISTS schema_migrations "
                "(version text PRIMARY KEY, applied_at timestamptz NOT NULL DEFAULT now())"
            )
            for version, migration_files in MIGRATION_PLANS:
                applied = connection.execute(
                    "SELECT 1 FROM schema_migrations WHERE version = %s",
                    (version,),
                ).fetchone()
                if applied:
                    print(f"Migration {version} is already applied")
                    continue
                for migration_file in migration_files:
                    if not migration_file.is_file():
                        raise RuntimeError(f"Migration file not found: {migration_file.name}")
                    migration_sql = migration_file.read_text(encoding="utf-8")
                    for statement in sqlparse.split(migration_sql):
                        if statement.strip():
                            connection.execute(statement, prepare=False)
                print(f"Applied migration {version}")


if __name__ == "__main__":
    main()
