from __future__ import annotations

import asyncio
import unittest
from datetime import UTC, datetime
from urllib.parse import parse_qs

import httpx

from onlinepbx_collector.api import OnlinePBXClient, OnlinePBXError, chunk_windows
from onlinepbx_collector.app import parse_datetime


class OnlinePBXApiTests(unittest.TestCase):
    def test_date_only_period_uses_samara_calendar_days(self) -> None:
        first = parse_datetime("2026-12-10", is_end=False)
        last = parse_datetime("2026-12-10", is_end=True)
        self.assertEqual(last - first, 24 * 60 * 60 - 1)
        self.assertEqual(datetime.fromtimestamp(first, UTC).hour, 20)

    def test_week_windows_are_contiguous_and_within_limit(self) -> None:
        start = 100
        end = start + 14 * 24 * 60 * 60 + 3
        windows = chunk_windows(start, end)
        self.assertEqual(len(windows), 3)
        self.assertEqual(windows[0][0], start)
        self.assertEqual(windows[-1][1], end)
        for previous, current in zip(windows, windows[1:]):
            self.assertEqual(previous[1], current[0])
        self.assertTrue(all(last - first <= 7 * 24 * 60 * 60 for first, last in windows))

    def test_api_auth_and_history_request_use_documented_form(self) -> None:
        requests: list[httpx.Request] = []

        def handler(request: httpx.Request) -> httpx.Response:
            requests.append(request)
            if request.url.path.endswith("/auth.json"):
                return httpx.Response(200, json={"status": "1", "data": {"key_id": "id", "key": "secret"}})
            return httpx.Response(200, json={"status": "1", "data": [{"uuid": "call-1"}]})

        async def scenario() -> list[dict]:
            client = OnlinePBXClient("pbx123.onpbx.ru", "panel-key", transport=httpx.MockTransport(handler))
            try:
                return await client.history(100, 200)
            finally:
                await client.close()

        rows = asyncio.run(scenario())
        self.assertEqual(rows, [{"uuid": "call-1"}])
        auth, history = requests
        self.assertEqual(auth.url.path, "/pbx123.onpbx.ru/auth.json")
        self.assertEqual(parse_qs(auth.content.decode()), {"auth_key": ["panel-key"]})
        self.assertEqual(history.headers["x-pbx-authentication"], "id:secret")
        self.assertEqual(
            parse_qs(history.content.decode()),
            {"start_stamp_from": ["100"], "start_stamp_to": ["200"]},
        )

    def test_authentication_is_refreshed_once_when_session_expires(self) -> None:
        auth_count = 0
        history_count = 0

        def handler(request: httpx.Request) -> httpx.Response:
            nonlocal auth_count, history_count
            if request.url.path.endswith("/auth.json"):
                auth_count += 1
                return httpx.Response(
                    200,
                    json={"status": "1", "data": {"key_id": f"id{auth_count}", "key": "secret"}},
                )
            history_count += 1
            if history_count == 1:
                return httpx.Response(200, json={"status": "0", "isNotAuth": True})
            self.assertEqual(request.headers["x-pbx-authentication"], "id2:secret")
            return httpx.Response(200, json={"status": "1", "data": []})

        async def scenario() -> list[dict]:
            client = OnlinePBXClient("pbx123.onpbx.ru", "panel-key", transport=httpx.MockTransport(handler))
            try:
                return await client.history(100, 200)
            finally:
                await client.close()

        self.assertEqual(asyncio.run(scenario()), [])
        self.assertEqual(auth_count, 2)
        self.assertEqual(history_count, 2)

    def test_unknown_api_status_fails_without_printing_keys(self) -> None:
        def handler(request: httpx.Request) -> httpx.Response:
            return httpx.Response(200, json={"status": "0", "errorCode": 432})

        async def scenario() -> None:
            client = OnlinePBXClient("pbx123.onpbx.ru", "private-panel-key", transport=httpx.MockTransport(handler))
            try:
                with self.assertRaises(OnlinePBXError) as context:
                    await client.authenticate()
                self.assertNotIn("private-panel-key", str(context.exception))
            finally:
                await client.close()

        asyncio.run(scenario())


if __name__ == "__main__":
    unittest.main()

