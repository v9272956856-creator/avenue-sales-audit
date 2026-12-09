from __future__ import annotations

import argparse
import asyncio
import os
import sys
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from dotenv import load_dotenv

from .api import AmoCRMClient
from .storage import PostgresStore

OVERLAP_SECONDS = 300
PHYSICAL_PIPELINE_ID = 379278


def entity_id(row: dict[str, Any]) -> str | None:
    value = row.get("id", row.get("talk_id", row.get("key")))
    return str(value) if value is not None else None


def resources(page_size: int) -> list[tuple[str, str, str, int]]:
    """(storage type, API path, HAL collection, max allowed limit)."""
    base = [
        ("contacts", "api/v4/contacts", "contacts", min(page_size, 250)),
        ("leads", "api/v4/leads", "leads", min(page_size, 250)),
        ("tasks", "api/v4/tasks", "tasks", min(page_size, 250)),
        ("events", "api/v4/events", "events", min(page_size, 100)),
        ("talks", "api/v4/talks", "talks", min(page_size, 250)),
        ("users", "api/v4/users", "users", min(page_size, 250)),
        ("roles", "api/v4/roles", "roles", min(page_size, 250)),
        ("pipelines", "api/v4/leads/pipelines", "pipelines", min(page_size, 250)),
        ("lead_custom_fields", "api/v4/leads/custom_fields", "custom_fields", min(page_size, 250)),
        ("contact_custom_fields", "api/v4/contacts/custom_fields", "custom_fields", min(page_size, 250)),
    ]
    for entity in ("leads", "contacts", "tasks", "companies", "customers"):
        base.append((f"{entity}_notes", f"api/v4/{entity}/notes", "notes", min(page_size, 250)))
    return base


async def collect_resource(
    api: AmoCRMClient,
    store: PostgresStore,
    name: str,
    path: str,
    collection: str,
    page_size: int,
    *,
    mode: str,
) -> int:
    state = store.get_state(name) if mode == "incremental" and name != "talks" else None
    store.mark_started(name)
    params: dict[str, Any] = {}
    if name == "leads":
        params["filter[pipeline_id]"] = PHYSICAL_PIPELINE_ID
    # Events are immutable, so their cursor is based on created_at; other lists
    # use updated_at where supported. Talks have no documented updated_at filter.
    if mode == "incremental" and name != "talks":
        # A failed partial pass must not advance the incremental cursor.
        if state and state[1] and state[0] is not None:
            key = "created_at" if name == "events" else "updated_at"
            params[f"filter[{key}][from]"] = max(0, state[0] - OVERLAP_SECONDS)
    if name == "users":
        params["with"] = "role,group"
    elif name == "contacts":
        params["with"] = "leads,customers,catalog_elements"
    count = 0
    async for rows in api.pages(path, collection, page_size=page_size, params=params):
        count += store.upsert_page(name, rows)
    store.mark_complete(name)
    return count


async def collect_pipeline_statuses(api: AmoCRMClient, store: PostgresStore) -> int:
    # The pipeline list nests statuses; persist each status as an independent row
    # as well as keeping the unmodified pipeline snapshot.
    count = 0
    store.mark_started("pipelines")
    store.mark_started("pipeline_statuses")
    async for rows in api.pages("api/v4/leads/pipelines", "pipelines", page_size=250):
        count += store.upsert_page("pipelines", rows)
        statuses = []
        for pipeline in rows:
            for status in (pipeline.get("_embedded", {}).get("statuses") or []):
                status = dict(status)
                status["pipeline_id"] = pipeline.get("id")
                statuses.append(status)
        count += store.upsert_page("pipeline_statuses", statuses)
    store.mark_complete("pipeline_statuses")
    store.mark_complete("pipelines")
    return count


async def collect_all(api: AmoCRMClient, store: PostgresStore, mode: str) -> dict[str, int]:
    tasks = []
    for name, path, collection, page_size in resources(250):
        if name == "pipelines":
            continue
        tasks.append((name, collect_resource(api, store, name, path, collection, page_size, mode=mode)))
    results: dict[str, int] = {}
    # APIs are concurrent, but all calls share the same per-integration rate gate.
    jobs = await asyncio.gather(*(task for _, task in tasks), return_exceptions=True)
    failures = []
    for (name, _), result in zip(tasks, jobs):
        if isinstance(result, BaseException):
            failures.append((name, result))
        else:
            results[name] = result
    if failures:
        names = ", ".join(f"{name}: {error}" for name, error in failures)
        raise RuntimeError(f"Сбор завершился с ошибками: {names}")
    results["pipelines_and_statuses"] = await collect_pipeline_statuses(api, store)
    # Event type list is a fixed, non-paginated collection whose IDs are keys.
    event_types = await api.small_result("api/v4/events/types", "events_types")
    results["event_types"] = store.upsert_page("event_types", event_types)
    store.mark_complete("event_types")
    task_types = await api.small_result("api/v4/account", "task_types", {"with": "task_types"})
    results["task_types"] = store.upsert_page("task_types", task_types)
    store.mark_complete("task_types")
    return results


async def run(mode: str, env: dict[str, str] | None = None) -> dict[str, int]:
    env = env or os.environ
    base_url = env.get("AMOCRM_BASE_URL", "").strip()
    token = env.get("AMOCRM_ACCESS_TOKEN", "").strip()
    db_url = env.get("DATABASE_URL", "").strip()
    if not base_url or not token or not db_url:
        raise ValueError("Заполните AMOCRM_BASE_URL, AMOCRM_ACCESS_TOKEN и DATABASE_URL в .env")
    store = PostgresStore(db_url, env.get("DB_SCHEMA", "amocrm_raw"))
    api = AmoCRMClient(
        base_url,
        token,
        requests_per_second=float(env.get("AMOCRM_REQUESTS_PER_SECOND", "6")),
        max_concurrency=int(env.get("AMOCRM_MAX_CONCURRENCY", "6")),
        timeout=float(env.get("HTTP_TIMEOUT_SECONDS", "60")),
    )
    try:
        store.install_schema()
        run_id = store.start_run(mode)
        effective_mode = mode
        if mode == "auto":
            probe = store.get_state("contacts")
            effective_mode = "incremental" if probe and probe[1] else "full"
        try:
            results = await collect_all(api, store, effective_mode)
        except Exception as exc:
            store.finish_run(run_id, "failed", sum(results.values()) if "results" in locals() else 0, {"error": str(exc)})
            raise
        total = sum(results.values())
        store.finish_run(run_id, "succeeded", total, {"resources": results, "effective_mode": effective_mode})
        return results
    finally:
        await api.close()
        store.close()


def main() -> None:
    load_dotenv(Path(__file__).parent / ".env")
    parser = argparse.ArgumentParser(description="Сбор исходных данных amoCRM API v4 в PostgreSQL")
    parser.add_argument("--mode", choices=("auto", "full", "incremental"), default="auto")
    args = parser.parse_args()
    try:
        result = asyncio.run(run(args.mode))
    except Exception as exc:
        print(f"ОШИБКА: {exc}", file=sys.stderr)
        raise SystemExit(1)
    print("Загрузка завершена. Записано строк по сущностям:")
    for key, value in sorted(result.items()):
        print(f"  {key}: {value}")
    print(f"Всего строк: {sum(result.values())}")
