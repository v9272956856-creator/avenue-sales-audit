from __future__ import annotations

import argparse
import os
from typing import Any

from .client import RadistClient
from .mapping import author_values, contact_values, map_author, map_contact, map_message, message_values
from .storage import PostgresStore


def _objects(value: Any) -> list[dict[str, Any]]:
    if isinstance(value, list):
        return [x for x in value if isinstance(x, dict)]
    return []


def _flatten_chats(inbox_rows: list[dict[str, Any]]) -> tuple[dict[str, dict[str, Any]], dict[str, dict[str, Any]]]:
    chats: dict[str, dict[str, Any]] = {}
    contacts: dict[str, dict[str, Any]] = {}
    for item in inbox_rows:
        contact = item.get("contact") if isinstance(item.get("contact"), dict) else item
        contact_id = contact.get("id") or item.get("contact_id")
        if contact_id is not None:
            entry = contacts.setdefault(str(contact_id), dict(contact))
            entry["chats"] = entry.get("chats") or []
        nested = item.get("chats") or contact.get("chats") or []
        for raw_chat in _objects(nested):
            chat = dict(raw_chat)
            chat.setdefault("contact_id", contact_id)
            if chat.get("id") is not None:
                chats[str(chat["id"])] = chat
                if contact_id is not None:
                    contacts[str(contact_id)]["chats"].append(chat)
    return chats, contacts


def collect(client: RadistClient, store: PostgresStore, mode: str = "incremental") -> dict[str, Any]:
    if mode not in {"full", "incremental"}:
        raise ValueError("mode must be full or incremental")
    run_id = store.start_run()
    seen = saved = contacts_saved = authors_saved = 0
    details: dict[str, Any] = {"mode": mode}
    try:
        chat_rows = list(client.chats())
        chats, contacts = _flatten_chats(chat_rows)
        for raw_contact in contacts.values():
            mapped = map_contact(raw_contact)
            if mapped["contact"]:
                store.save(18, "radist_contact", mapped["contact"], raw_contact, contact_values(mapped), run_id)
                contacts_saved += 1
        for raw_contact in client.contacts():
            mapped = map_contact(raw_contact, raw_contact.get("chats") if isinstance(raw_contact.get("chats"), list) else None)
            if mapped["contact"]:
                store.save(18, "radist_contact", mapped["contact"], raw_contact, contact_values(mapped), run_id)
                contacts_saved += 1
        for chat in chats.values():
            chat_id = str(chat["id"])
            for message in client.messages(chat_id):
                message_id = str(message.get("message_id") or message.get("id") or "")
                if not message_id:
                    continue
                seen += 1
                if mode == "incremental" and store.has_message(message_id):
                    break
                mapped = map_message(message, chat)
                store.save(17, "radist_message", mapped["message"], message, message_values(mapped), run_id)
                saved += 1
                author = message.get("author")
                if isinstance(author, dict) and author.get("id") is not None:
                    mapped_author = map_author(author)
                    store.save(19, "radist_author", mapped_author["author"], author, author_values(mapped_author), run_id)
                    authors_saved += 1
        details.update({
            "chat_count": len(chats), "contact_count": contacts_saved,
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
    parser.add_argument("--mode", choices=("full", "incremental"), default="incremental")
    args = parser.parse_args()
    api_key = os.getenv("RADIST_API_KEY", "").strip()
    company_id = os.getenv("RADIST_COMPANY_ID", "").strip()
    database_url = os.getenv("DATABASE_URL", "").strip()
    if not api_key or not company_id or not database_url:
        raise SystemExit("Set RADIST_API_KEY, RADIST_COMPANY_ID, and DATABASE_URL")
    client = RadistClient(api_key, company_id, os.getenv("RADIST_API_BASE_URL", "https://api.radist.online/v2/"))
    store = PostgresStore(database_url)
    try:
        print(collect(client, store, args.mode))
    finally:
        client.close()
        store.close()


if __name__ == "__main__":
    main()
