from __future__ import annotations

import json
from datetime import UTC, datetime
from decimal import Decimal, InvalidOperation
from typing import Any


def _timestamp(value: Any) -> datetime | None:
    if value is None or value == "":
        return None
    try:
        return datetime.fromtimestamp(float(value), tz=UTC)
    except (TypeError, ValueError, OverflowError, OSError):
        return None


def _text(value: Any) -> str | None:
    if value is None or value == "":
        return None
    return str(value)


def _integer(value: Any) -> int | None:
    if value is None or value == "":
        return None
    try:
        parsed = Decimal(str(value))
        return int(parsed) if parsed == parsed.to_integral_value() else None
    except (InvalidOperation, TypeError, ValueError):
        return None


def _decimal(value: Any) -> Decimal | None:
    if value is None or value == "":
        return None
    try:
        return Decimal(str(value))
    except (InvalidOperation, TypeError, ValueError):
        return None


def _boolean(value: Any) -> bool | None:
    if isinstance(value, bool):
        return value
    if value in (0, 1):
        return bool(value)
    if isinstance(value, str):
        normalized = value.strip().lower()
        if normalized in {"true", "1", "yes"}:
            return True
        if normalized in {"false", "0", "no"}:
            return False
    return None


def _json_text(values: list[str | None]) -> str | None:
    """Serialize one value per source event, preserving order and missing slots."""
    return json.dumps(values, ensure_ascii=False, separators=(",", ":")) if values else None


def map_call(call: dict[str, Any]) -> dict[str, Any]:
    """Map a raw history object to the 24-field section-33 storage contract."""
    events = call.get("events")
    if not isinstance(events, list):
        events = []
    event_objects = [event if isinstance(event, dict) else {} for event in events]

    # These JSON arrays stay positionally aligned with the original events list.
    event_types = [_text(event.get("type")) for event in event_objects]
    event_ids = [_text(event.get("uuid")) for event in event_objects]
    internal_numbers = [_text(event.get("number")) for event in event_objects]
    arrivals = [
        _timestamp(event.get("timestamp"))
        for event in event_objects
        if event.get("number") not in (None, "") and event.get("timestamp") not in (None, "")
    ]
    answers = [_timestamp(event.get("answered_stamp")) for event in event_objects]
    event_ends = [_timestamp(event.get("end_stamp")) for event in event_objects]
    arrivals = [value for value in arrivals if value is not None]
    answers = [value for value in answers if value is not None]
    event_ends = [value for value in event_ends if value is not None]

    # Keep phone-line values exactly as received. No normalization rule has been
    # approved for OnlinePBX gateway identifiers in the source specification.
    return {
        "f_001_unikalnyy_identifikator_zvonka": _text(call.get("uuid")),
        "f_002_data_i_vremya_nachala_zvonka_at": _timestamp(call.get("start_stamp")),
        "f_002_data_i_vremya_nachala_zvonka_date": None,
        "f_003_data_i_vremya_okonchaniya_zvonka_at": _timestamp(call.get("end_stamp")),
        "f_003_data_i_vremya_okonchaniya_zvonka_date": None,
        "f_004_napravlenie_zvonka": _text(call.get("accountcode")),
        "f_004_napravlenie_zvonka_id": None,
        "f_005_nomer_zvonyashchego": _text(call.get("caller_id_number")),
        "f_005_nomer_zvonyashchego_id": None,
        "f_006_imya_ili_vnutrenniy_nomer_zvonyash": _text(call.get("caller_id_name")),
        "f_006_imya_ili_vnutrenniy_nomer_zvonyash_id": None,
        "f_007_nomer_poluchatelya": _text(call.get("destination_number")),
        "f_007_nomer_poluchatelya_id": None,
        "f_008_telefonnaya_liniya_original": _text(call.get("gateway")),
        "f_008_telefonnaya_liniya_normalized": None,
        "f_009_obshchaya_prodolzhitelnost_vyzova": _integer(call.get("duration")),
        "f_010_prodolzhitelnost_razgovora": _integer(call.get("user_talk_time")),
        "f_011_prichina_zaversheniya_zvonka": _text(call.get("hangup_cause")),
        "f_011_prichina_zaversheniya_zvonka_id": None,
        "f_012_priznak_contacted": _boolean(call.get("contacted")),
        "f_013_otsenka_kachestva_telefonnoy_svyaz": _decimal(call.get("quality_score")),
        "f_014_domen_otpravitelya": _text(call.get("from_host")),
        "f_014_domen_otpravitelya_id": None,
        "f_015_domen_poluchatelya": _text(call.get("to_host")),
        "f_015_domen_poluchatelya_id": None,
        "f_016_sposob_initsiirovaniya_zvonka_esli": _text(call.get("origin")),
        "f_016_sposob_initsiirovaniya_zvonka_esli_id": None,
        "f_017_vse_vnutrennie_sobytiya_zvonka": events or None,
        "f_018_tip_kazhdogo_vnutrennego_sobytiya": _json_text(event_types),
        "f_018_tip_kazhdogo_vnutrennego_sobytiya_id": None,
        "f_019_id_vnutrennego_sobytiya": _json_text(event_ids),
        "f_020_vnutrenniy_nomer_sotrudnika": _json_text(internal_numbers),
        "f_020_vnutrenniy_nomer_sotrudnika_id": None,
        "f_021_vremya_postupleniya_vyzova_sotrudn_at": min(arrivals) if arrivals else None,
        "f_021_vremya_postupleniya_vyzova_sotrudn_date": None,
        "f_022_vremya_otveta_sotrudnika_at": min(answers) if answers else None,
        "f_022_vremya_otveta_sotrudnika_date": None,
        "f_023_vremya_zaversheniya_vnutrennego_so_at": max(event_ends) if event_ends else None,
        "f_023_vremya_zaversheniya_vnutrennego_so_date": None,
        "f_024_polnyy_originalnyy_otvet_api": call,
    }

def map_events(call: dict[str, Any]) -> list[dict[str, Any]]:
    """Map every nested event to a row while preserving its call and source order."""
    events = call.get("events")
    if not isinstance(events, list):
        return []

    mapped_events: list[dict[str, Any]] = []
    for ordinal, raw_event in enumerate(events, start=1):
        event = raw_event if isinstance(raw_event, dict) else {}
        mapped_events.append(
            {
                "event_ordinal": ordinal,
                "event_uuid": _text(event.get("uuid")),
                "event_type": _text(event.get("type")),
                "employee_number": _text(event.get("number")),
                "event_timestamp": _timestamp(event.get("timestamp")),
                "answered_at": _timestamp(event.get("answered_stamp")),
                "ended_at": _timestamp(event.get("end_stamp")),
                "raw_event": raw_event,
            }
        )
    return mapped_events
