import unittest
from datetime import date, datetime, timezone

from radist_collector.storage import _paired_temporal_value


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


if __name__ == "__main__":
    unittest.main()
