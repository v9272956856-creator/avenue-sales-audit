from __future__ import annotations

import asyncio
import random
from typing import Any
from urllib.parse import quote

import httpx


class OnlinePBXError(RuntimeError):
    """An OnlinePBX request or response could not be processed safely."""


class OnlinePBXClient:
    """Small async client for OnlinePBX auth and call history endpoints."""

    API_ROOT = "https://api2.onlinepbx.ru"

    def __init__(
        self,
        domain: str,
        auth_key: str,
        *,
        timeout: float = 120.0,
        retries: int = 4,
        transport: httpx.AsyncBaseTransport | None = None,
    ) -> None:
        domain = domain.strip().lower().rstrip(".")
        if not domain.endswith(".onpbx.ru") or any(c in domain for c in "/:@?#"):
            raise ValueError("ONLINEPBX_DOMAIN должен иметь вид имя.onpbx.ru")
        if not auth_key.strip():
            raise ValueError("Не задан ONLINEPBX_AUTH_KEY")
        if retries < 1:
            raise ValueError("retries должен быть не меньше 1")
        self.domain = domain
        self.auth_key = auth_key.strip()
        self.retries = retries
        self._authentication: str | None = None
        self._auth_lock = asyncio.Lock()
        self.client = httpx.AsyncClient(
            base_url=f"{self.API_ROOT}/{quote(domain, safe='.-')}/",
            timeout=timeout,
            transport=transport,
            headers={"Accept": "application/json", "User-Agent": "avenue-sales-audit/onlinepbx"},
        )

    async def close(self) -> None:
        await self.client.aclose()

    async def authenticate(
        self,
        *,
        force: bool = False,
        rejected_key: str | None = None,
    ) -> str:
        async with self._auth_lock:
            if self._authentication and (
                not force or (rejected_key is not None and self._authentication != rejected_key)
            ):
                # Another concurrent request may already have refreshed this
                # rejected key. Reuse that token instead of invalidating it.
                return self._authentication
            response = await self._post("auth.json", data={"auth_key": self.auth_key}, headers={})
            payload = self._json_object(response)
            data = payload.get("data")
            if not isinstance(data, dict) or not data.get("key_id") or not data.get("key"):
                raise OnlinePBXError("OnlinePBX не вернул key_id/key при авторизации")
            if str(payload.get("status")) != "1":
                raise OnlinePBXError("OnlinePBX отклонил авторизацию; проверьте API-ключ и домен")
            self._authentication = f"{data['key_id']}:{data['key']}"
            return self._authentication

    async def history(self, start_epoch: int, end_epoch: int) -> list[dict[str, Any]]:
        """Return every call in an inclusive interval no longer than seven days."""
        if start_epoch < 0 or end_epoch < start_epoch:
            raise ValueError("Неверный интервал времени звонков")
        if end_epoch - start_epoch > 7 * 24 * 60 * 60:
            raise ValueError("OnlinePBX ограничивает один запрос интервалом до 7 суток")

        max_auth_attempts = 4
        key: str | None = None
        for auth_attempt in range(max_auth_attempts):
            key = await self.authenticate(
                force=auth_attempt > 0,
                rejected_key=key if auth_attempt > 0 else None,
            )
            response = await self._post(
                "mongo_history/search.json",
                data={"start_stamp_from": start_epoch, "start_stamp_to": end_epoch},
                headers={"x-pbx-authentication": key},
            )
            payload = self._json_object(response)
            authentication_rejected = (
                payload.get("isNotAuth") is True
                or payload.get("errorCode") == "API_KEY_CHECK_FAILED"
            )
            if authentication_rejected and auth_attempt + 1 < max_auth_attempts:
                # Some history responses report an invalid/expired auth key as
                # API_KEY_CHECK_FAILED. Refresh with bounded backoff before
                # retrying the same window.
                await asyncio.sleep(min(2**auth_attempt, 8))
                continue
            if str(payload.get("status")) != "1":
                code = payload.get("errorCode", "unknown")
                raise OnlinePBXError(f"OnlinePBX вернул ошибку истории звонков (код {code})")
            rows = payload.get("data")
            if rows is None:
                return []
            if not isinstance(rows, list) or any(not isinstance(row, dict) for row in rows):
                raise OnlinePBXError("Неожиданный формат ответа OnlinePBX: data должен быть массивом объектов")
            return rows
        raise OnlinePBXError("OnlinePBX не принял обновлённый ключ")

    async def _post(
        self,
        path: str,
        *,
        data: dict[str, Any],
        headers: dict[str, str] | None = None,
    ) -> httpx.Response:
        last_error: Exception | None = None
        for attempt in range(self.retries):
            try:
                response = await self.client.post(path, data=data, headers=headers or {})
            except httpx.RequestError as exc:
                last_error = exc
                if attempt + 1 == self.retries:
                    break
                await asyncio.sleep(min(2**attempt, 20) + random.random() * 0.2)
                continue
            if response.status_code == 429 or response.status_code >= 500:
                if attempt + 1 == self.retries:
                    break
                await asyncio.sleep(self._retry_delay(response, attempt))
                continue
            if response.is_error:
                raise OnlinePBXError(f"OnlinePBX вернул HTTP {response.status_code}")
            return response
        if last_error:
            raise OnlinePBXError(f"Сетевая ошибка OnlinePBX ({type(last_error).__name__})") from last_error
        raise OnlinePBXError("OnlinePBX продолжает возвращать временные ошибки после повторных запросов")

    @staticmethod
    def _retry_delay(response: httpx.Response, attempt: int) -> float:
        value = response.headers.get("Retry-After", "")
        try:
            return min(max(float(value), 0.0), 60.0)
        except ValueError:
            return float(min(2**attempt, 20))

    @staticmethod
    def _json_object(response: httpx.Response) -> dict[str, Any]:
        try:
            payload = response.json()
        except ValueError as exc:
            raise OnlinePBXError("OnlinePBX вернул ответ не в JSON") from exc
        if not isinstance(payload, dict):
            raise OnlinePBXError("Неожиданный формат ответа OnlinePBX: ожидался JSON-объект")
        return payload


def chunk_windows(start_epoch: int, end_epoch: int, *, window_days: int = 7) -> list[tuple[int, int]]:
    """Split an inclusive range with a one-second overlap at window edges."""
    if start_epoch < 0 or end_epoch < start_epoch:
        raise ValueError("Неверный период выгрузки")
    if not 1 <= window_days <= 7:
        raise ValueError("Размер окна должен быть от 1 до 7 суток")
    width = window_days * 24 * 60 * 60
    windows: list[tuple[int, int]] = []
    current = start_epoch
    while current <= end_epoch:
        last = min(current + width, end_epoch)
        windows.append((current, last))
        # The API documentation gives the timestamp range limit but does not
        # specify boundary inclusivity. Re-querying the boundary second avoids
        # a possible gap; UUID upserts make the duplicate harmless.
        current = last
        if current == end_epoch:
            break
    return windows

