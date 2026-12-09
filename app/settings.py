from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    database_url: str = "postgresql+psycopg://avenue_app:change_me_locally@localhost:5433/avenue_audit"
    report_timezone: str = "Europe/Samara"

    model_config = SettingsConfigDict(env_file=".env", extra="ignore")


settings = Settings()
