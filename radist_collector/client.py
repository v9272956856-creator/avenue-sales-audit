from __future__ import annotations

import time
import threading
from datetime import date, datetime
from typing import Any, Iterator
from urllib.parse import urljoin

import httpx


class RadistAPIError(RuntimeError):
    pass


class RequestRateLimiter:
    """Thread-safe start-time limiter with a shared cooldown after HTTP 429."""

    def __init__(self, requests_per_second: float) -> None:
        if requests_per_second <= 0:
            raise ValueError("requests_per_second must be positive")
        self.interval = 1.0 / requests_per_second
        self._condition = threading.Condition()
        self._next_at = 0.0
        self._blocked_until = 0.0

    def acquire(self) -> None:
        while True:
            with self._condition:
                now = time.monotonic()
                eligible_at = max(self._next_at, self._blocked_until)
                if now >= eligible_at:
                    self._next_at = now + self.interval
                    return
                self._condition.wait(timeout=eligible_at - now)

    def defer(self, seconds: float) -> None:
        with self._condition:
            blocked_until = time.monotonic() + max(0.0, seconds)
            self._blocked_until = max(self._blocked_until, blocked_until)
            self._next_at = max(self._next_at, self._blocked_until)
            self._condition.notify_all()


class RadistClient:
    """Read-only Radist v2 client with bounded retries and documented limits."""

    def __init__(self, api_key: str, company_id: str, base_url: str = "https://api.radist.online/v2/", timeout: float = 30.0, client: httpx.Client | None = None):
        if not api_key or not company_id:
            raise ValueError("RADIST_API_KEY and RADIST_COMPANY_ID are required")
        self.company_id = str(company_id)
        self.base_url = base_url.rstrip("/") + "/"
        self.client = client or httpx.Client(timeout=timeout, headers={"X-Api-Key": api_key, "Accept": "application/json"})
        # Radist documents 5 req/s globally and 1 req/s for heavy endpoints.
        # Keep 20% headroom and share these limiters across worker threads.
        self._request_limiter = RequestRateLimiter(4.0)
        self._heavy_limiter = RequestRateLimiter(0.8)

    def close(self) -> None:
        self.client.close()

    def get(self, path: str, params: dict[str, Any] | None = None, heavy: bool = False) -> dict[str, Any] | list[Any]:
        for attempt in range(6):
            if heavy:
                self._heavy_limiter.acquire()
            self._request_limiter.acquire()
            url = urljoin(self.base_url, f"companies/{self.company_id}/{path.lstrip('/')}")
            response = self.client.get(url, params=params)
            if response.status_code == 429 or response.status_code >= 500:
                if attempt == 5:
                    break
                retry_after = response.headers.get("Retry-After")
                try:
                    if response.status_code == 429:
                        pause = max(float(retry_after), 3.0) if retry_after else max(3.0, 2 ** attempt)
                    else:
                        pause = max(float(retry_after), 1.0) if retry_after else min(2 ** attempt, 30)
                except (TypeError, ValueError):
                    pause = max(3.0, 2 ** attempt) if response.status_code == 429 else min(2 ** attempt, 30)
                if response.status_code == 429:
                    # Pause every worker together; independent retries can create a
                    # second burst and trigger Radist's temporary block.
                    self._request_limiter.defer(pause)
                    if heavy:
                        self._heavy_limiter.defer(pause)
                else:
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
