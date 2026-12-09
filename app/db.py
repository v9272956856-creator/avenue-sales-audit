from sqlalchemy import create_engine, text

from app.settings import settings

engine = create_engine(settings.database_url, pool_pre_ping=True)


def database_status() -> dict[str, int | str]:
    with engine.connect() as connection:
        version = connection.execute(
            text("SELECT version FROM schema_migrations ORDER BY applied_at DESC LIMIT 1")
        ).scalar_one_or_none()
        fields = connection.execute(text("SELECT count(*) FROM field_registry")).scalar_one()
        sections = connection.execute(text("SELECT count(*) FROM field_sections")).scalar_one()
    if version != "001_initial_schema" or fields != 821 or sections != 36:
        raise RuntimeError("База не соответствует исходной спецификации данных")
    return {"schema_version": version, "specification_fields": fields, "specification_sections": sections}
