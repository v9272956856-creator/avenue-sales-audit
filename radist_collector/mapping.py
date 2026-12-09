from __future__ import annotations

from datetime import datetime
from typing import Any


def _id(value: Any) -> str | None:
    return None if value is None or value == "" else str(value)


def _first(*values: Any) -> Any:
    return next((v for v in values if v is not None and v != ""), None)


def map_message(message: dict[str, Any], chat: dict[str, Any], company: dict[str, Any] | None = None) -> dict[str, Any]:
    author = message.get("author") or {}
    chat_id = _first(chat.get("id"), message.get("chat_id"))
    channel_id = _first(chat.get("connection_id"), chat.get("source_id"))
    connection = chat.get("connection") if isinstance(chat.get("connection"), dict) else {}
    content = next((message.get(k) for k in ("text", "image", "file", "video", "audio", "voice", "waba_template", "waba_interactive") if message.get(k) is not None), None)
    attachment = content if isinstance(content, dict) else {}
    text = content.get("text") if isinstance(content, dict) else content
    filename = _first(attachment.get("name"), attachment.get("file_name"), attachment.get("filename"))
    url = _first(attachment.get("url"), attachment.get("link"))
    size = _first(attachment.get("size"), attachment.get("file_size"))
    reply = message.get("reply_to") or {}
    return {
        "message": _id(message.get("message_id") or message.get("id")),
        "source_message": _id(message.get("source_message_id")),
        "amocrm_message": _id(message.get("amo_message_id") or message.get("amocrm_message_id")),
        "chat": _id(chat_id),
        "source_chat": _id(chat.get("source_chat_id") or message.get("chat_id")),
        "channel": _id(channel_id), "channel_name": _first(connection.get("name"), chat.get("connection_name"), chat.get("channel_name")),
        "messenger": _first(connection.get("type"), chat.get("connection_type"), chat.get("messenger")),
        "sent_at": message.get("created_at"), "sent_time": message.get("created_at"),
        "direction": message.get("direction"), "text": text,
        "message_type": message.get("message_type"), "delivered_at": message.get("delivered_at"),
        "read_at": message.get("read_at"), "reply_to": _id(reply.get("message_id") or reply.get("id") or message.get("reply_to_message_id")),
        "has_image": message.get("image") is not None, "has_document": message.get("file") is not None,
        "has_video": message.get("video") is not None, "has_voice": message.get("voice", message.get("audio")) is not None,
        "filename": filename, "file_size": size, "caption": attachment.get("caption"), "attachment_url": url,
        "send_error": _first(message.get("error_text"), message.get("error_type")),
        "automated": author.get("type") in {"bot", "system"} or message.get("is_automated"),
        "broadcast": message.get("is_broadcast"), "contact": _id(_first(chat.get("contact_id"), (chat.get("contact") or {}).get("id"))),
        "author": _id(author.get("id")), "author_external": _id(author.get("external_id")),
        "author_name": author.get("name"), "author_user": _id(author.get("user_id")),
        "raw": message,
    }


def map_contact(contact: dict[str, Any], chats: list[dict[str, Any]] | None = None) -> dict[str, Any]:
    socials = contact.get("social_profiles") or []
    profile = next((x.get("url") for x in socials if isinstance(x, dict) and x.get("url")), None)
    telegram = next((x for x in socials if isinstance(x, dict) and str(x.get("type", "")).lower() == "telegram"), {})
    return {
        "contact": _id(contact.get("id")), "name": contact.get("name"), "phones": contact.get("phones") or [],
        "chat_phone": contact.get("phone"), "telegram_id": _id(contact.get("telegram_id") or telegram.get("user_id")),
        "telegram_username": contact.get("username") or telegram.get("username"), "max_id": _id(contact.get("max_user_id")),
        "profile": profile, "chats": chats or contact.get("chats") or [], "raw": contact,
    }


def map_author(author: dict[str, Any]) -> dict[str, Any]:
    return {"author": _id(author.get("id")), "external": _id(author.get("external_id")), "name": author.get("name"), "user_id": _id(author.get("user_id")), "raw": author}


def message_values(row: dict[str, Any]) -> dict[str, Any]:
    # Keyed by source field number in docs/реестр_полей.csv, section 17.
    return {
        "1": row["message"], "2": row["source_message"], "3": row["amocrm_message"],
        "4": row["chat"], "5": row["source_chat"], "6": row["channel"], "7": row["channel_name"],
        "8": row["messenger"], "9": row["sent_at"], "10": row["sent_time"],
        "11": row["direction"], "12": row["text"], "13": row["message_type"],
        "14": row["delivered_at"], "15": row["read_at"], "16": row["reply_to"],
        "17": row["has_image"], "18": row["has_document"], "19": row["has_video"], "20": row["has_voice"],
        "21": row["filename"], "22": row["file_size"], "23": row["caption"], "24": row["attachment_url"],
        "25": row["send_error"], "26": row["automated"], "27": row["broadcast"],
    }


def contact_values(row: dict[str, Any]) -> dict[str, Any]:
    # Keyed by source field number in docs/реестр_полей.csv, section 18.
    return {
        "28": row["contact"], "29": row["name"], "30": row["phones"], "31": row["chat_phone"],
        "32": row["telegram_id"], "33": row["telegram_username"], "34": row["max_id"],
        "35": row["profile"], "36": row["chats"],
    }


def author_values(row: dict[str, Any]) -> dict[str, Any]:
    # Keyed by source field number in docs/реестр_полей.csv, section 19.
    return {"47": row["author"], "48": row["external"], "49": row["name"], "50": row["user_id"]}
