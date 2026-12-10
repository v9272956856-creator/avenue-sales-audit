import unittest
from unittest.mock import patch

import psycopg

from amocrm_collector.storage import PostgresStore, _jsonb_safe


class FakeConnection:
    def __init__(self):
        self.statement = None
        self.params = None
        self.committed = 0

    def execute(self, statement, params):
        self.statement = statement
        self.params = params

    def commit(self):
        self.committed += 1


class FailingCursor:
    def __enter__(self):
        return self

    def __exit__(self, *_args):
        return False

    def executemany(self, *_args):
        raise ValueError("constraint violation")


class FailingConnection:
    def __init__(self):
        self.rolled_back = False

    def cursor(self):
        return FailingCursor()

    def rollback(self):
        self.rolled_back = True


class LostConnection:
    closed = False

    def execute(self, *_args):
        raise psycopg.OperationalError("connection is lost")

    def rollback(self):
        pass

    def close(self):
        pass


class ReconnectedConnection:
    closed = False

    def __init__(self):
        self.committed = 0

    def execute(self, statement, *_args):
        self.statement = statement

    def commit(self):
        self.committed += 1


class StorageTests(unittest.TestCase):
    def test_jsonb_safe_preserves_nul_as_reversible_escape(self):
        value = {"custom_field": "before\x00after"}

        self.assertEqual(_jsonb_safe(value), {"custom_field": r"before\u0000after"})

    def test_finish_run_serializes_details_and_updates_run(self):
        store = object.__new__(PostgresStore)
        store.schema = "public"
        store.conn = FakeConnection()

        store.finish_run(7, "succeeded", 12, {"effective_mode": "full"})

        self.assertIn('UPDATE "public".sync_runs', store.conn.statement)
        self.assertEqual(store.conn.params[0:2], ("succeeded", 12))
        self.assertEqual(store.conn.params[-1], 7)
        self.assertEqual(store.conn.params[2].obj, {"effective_mode": "full"})
        self.assertEqual(store.conn.committed, 1)

    def test_upsert_rolls_back_and_preserves_original_database_error(self):
        store = object.__new__(PostgresStore)
        store.schema = "public"
        store.conn = FailingConnection()

        with self.assertRaisesRegex(RuntimeError, "constraint violation"):
            store.upsert_page("contacts", [{"id": 1}])

        self.assertTrue(store.conn.rolled_back)

    def test_heartbeat_reconnects_after_lost_database_socket(self):
        store = object.__new__(PostgresStore)
        store.database_url = "postgresql://test"
        store.conn = LostConnection()
        replacement = ReconnectedConnection()

        with patch("psycopg.connect", return_value=replacement) as connect:
            store.heartbeat()

        connect.assert_called_once_with("postgresql://test", autocommit=False)
        self.assertIs(store.conn, replacement)
        self.assertEqual(replacement.committed, 0)


if __name__ == "__main__":
    unittest.main()
