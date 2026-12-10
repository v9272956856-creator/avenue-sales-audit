import unittest
from unittest.mock import Mock
from radist_collector.client import RadistClient

class ClientTests(unittest.TestCase):
    def test_messages_use_until_and_preserve_newest_to_oldest_pages(self):
        http = Mock()
        http.get.side_effect = [
            Mock(status_code=200, headers={}, is_error=False, json=lambda: {"data":{"messages":[{"message_id":"m2","created_at":"2026-12-02T00:00:00Z"},{"message_id":"m1","created_at":"2026-12-01T00:00:00Z"}]}}),
            Mock(status_code=200, headers={}, is_error=False, json=lambda: {"data":{"messages":[{"message_id":"m0","created_at":"2026-11-30T00:00:00Z"}]}}),
            Mock(status_code=200, headers={}, is_error=False, json=lambda: {"data":{"messages":[]}}),
        ]
        client=RadistClient("key","company",client=http)
        client._last_request=10**30  # no pacing delay in this deterministic unit test
        # Patch monotonic so the request limiter sees time already elapsed.
        import radist_collector.client as module
        old=module.time.monotonic
        module.time.monotonic=lambda: 10**30
        try:
            rows=list(client.messages(8))
        finally:
            module.time.monotonic=old
        self.assertEqual([r["message_id"] for r in rows],["m2","m1","m0"])
        self.assertEqual(http.get.call_args_list[1].kwargs["params"]["until"],"2026-12-01T00:00:00Z")

    def test_inbox_uses_documented_cursor(self):
        http=Mock()
        http.get.side_effect=[
            Mock(status_code=200,headers={},is_error=False,json=lambda:{"data":{"contacts":[{"id":1,"chats":[]}]},"response_metadata":{"next_cursor":"c1"}}),
            Mock(status_code=200,headers={},is_error=False,json=lambda:{"data":{"contacts":[{"id":2,"chats":[]}]},"response_metadata":{}}),
        ]
        client=RadistClient("key","company",client=http)
        import radist_collector.client as module
        old=module.time.monotonic
        module.time.monotonic=lambda: 10**30
        try: rows=list(client.chats())
        finally: module.time.monotonic=old
        self.assertEqual([x["id"] for x in rows],[1,2])
        self.assertEqual(http.get.call_args_list[1].kwargs["params"]["cursor"],"c1")

    def test_messages_accept_initial_until_for_resume(self):
        http = Mock()
        http.get.side_effect = [
            Mock(status_code=200, headers={}, is_error=False, json=lambda: {"data":{"messages":[{"message_id":"older","created_at":"2026-01-02T00:00:00Z"}]}}),
            Mock(status_code=200, headers={}, is_error=False, json=lambda: {"data":{"messages":[]}}),
        ]
        client = RadistClient("key", "company", client=http)
        client._last_request = 10**30
        import radist_collector.client as module
        old = module.time.monotonic
        module.time.monotonic = lambda: 10**30
        try:
            rows = list(client.messages(8, start_date="2026-01-01", until="2026-01-03T00:00:00Z"))
        finally:
            module.time.monotonic = old
        self.assertEqual([r["message_id"] for r in rows], ["older"])
        self.assertEqual(http.get.call_args_list[0].kwargs["params"]["until"], "2026-01-03T00:00:00Z")


if __name__ == "__main__": unittest.main()

