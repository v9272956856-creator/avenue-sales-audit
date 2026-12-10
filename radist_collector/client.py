from __future__ import annotations

import time
from datetime import date, datetime
from typing import Any, Iterator
from urllib.parse import urljoin

import httpx


class RadistAPIError(RuntimeError):
    pass


class RadistClient:
    """Read-only Radist v2 client with bounded retries and documented limits."""

    def __init__(self, api_key: str, company_id: str, base_url: str = "https://api.radist.online/v2/", timeout: float = 30.0, client: httpx.Client | None = None):
        if not api_key or not company_id:
            raise ValueError("RADIST_API_KEY and RADIST_COMPANY_ID are required")
        self.company_id = str(company_id)
        self.base_url = base_url.rstrip("/") + "/"
        self.client = client or httpx.Client(timeout=timeout, headers={"X-Api-Key": api_key, "Accept": "application/json"})
        self._last_request = 0.0

    def close(self) -> None:
        self.client.close()

    def get(self, path: str, params: dict[str, Any] | None = None, heavy: bool = False) -> dict[str, Any] | list[Any]:
        interval = 1.0 if heavy else 0.21
        for attempt in range(6):
            delay = interval - (time.monotonic() - self._last_request)
            if delay > 0:
                time.sleep(delay)
            url = urljoin(self.base_url, f"companies/{self.company_id}/{path.lstrip('/')}")
            response = self.client.get(url, params=params)
            self._last_request = time.monotonic()
            if response.status_code == 429 or response.status_code >= 500:
                if attempt == 5:
                    break
                retry_after = response.headers.get("Retry-After")
                try:
                    pause = max(float(retry_after), interval) if retry_after else min(2 ** attempt, 30)
                except ValueError:
                    pause = min(2 ** attempt, 30)
                time.sleep(pause)
                continue
            if response.is_error:
                raise RadistAPIError(f"Radist GET {path} failed: HTTP {response.status_code}: {response.text[:1000]}")
            payload = response.json()
            if not isinstance(payload, (dict, list)):
                raise RadistAPIError(f"Unexpected JSON root for {path}: {type(payload).__name__}")
            return payload
        raise RadistAPIError(
            f"Radist GET {path} failed after retries: HTTP {response.status_code}; params={params or {}}"
        )

    @staticmethod
    def _data(payload: dict[str, Any] | list[Any], key: str) -> list[dict[str, Any]]:
        if isinstance(payload, list):
            value = payload
        else:
            value = payload.get("data", payload)
            if isinstance(value, dict):
                value = value.get(key, value.get("items", []))
        if not isinstance(value, list):
            return []
        return [item for item in value if isinstance(item, dict)]

    def _cursor_pages(self, path: str, key: str, params: dict[str, Any] | None = None, heavy: bool = False) -> Iterator[dict[str, Any]]:
        query = dict(params or {})
        cursor = None
        seen: set[str] = set()
        while True:
            if cursor:
                query["cursor"] = cursor
            payload = self.get(path, query, heavy=heavy)
            yield from self._data(payload, key)
            meta = payload.get("response_metadata") or {} if isinstance(payload, dict) else {}
            next_cursor = meta.get("next_cursor") or meta.get("cursor") or (
                payload.get("next_cursor") if isinstance(payload, dict) else None
            )
            if not next_cursor or str(next_cursor) in seen:
                break
            cursor = str(next_cursor)
            seen.add(cursor)

    def chat_sources(self) -> Iterator[dict[str, Any]]:
        yield from self._cursor_pages("messaging/chats/sources/", "sources")

    def chats(self, connection_ids: list[str] | None = None) -> Iterator[dict[str, Any]]:
        # This inbox endpoint is limited to one request per second by Radist.
        params: dict[str, Any] = {"sort_order": "new_first"} if connection_ids else {}
        if connection_ids:
            params["connection_ids"] = connection_ids
        yield from self._cursor_pages("messaging/chats/with_contacts/", "contacts", params, heavy=True)

    def contacts(self) -> Iterator[dict[str, Any]]:
        yield from self._cursor_pages("contacts/", "contacts", heavy=True)

    def messages(
        self,
        chat_id: str | int,
        start_date: str | date | None = None,
        until: str | None = None,
    ) -> Iterator[dict[str, Any]]:
        lower_bound = date.fromisoformat(start_date) if isinstance(start_date, str) else start_date
        cursor = until
        seen: set[str] = set()
        while True:
            params: dict[str, Any] = {"chat_id": chat_id}
            if cursor:
                params["until"] = cursor
            payload = self.get("messaging/messages/", params)
            batch = self._data(payload, "messages")
            if not batch:
                break
            older_than_start = False
            for message in batch:
                created_at = message.get("created_at")
                if lower_bound is not None and created_at:
                    try:
                        parsed = datetime.fromisoformat(str(created_at).replace("Z", "+00:00"))
                        message_day = parsed.date()
                    except ValueError:
                        message_day = None
                    if message_day is not None and message_day < lower_bound:
                        older_than_start = True
                        break
                yield message
            if older_than_start:
                break
            # API docs specify newest-to-oldest and `until` pagination. The oldest
            # item ID/timestamp is passed as the exclusive next-page boundary.
            oldest = batch[-1]
            until_value = oldest.get("created_at") or oldest.get("message_id")
            if until_value is None or str(until_value) in seen:
                break
            cursor = until_value
            seen.add(str(until_value))
