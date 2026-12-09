"""Parse source dates without guessing a missing timezone or losing date-only values."""
from __future__ import annotations

import re
from dataclasses import dataclass
from datetime import date, datetime, timezone
from zoneinfo import ZoneInfo, ZoneInfoNotFoundError

_DATE_ONLY = re.compile(r"^\d{4}-\d{2}-\d{2}$")


class SourceDateError(ValueError):
    """The source value cannot be represented without inventing information."""


@dataclass(frozen=True)
class ParsedSourceDate:
    calendar_date: date | None
    timestamp_utc: datetime | None
    source_timezone: str | None
    timezone_resolution: str | None


def parse_source_date(
    value: str | date | datetime | int | float | None,
    *,
    source_timezone: str | None = None,
    epoch_unit: str | None = None,
) -> ParsedSourceDate:
    """Return either a calendar date or an absolute UTC instant, never both.

    Naive date-times require a known IANA source timezone. Epoch values require
    an explicit unit ('s' or 'ms'). Ambiguous/nonexistent local clock times are
    rejected so the caller can retain the original value in ingestion quarantine.
    """
    if value is None:
        return ParsedSourceDate(None, None, None, None)
    if isinstance(value, datetime):
        parsed = value
    elif isinstance(value, date):
        return ParsedSourceDate(value, None, None, None)
    elif isinstance(value, bool):
        raise SourceDateError("Boolean is not a date value")
    elif isinstance(value, (int, float)):
        if epoch_unit not in {"s", "ms"}:
            raise SourceDateError("Unix timestamp needs an explicit unit: s or ms")
        divisor = 1000 if epoch_unit == "ms" else 1
        try:
            parsed = datetime.fromtimestamp(value / divisor, tz=timezone.utc)
        except (OverflowError, OSError, ValueError) as exc:
            raise SourceDateError("Unix timestamp is out of range") from exc
        return ParsedSourceDate(None, parsed, "UTC", "unix_epoch")
    elif isinstance(value, str):
        text = value.strip()
        if _DATE_ONLY.fullmatch(text):
            try:
                return ParsedSourceDate(date.fromisoformat(text), None, None, None)
            except ValueError as exc:
                raise SourceDateError(f"Invalid calendar date: {text}") from exc
        try:
            parsed = datetime.fromisoformat(text.replace("Z", "+00:00"))
        except ValueError as exc:
            raise SourceDateError(f"Unsupported or invalid date-time: {text}") from exc
    else:
        raise SourceDateError(f"Unsupported date value type: {type(value).__name__}")

    if parsed.tzinfo is not None:
        zone_label = source_timezone or str(parsed.tzinfo)
        return ParsedSourceDate(None, parsed.astimezone(timezone.utc), zone_label, "explicit_offset")

    if not source_timezone:
        raise SourceDateError("Date-time has no offset and no configured source timezone")
    try:
        zone = ZoneInfo(source_timezone)
    except ZoneInfoNotFoundError as exc:
        raise SourceDateError(f"Unknown source timezone: {source_timezone}") from exc

    candidates = [parsed.replace(tzinfo=zone, fold=fold) for fold in (0, 1)]
    valid = [candidate for candidate in candidates if candidate.astimezone(timezone.utc).astimezone(zone).replace(tzinfo=None) == parsed]
    if not valid:
        raise SourceDateError(f"Nonexistent local time in {source_timezone}: {parsed.isoformat()}")
    if len(valid) == 2 and valid[0].utcoffset() != valid[1].utcoffset():
        raise SourceDateError(f"Ambiguous local time in {source_timezone}: {parsed.isoformat()}")
    resolved = valid[0]
    return ParsedSourceDate(None, resolved.astimezone(timezone.utc), source_timezone, "configured_source_zone")
