from __future__ import annotations

import argparse
import asyncio
import os
import sys
from datetime import UTC, date, datetime, time, timedelta
from pathlib import Path
from zoneinfo import ZoneInfo

from dotenv import load_dotenv

from .api import OnlinePBXClient, chunk_windows
from .storage import PostgresStore

SAMARA = ZoneInfo("Europe/Samara")
API_VISIBILITY_LAG_SECONDS = 90
INCREMENTAL_OVERLAP_SECONDS = 120


def parse_datetime(value: str, *, is_end: bool) -> int:
    """Parse ISO datetime; date-only values are interpreted in Samara time."""
    value = value.strip()
    try:
        if len(value) == 10:
            day = date.fromisoformat(value)
            local = datetime.combine(day + (timedelta(days=1) if is_end else timedelta()), time.min, tzinfo=SAMARA)
            if is_end:
                local -= timedelta(seconds=1)
            return int(local.astimezone(UTC).timestamp())
        parsed = datetime.fromisoformat(value.replace("Z", "+00:00"))
    except ValueError as exc:
        raise ValueError(f"Неверная дата/время: {value!r}; используйте YYYY-MM-DD или ISO 8601") from exc
    if parsed.tzinfo is None:
        parsed = parsed.replace(tzinfo=SAMARA)
    return int(parsed.astimezone(UTC).timestamp())


async def collect(
    *,
    client: OnlinePBXClient,
    store: PostgresStore,
    start_epoch: int,
    end_epoch: int,
    concurrency: int = 2,
) -> dict[str, int]:
    windows = chunk_windows(start_epoch, end_epoch)
    if concurrency < 1 or concurrency > 4:
        raise ValueError("Параллельность должна быть от 1 до 4")
    run_id = store.start_run(start_epoch, end_epoch)
    total_seen = total_saved = 0
    try:
        await client.authenticate()
        for offset in range(0, len(windows), concurrency):
            batch = windows[offset : offset + concurrency]
            results = await asyncio.gather(*(client.history(first, last) for first, last in batch))
            for (first, last), calls in zip(batch, results):
                seen, saved = store.save_window(run_id, last, calls)
                total_seen += seen
                total_saved += saved
                print(f"Окно {first}–{last}: получено {seen}, записано {saved}")
        details = {
            "stream": "calls",
            "window_days": 7,
            "concurrency": concurrency,
            "windows": len(windows),
            "api_visibility_lag_seconds": API_VISIBILITY_LAG_SECONDS,
            "incremental_overlap_seconds": INCREMENTAL_OVERLAP_SECONDS,
        }
        store.finish_run(run_id, "succeeded", total_seen, total_saved, details)
        return {"windows": len(windows), "records_seen": total_seen, "records_saved": total_saved}
    except Exception as exc:
        store.finish_run(
            run_id,
            "failed",
            total_seen,
            total_saved,
            {"stream": "calls", "windows": len(windows)},
            error=f"{type(exc).__name__}: {exc}",
        )
        raise


async def run(mode: str, start: str | None, end: str | None, env: dict[str, str] | None = None) -> dict[str, int]:
    env = env or os.environ
    domain = env.get("ONLINEPBX_DOMAIN", "").strip()
    # ONLINEPBX_KEY is the repository secret name used for the new collector.
    # Keep the older variable as a fallback for existing local deployments.
    auth_key = (env.get("ONLINEPBX_KEY") or env.get("ONLINEPBX_AUTH_KEY") or "").strip()
    database_url = env.get("DATABASE_URL", "").strip()
    if not domain or not auth_key or not database_url:
        raise ValueError("Заполните ONLINEPBX_DOMAIN, ONLINEPBX_KEY и DATABASE_URL")

    store = PostgresStore(database_url)
    client = OnlinePBXClient(
        domain,
        auth_key,
        timeout=float(env.get("ONLINEPBX_HTTP_TIMEOUT_SECONDS", "120")),
        retries=int(env.get("ONLINEPBX_HTTP_RETRIES", "4")),
    )
    try:
        checkpoint = store.get_checkpoint()
        safe_end = int(datetime.now(UTC).timestamp()) - API_VISIBILITY_LAG_SECONDS
        if end:
            end_epoch = parse_datetime(end, is_end=True)
        else:
            end_epoch = safe_end
        if mode == "incremental":
            if checkpoint is None:
                start_value = start or env.get("ONLINEPBX_START_DATE")
                if not start_value:
                    raise ValueError("Для первого запуска задайте --from или ONLINEPBX_START_DATE")
                start_epoch = parse_datetime(start_value, is_end=False)
            else:
                start_epoch = max(0, checkpoint - INCREMENTAL_OVERLAP_SECONDS)
        else:
            start_value = start or env.get("ONLINEPBX_START_DATE")
            if not start_value:
                raise ValueError("Для полной загрузки задайте --from или ONLINEPBX_START_DATE")
            start_epoch = parse_datetime(start_value, is_end=False)
        if end_epoch < start_epoch:
            raise ValueError("Конец периода раньше начала")
        return await collect(
            client=client,
            store=store,
            start_epoch=start_epoch,
            end_epoch=end_epoch,
            concurrency=int(env.get("ONLINEPBX_MAX_CONCURRENCY", "2")),
        )
    finally:
        await client.close()
        store.close()


def main() -> None:
    load_dotenv(Path(".env"))
    parser = argparse.ArgumentParser(description="Безопасная загрузка звонков OnlinePBX в базу аудита Avenue")
    parser.add_argument("--mode", choices=("full", "incremental"), default="full")
    parser.add_argument("--from", dest="start", help="Начало периода: YYYY-MM-DD или ISO 8601")
    parser.add_argument("--to", dest="end", help="Конец периода: YYYY-MM-DD или ISO 8601")
    args = parser.parse_args()
    try:
        result = asyncio.run(run(args.mode, args.start, args.end))
    except Exception as exc:
        print(f"ОШИБКА: {exc}", file=sys.stderr)
        raise SystemExit(1) from exc
    print(f"Загрузка завершена: окон {result['windows']}, получено {result['records_seen']}, записано {result['records_saved']}.")


if __name__ == "__main__":
    main()

