import unittest
from unittest.mock import Mock
from datetime import date, datetime, timezone

from radist_collector.storage import PostgresStore, _paired_temporal_value


class TemporalStorageTests(unittest.TestCase):
    def test_iso_timestamp_uses_timestamp_column_only(self):
        value = "2026-12-10T07:30:28Z"
        self.assertEqual(
            _paired_temporal_value(value, "f_sent_date", "f_sent_at"),
            ("f_sent_at", value),
        )

    def test_date_only_uses_date_column(self):
        self.assertEqual(
            _paired_temporal_value("2026-12-10", "f_sent_date", "f_sent_at"),
            ("f_sent_date", "2026-12-10"),
        )

    def test_python_date_and_datetime_choose_matching_column(self):
        self.assertEqual(
            _paired_temporal_value(date(2026, 12, 10), "f_sent_date", "f_sent_at"),
            ("f_sent_date", date(2026, 12, 10)),
        )
        value = datetime(2026, 12, 10, 7, 30, tzinfo=timezone.utc)
        self.assertEqual(
            _paired_temporal_value(value, "f_sent_date", "f_sent_at"),
            ("f_sent_at", value),
        )

    def test_resume_boundary_uses_oldest_saved_chat_message(self):
        store = object.__new__(PostgresStore)
        store.conn = Mock()
        store.conn.execute.return_value.fetchone.return_value = ("2026-01-02T03:04:05.000000Z",)
        self.assertEqual(
            store.oldest_message_until("chat-7", date(2026, 1, 1)),
            "2026-01-02T03:04:05.000000Z",
        )
        query, params = store.conn.execute.call_args.args
        self.assertIn("f_004_id_chata_radist=%s", query)
        self.assertIn("ORDER BY COALESCE", query)
        self.assertEqual(params, ("chat-7", date(2026, 1, 1)))


if __name__ == "__main__":
    unittest.main()

