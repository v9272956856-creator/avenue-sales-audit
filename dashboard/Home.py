import os

import httpx
import streamlit as st

st.set_page_config(page_title="Avenue | Контроль продаж", page_icon="🧹", layout="wide")
st.title("Контроль качества продаж — Avenue")
st.caption("Новая самостоятельная система. Источники данных ещё не подключены.")

api_url = os.getenv("API_BASE_URL", "http://localhost:8000").rstrip("/")
try:
    response = httpx.get(f"{api_url}/health", timeout=3)
    response.raise_for_status()
    health = response.json()
    st.success(f"API и собственная база доступны. В схеме: {health['specification_fields']} полей в {health['specification_sections']} разделах. Часовой пояс отчётов: {health['report_timezone']}.")
except Exception:
    st.error("Не удалось подключиться к API. Убедитесь, что проект запущен командой из README.")

st.info("Следующий шаг: загрузить и проверить перечни полей источников, затем создать точную схему данных.")
