from __future__ import annotations

import argparse
import os
from datetime import date, datetime, timedelta
from typing import Any

from .client import RadistClient
from .mapping import author_values, contact_values, map_author, map_contact, map_message, message_values
from .storage import PostgresStore

def _resume_boundary(oldest_timestamp: str | None) -> str | None:
    if not oldest_timestamp:
        return None
    parsed = datetime.fromisoformat(oldest_timestamp.replace("Z", "+00:00"))
    return (parsed + timedelta(seconds=1)).isoformat().replace("+00:00", "Z")


ALLOWED_CHANNELS = frozenset({
    "max avenue fiziki", "авеню физики",
    "max rassylki", "макс рассылки",
    "tg avenue", "tg авеню",
})


def _objects(value: Any) -> list[dict[str, Any]]:
    if isinstance(value, list):
        return [x for x in value if isinstance(x, dict)]
    return []


def _inbox_shape(item: dict[str, Any]) -> dict[str, Any]:
    contact = item.get("contact") if isinstance(item.get("contact"), dict) else item
    nested = item.get("chats") or contact.get("chats") or []
    first_chat = nested[0] if isinstance(nested, list) and nested and isinstance(nested[0], dict) else {}
    return {
        "row_keys": sorted(str(key) for key in item)[:40],
        "contact_keys": sorted(str(key) for key in contact)[:40],
        "chat_container_type": type(nested).__name__,
        "chat_count": len(nested) if isinstance(nested, list) else None,
        "first_chat_keys": sorted(str(key) for key in first_chat)[:40],
        "first_chat_connection_id": first_chat.get("connection_id"),
        "first_chat_source_id": first_chat.get("source_id"),
        "first_chat_connection": first_chat.get("connection") if isinstance(first_chat.get("connection"), (str, int)) else None,
    }


def _flatten_chats(inbox_rows: list[dict[str, Any]]) -> tuple[dict[str, dict[str, Any]], dict[str, dict[str, Any]]]:
    chats: dict[str, dict[str, Any]] = {}
    contacts: dict[str, dict[str, Any]] = {}
    for item in inbox_rows:
        contact = item.get("contact") if isinstance(item.get("contact"), dict) else item
        contact_id = contact.get("id") or item.get("contact_id")
        if contact_id is not None:
            entry = contacts.setdefault(str(contact_id), dict(contact))
            entry.setdefault("id", contact_id)
            entry.setdefault("name", item.get("contact_name"))
            entry["chats"] = entry.get("chats") or []
        nested = item.get("chats") or contact.get("chats") or []
        for raw_chat in _objects(nested):
            chat = dict(raw_chat)
            chat_id = chat.get("id") or chat.get("chat_id")
            if chat_id is None:
                continue
            chat["id"] = chat_id
            chat.setdefault("contact_id", contact_id)
            chats[str(chat_id)] = chat
            if contact_id is not None:
                contacts[str(contact_id)]["chats"].append(chat)
    return chats, contacts


def collect(
    client: RadistClient,
    store: PostgresStore,
    mode: str = "incremental",
    start_date: str = "2026-01-01",
) -> dict[str, Any]:
    if mode not in {"full", "incremental", "resume"}:
        raise ValueError("mode must be full or incremental")
    try:
        lower_bound = date.fromisoformat(start_date)
    except ValueError as exc:
        raise ValueError("start_date must use YYYY-MM-DD") from exc
    run_id = store.start_run()
    seen = saved = contacts_saved = authors_saved = missing_date = 0
    details: dict[str, Any] = {"mode": mode, "start_date": lower_bound.isoformat()}
    try:
        sources = list(client.chat_sources())
        allowed_sources = {
            str(source["connection_id"]): source
            for source in sources
            if source.get("connection_id") is not None
            and " ".join(str(source.get("name") or "").split()).casefold() in ALLOWED_CHANNELS
        }
        if not allowed_sources:
            available = sorted({str(source.get("name")) for source in sources if source.get("name")})
            raise RuntimeError(
                "None of the configured Radist sources match the allowed channel names; "
                f"available sources: {available}"
            )
        details.update({
            "channel_source_count": len(sources),
            "channel_filter": sorted(str(source.get("name")) for source in allowed_sources.values()),
            "channel_filter_allowed": ["MAX Avenue Fiziki", "Авеню Физики", "MAX Rassylki", "Макс Рассылки", "TG Avenue", "TG Авеню"],
        })
        chat_rows = list(client.chats(connection_ids=list(allowed_sources)))
        all_chats, contacts = _flatten_chats(chat_rows)
        details.update({
            "inbox_row_count": len(chat_rows),
            "flattened_chat_count": len(all_chats),
            "flattened_contact_count": len(contacts),
            "inbox_shape_samples": [_inbox_shape(item) for item in chat_rows[:3]],
            "flattened_chat_shape_samples": [
                {
                    "keys": sorted(str(key) for key in chat)[:40],
                    "connection_id": chat.get("connection_id"),
                    "source_id": chat.get("source_id"),
                    "connection_id_nested": (
                        chat.get("connection", {}).get("id")
                        if isinstance(chat.get("connection"), dict) else None
                    ),
                }
                for chat in list(all_chats.values())[:3]
            ],
            "allowed_connection_ids": sorted(allowed_sources),
        })
        chats = {}
        for chat_id, raw_chat in all_chats.items():
            raw_connection = raw_chat.get("connection") if isinstance(raw_chat.get("connection"), dict) else {}
            connection_id = raw_chat.get("connection_id") or raw_chat.get("source_id") or raw_connection.get("id")
            source = allowed_sources.get(str(connection_id))
            if source is None:
                continue
            chat = dict(raw_chat)
            chat["connection_id"] = connection_id
            chat["connection"] = {**(chat.get("connection") if isinstance(chat.get("connection"), dict) else {}),
                                  "name": source.get("name"), "type": source.get("type")}
            chats[chat_id] = chat
        if not chats:
            raise RuntimeError(
                "Radist returned no chats for the allowed sources: "
                f"{sorted(str(source.get('name')) for source in allowed_sources.values())}"
            )
        if mode != "resume":
            allowed_contact_ids = {
                str(chat.get("contact_id")) for chat in chats.values() if chat.get("contact_id") is not None
            }
            for raw_contact in contacts.values():
                if str(raw_contact.get("id")) not in allowed_contact_ids:
                    continue
                raw_contact = dict(raw_contact)
                raw_contact["chats"] = [
                    chat for chat in raw_contact.get("chats", [])
                    if str(chat.get("id")) in chats
                ]
                mapped = map_contact(raw_contact)
                if mapped["contact"]:
                    store.save(18, "radist_contact", mapped["contact"], raw_contact, contact_values(mapped), run_id)
                    contacts_saved += 1
            for raw_contact in client.contacts():
                if str(raw_contact.get("id")) not in allowed_contact_ids:
                    continue
                scoped_chats = [
                    chat for chat in raw_contact.get("chats", [])
                    if isinstance(chat, dict) and str(chat.get("id")) in chats
                ] if isinstance(raw_contact.get("chats"), list) else []
                raw_contact = dict(raw_contact)
                raw_contact["chats"] = scoped_chats
                mapped = map_contact(raw_contact, scoped_chats)
                if mapped["contact"]:
                    store.save(18, "radist_contact", mapped["contact"], raw_contact, contact_values(mapped), run_id)
                    contacts_saved += 1
        for chat in chats.values():
            chat_id = str(chat["id"])
            until = None
            if mode == "resume":
                until = _resume_boundary(store.oldest_message_until(chat_id, lower_bound))
            for message in client.messages(chat_id, start_date=lower_bound, until=until):
                message_id = str(message.get("message_id") or message.get("id") or "")
                if not message_id:
                    continue
                seen += 1
                created_at = message.get("created_at")
                timezone_resolution = "unknown"
                try:
                    parsed_created_at = datetime.fromisoformat(str(created_at).replace("Z", "+00:00")) if created_at else None
                    message_day = parsed_created_at.date() if parsed_created_at else None
                    if parsed_created_at and parsed_created_at.utcoffset() is not None:
                        timezone_resolution = "explicit_offset"
                except ValueError:
                    message_day = None
                if message_day is None:
                    missing_date += 1
                elif message_day < lower_bound:
                    continue
                if mode == "incremental" and store.has_message(message_id):
                    break
                mapped = map_message(message, chat)
                store.save(17, "radist_message", mapped["message"], message, message_values(mapped), run_id, timezone_resolution=timezone_resolution)
                saved += 1
                author = message.get("author")
                if isinstance(author, dict) and author.get("id") is not None:
                    mapped_author = map_author(author)
                    store.save(19, "radist_author", mapped_author["author"], author, author_values(mapped_author), run_id)
                    authors_saved += 1
        details.update({
            "chat_count": len(chats), "contact_count": contacts_saved,
            "contacts_skipped_on_resume": mode == "resume",
            "messages_without_timestamp": missing_date,
            "message_count_seen": seen, "message_count_saved": saved, "author_count": authors_saved,
            "pagination": "Radist until pagination per chat; cursor pagination for contacts/inbox",
            "coverage_note": "Radist recommends webhooks for real-time delivery; incremental REST uses overlap polling.",
        })
        store.finish_run(run_id, "succeeded", seen, saved, details)
        return {"run_id": run_id, **details}
    except Exception as exc:
        store.finish_run(run_id, "failed", seen, saved, details, str(exc)[:2000])
        raise


def main() -> None:
    parser = argparse.ArgumentParser(description="Collect Radist.Online API v2 data")
    parser.add_argument("--mode", choices=("full", "incremental", "resume"), default="incremental")
    parser.add_argument("--start-date", default="2026-01-01", help="Include messages on or after YYYY-MM-DD")
    args = parser.parse_args()
    api_key = os.getenv("RADIST_API_KEY", "").strip()
    company_id = os.getenv("RADIST_COMPANY_ID", "").strip()
    database_url = (os.getenv("DATABASE_URL") or os.getenv("DATABASE_SESSION_POOLER") or "").strip()
    if not api_key or not company_id or not database_url:
        raise SystemExit("Set RADIST_API_KEY, RADIST_COMPANY_ID, and DATABASE_URL or DATABASE_SESSION_POOLER")
    base_url = os.getenv("RADIST_API_BASE_URL", "").strip() or "https://api.radist.online/v2/"
    client = RadistClient(api_key, company_id, base_url)
    store = PostgresStore(database_url)
    try:
        print(collect(client, store, args.mode, args.start_date))
    finally:
        client.close()
        store.close()


if __name__ == "__main__":
    main()
