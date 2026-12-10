import unittest

from radist_collector.app import _resume_boundary


class ResumeBoundaryTests(unittest.TestCase):
    def test_boundary_overlaps_one_second_before_resuming(self):
        self.assertEqual(
            _resume_boundary("2026-01-02T03:04:05.000000Z"),
            "2026-01-02T03:04:06Z",
        )

    def test_missing_boundary_means_start_from_latest(self):
        self.assertIsNone(_resume_boundary(None))


if __name__ == "__main__":
    unittest.main()
