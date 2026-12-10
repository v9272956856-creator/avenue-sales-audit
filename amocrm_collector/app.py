from __future__ import annotations

import argparse
import asyncio
import os
import sys
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Iterable

from dotenv import load_dotenv

from .api import AmoCRMClient
from .storage import ACTIVITY_START_EPOCH, PostgresStore

OVERLAP_SECONDS = 300
PHYSICAL_PIPELINE_ID = 379278
RELATED_BATCH_SIZE = 100
EVENTS_BATCH_SIZE = 10


def entity_id(row: dict[str, Any]) -> str | None:
    value = row.get("id", row.get("talk_id", row.get("key")))
    return str(value) if value is not None else None


def _embedded_ids(lead: dict[str, Any], *names: str) -> set[str]:
    embedded = lead.get("_embedded") or {}
    result: set[str] = set()
    for name in names:
        values = embedded.get(name, []) or []
        if isinstance(values, dict):
            values = [values]
        for item in values:
            value = item.get("id") if isinstance(item, dict) else item
            if value is not None:
                result.add(str(value))
    return result


def lead_relations(leads: Iterable[dict[str, Any]]) -> dict[str, set[str]]:
    """IDs of the target deals and entities directly associated with them."""
    result = {"leads": set(), "contacts": set(), "companies": set(), "customers": set()}
    for lead in leads:
        lead_id = entity_id(lead)
        if lead_id:
            result["leads"].add(lead_id)
        result["contacts"].update(_embedded_ids(lead, "contacts"))
        result["companies"].update(_embedded_ids(lead, "companies", "company"))
        result["customers"].update(_embedded_ids(lead, "customers"))
        for field, target in (
            ("contact_id", "contacts"),
            ("company_id", "companies"),
            ("customer_id", "customers"),
        ):
            value = lead.get(field)
            if value is not None:
                result[target].add(str(value))
    return result


def resources(page_size: int) -> list[tuple[str, str, str, int]]:
    """Unscoped reference data and the intentionally complete contact list."""
    return [
        ("contacts", "api/v4/contacts", "contacts", min(page_size, 250)),
        ("users", "api/v4/users", "users", min(page_size, 250)),
        ("lead_custom_fields", "api/v4/leads/custom_fields", "custom_fields", min(page_size, 250)),
        ("contact_custom_fields", "api/v4/contacts/custom_fields", "custom_fields", min(page_size, 250)),
    ]


async def collect_resource(
    api: AmoCRMClient,
    store: PostgresStore,
    name: str,
    path: str,
    collection: str,
    page_size: int,
    *,
    mode: str,
    start_page: int = 1,
) -> int:
    state = store.get_state(name) if mode == "incremental" and name != "talks" else None
    store.mark_started(name)
    params: dict[str, Any] = {}
    if mode == "incremental" and name != "talks":
        if state and state[1] and state[0] is not None:
            key = "created_at" if name == "events" else "updated_at"
            params[f"filter[{key}][from]"] = max(0, state[0] - OVERLAP_SECONDS)
    if name == "users":
        params["with"] = "role,group"
    count = 0
    async for rows in api.pages(
        path, collection, page_size=page_size, params=params, start_page=start_page
    ):
        count += store.upsert_page(name, rows)
    store.mark_complete(name)
    return count


async def collect_physical_leads(api: AmoCRMClient, store: PostgresStore) -> tuple[list[dict[str, Any]], int]:
    """Read all target-pipeline IDs for activity links; persist cards from the configured start date."""
    store.mark_started("leads")
    leads: list[dict[str, Any]] = []
    saved = 0
    params = {
        "filter[pipeline_id]": PHYSICAL_PIPELINE_ID,
        "with": "contacts",
    }
    async for rows in api.pages("api/v4/leads", "leads", page_size=250, params=params):
        saved += store.upsert_page("leads", rows)
        leads.extend(rows)
    store.mark_complete("leads")
    return leads, saved


async def collect_filtered(
    api: AmoCRMClient,
    store: PostgresStore,
    name: str,
    queries: list[tuple[str, str, dict[str, Any], int]],
) -> tuple[int, list[dict[str, Any]]]:
    """Collect a resource only for supplied related entity IDs, deduplicating pages."""
    store.mark_started(name)
    seen: dict[str, dict[str, Any]] = {}
    for path, collection, params, chunk_size in queries:
        ids = params.pop("_ids", [])
        for offset in range(0, len(ids), chunk_size):
            query_params = dict(params)
            id_filter = "filter[contact_id][]" if query_params.pop("_contact_ids", False) else "filter[entity_id][]"
            query_params[id_filter] = ids[offset : offset + chunk_size]
            page_size = 100 if collection == "events" else 250
            async for rows in api.pages(path, collection, page_size=page_size, params=query_params):
                for row in rows:
                    key = entity_id(row)
                    if key is not None:
                        stored_row = dict(row)
                        if collection == "events":
                            stored_row["_collector_entity_type"] = params.get("filter[entity]")
                        seen[key] = stored_row
    rows = list(seen.values())
    count = store.upsert_page(name, rows)
    store.mark_complete(name)
    return count, rows


def _activity_since(store: PostgresStore, stream: str) -> int:
    state = store.get_state(stream)
    if state and state[1] and state[0] is not None:
        return max(ACTIVITY_START_EPOCH, state[0] - OVERLAP_SECONDS)
    return ACTIVITY_START_EPOCH


def related_queries(
    resource: str,
    relations: dict[str, set[str]],
    task_ids: set[str] | None = None,
    activity_since: int = ACTIVITY_START_EPOCH,
) -> list[tuple[str, str, dict[str, Any], int]]:
    queries: list[tuple[str, str, dict[str, Any], int]] = []
    if resource == "tasks":
        for entity_type in ("leads", "contacts"):
            ids = sorted(relations[entity_type])
            if ids:
                queries.append((
                    "api/v4/tasks", "tasks",
                    {"filter[entity_type]": entity_type, "filter[updated_at][from]": activity_since, "_ids": ids},
                    RELATED_BATCH_SIZE,
                ))
    elif resource == "events":
        for entity_type, ids in (
            ("lead", relations["leads"]),
            ("contact", relations["contacts"]),
            ("task", task_ids or set()),
        ):
            ordered = sorted(ids)
            if ordered:
                queries.append((
                    "api/v4/events", "events",
                    {"filter[entity]": entity_type, "filter[created_at][from]": activity_since, "_ids": ordered},
                    EVENTS_BATCH_SIZE,
                ))
    elif resource.endswith("_notes"):
        entity_type = resource.removesuffix("_notes")
        ids = (task_ids or set()) if entity_type == "tasks" else relations[entity_type]
        ordered = sorted(ids)
        if ordered:
            queries.append((
                f"api/v4/{entity_type}/notes", "notes",
                {"filter[updated_at][from]": activity_since, "_ids": ordered},
                RELATED_BATCH_SIZE,
            ))
    elif resource == "talks":
        leads = sorted(relations["leads"])
        contacts = sorted(relations["contacts"])
        for ids, params in (
            (leads, {"filter[entity_type]": "lead"}),
            (contacts, {"_contact_ids": True}),
        ):
            if ids:
                queries.append(("api/v4/talks", "talks", {**params, "_ids": ids}, RELATED_BATCH_SIZE))
    return queries


async def collect_pipeline_statuses(api: AmoCRMClient, store: PostgresStore) -> int:
    count = 0
    store.mark_started("pipelines")
    store.mark_started("pipeline_statuses")
    async for rows in api.pages("api/v4/leads/pipelines", "pipelines", page_size=250):
        selected = [row for row in rows if str(row.get("id")) == str(PHYSICAL_PIPELINE_ID)]
        count += store.upsert_page("pipelines", selected)
        statuses = []
        for pipeline in selected:
            for status in (pipeline.get("_embedded", {}).get("statuses") or []):
                status = dict(status)
                status["pipeline_id"] = pipeline.get("id")
                statuses.append(status)
        count += store.upsert_page("pipeline_statuses", statuses)
    store.mark_complete("pipeline_statuses")
    store.mark_complete("pipelines")
    return count


async def collect_all(api: AmoCRMClient, store: PostgresStore, mode: str) -> dict[str, int]:
    # Pipeline-specific leads are fetched first to establish the exact ID scope.
    leads, lead_count = await collect_physical_leads(api, store)
    relations = lead_relations(leads)

    base_jobs = [
        (name, collect_resource(api, store, name, path, collection, page_size, mode=mode))
        for name, path, collection, page_size in resources(250)
    ]
    base_results = await asyncio.gather(*(job for _, job in base_jobs), return_exceptions=True)
    failures = [
        (name, result) for (name, _), result in zip(base_jobs, base_results)
        if isinstance(result, BaseException)
    ]
    if failures:
        raise RuntimeError("Сбор справочников завершился с ошибками: " + ", ".join(
            f"{name}: {error}" for name, error in failures
        ))
    results: dict[str, int] = {"leads": lead_count}
    results.update({name: int(result) for (name, _), result in zip(base_jobs, base_results)})

    task_count, tasks = await collect_filtered(api, store, "tasks", related_queries("tasks", relations))
    results["tasks"] = task_count
    task_ids = {value for task in tasks if (value := entity_id(task)) is not None}

    for resource in ("events", "leads_notes", "contacts_notes", "talks"):
        count, _ = await collect_filtered(
            api, store, resource, related_queries(resource, relations, task_ids)
        )
        results[resource] = count

    results["pipelines_and_statuses"] = await collect_pipeline_statuses(api, store)
    event_types = await api.small_result("api/v4/events/types", "events_types")
    results["event_types"] = store.upsert_page("event_types", event_types)
    store.mark_complete("event_types")
    task_types = await api.small_result("api/v4/account", "task_types", {"with": "task_types"})
    results["task_types"] = store.upsert_page("task_types", task_types)
    store.mark_complete("task_types")
    return results


async def collect_after_contact_interruption(
    api: AmoCRMClient, store: PostgresStore, contacts_start_page: int
) -> dict[str, int]:
    """Resume the failed full load after the persisted contact page."""
    store.mark_started("leads")
    leads: list[dict[str, Any]] = []
    params = {"filter[pipeline_id]": PHYSICAL_PIPELINE_ID, "with": "contacts"}
    async for rows in api.pages("api/v4/leads", "leads", page_size=250, params=params):
        leads.extend(rows)
    store.mark_complete("leads")
    relations = lead_relations(leads)

    # These reference streams completed before the contact page failed.
    for name in ("users", "lead_custom_fields", "contact_custom_fields"):
        store.mark_complete(name)

    contacts_count = await collect_resource(
        api, store, "contacts", "api/v4/contacts", "contacts", 250,
        mode="full", start_page=contacts_start_page,
    )
    task_count, tasks = await collect_filtered(
        api, store, "tasks", related_queries("tasks", relations)
    )
    task_ids = {value for task in tasks if (value := entity_id(task)) is not None}

    results: dict[str, int] = {"leads": 0, "contacts": contacts_count, "tasks": task_count}
    for resource in ("events", "leads_notes", "contacts_notes", "talks"):
        count, _ = await collect_filtered(
            api, store, resource, related_queries(resource, relations, task_ids)
        )
        results[resource] = count

    results["pipelines_and_statuses"] = await collect_pipeline_statuses(api, store)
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
    store = PostgresStore(db_url, env.get("DB_SCHEMA", "public"))
    api = AmoCRMClient(
        base_url,
        token,
        requests_per_second=float(env.get("AMOCRM_REQUESTS_PER_SECOND", "6")),
        max_concurrency=int(env.get("AMOCRM_MAX_CONCURRENCY", "6")),
        timeout=float(env.get("HTTP_TIMEOUT_SECONDS", "60")),
    )
    try:
        store.validate_schema()
        run_id = store.start_run(mode)
        effective_mode = mode
        if mode == "auto":
            probe = store.get_state("contacts")
            effective_mode = "incremental" if probe and probe[1] else "full"
        try:
            if mode == "resume_contacts":
                contacts_start_page = int(env.get("AMOCRM_CONTACTS_START_PAGE", "1"))
                if contacts_start_page < 1:
                    raise ValueError("AMOCRM_CONTACTS_START_PAGE must be at least 1")
                results = await collect_after_contact_interruption(
                    api, store, contacts_start_page
                )
            else:
                results = await collect_all(api, store, effective_mode)
        except Exception as exc:
            store.finish_run(run_id, "failed", 0, {"error": str(exc)}, error=str(exc))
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
    parser.add_argument("--mode", choices=("auto", "full", "incremental", "resume_contacts"), default="auto")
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
