import unittest

from amocrm_collector.storage import PostgresStore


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


class StorageTests(unittest.TestCase):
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


if __name__ == "__main__":
    unittest.main()
