from __future__ import annotations

import asyncio
import random
import time
from collections.abc import AsyncIterator
from typing import Any
from urllib.parse import urljoin, urlparse

import httpx


class AmoCRMError(RuntimeError):
    pass


class RateGate:
    """One shared pacing gate for all concurrent calls in a process."""

    def __init__(self, requests_per_second: float):
        self.interval = 1.0 / requests_per_second
        self._next = 0.0
        self._lock = asyncio.Lock()

    async def wait(self) -> None:
        async with self._lock:
            now = time.monotonic()
            delay = max(0.0, self._next - now)
            self._next = max(now, self._next) + self.interval
        if delay:
            await asyncio.sleep(delay)


class AmoCRMClient:
    def __init__(
        self,
        base_url: str,
        access_token: str,
        *,
        requests_per_second: float = 6.0,
        max_concurrency: int = 6,
        timeout: float = 60.0,
        transport: httpx.AsyncBaseTransport | None = None,
    ):
        parsed = urlparse(base_url)
        if parsed.scheme != "https" or not parsed.netloc:
            raise ValueError("AMOCRM_BASE_URL должен быть полным HTTPS URL аккаунта")
        self.base_url = base_url.rstrip("/") + "/"
        self.gate = RateGate(requests_per_second)
        self.semaphore = asyncio.Semaphore(max_concurrency)
        self.client = httpx.AsyncClient(
            base_url=self.base_url,
            headers={"Authorization": f"Bearer {access_token}", "Accept": "application/hal+json"},
            timeout=timeout,
            transport=transport,
        )

    async def close(self) -> None:
        await self.client.aclose()

    async def get(self, url: str, params: dict[str, Any] | None = None) -> dict[str, Any]:
        # Retry only transient limits/server failures. 401/403 are surfaced immediately.
        for attempt in range(6):
            await self.gate.wait()
            try:
                async with self.semaphore:
                    response = await self.client.get(url, params=params)
            except httpx.TransportError as exc:
                if attempt == 5:
                    raise AmoCRMError(
                        f"amoCRM transport error after retries: {type(exc).__name__}: {exc}"
                    ) from exc
                await asyncio.sleep(min(2**attempt, 30) + random.random() * 0.25)
                continue
            if response.status_code == 204:
                return {"_embedded": {}}
            if response.status_code == 429 or response.status_code >= 500:
                if attempt == 5:
                    raise AmoCRMError(f"amoCRM HTTP {response.status_code}: {response.text[:500]}")
                retry_after = response.headers.get("Retry-After")
                delay = float(retry_after) if retry_after and retry_after.isdigit() else min(2**attempt, 30)
                await asyncio.sleep(delay + random.random() * 0.25)
                continue
            if response.is_error:
                raise AmoCRMError(f"amoCRM HTTP {response.status_code}: {response.text[:1000]}")
            return response.json()
        raise AmoCRMError("Не удалось выполнить запрос amoCRM")

    async def pages(
        self,
        path: str,
        collection: str,
        *,
        page_size: int,
        params: dict[str, Any] | None = None,
        all_pages: bool = True,
    ) -> AsyncIterator[list[dict[str, Any]]]:
        page = 1
        while True:
            query = dict(params or {})
            query.update({"page": page, "limit": page_size})
            result = await self.get(path, query)
            rows = result.get("_embedded", {}).get(collection, []) or []
            if rows:
                yield rows
            links = result.get("_links", {})
            if not all_pages or not rows or "next" not in links:
                break
            page += 1

    async def small_result(
        self, path: str, collection: str, params: dict[str, Any] | None = None
    ) -> list[dict[str, Any]]:
        query = {"limit": 250, **(params or {})}
        result = await self.get(path, query)
        return result.get("_embedded", {}).get(collection, []) or []

