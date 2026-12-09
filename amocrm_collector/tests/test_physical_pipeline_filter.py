import asyncio
import unittest

from amocrm_collector.app import collect_physical_leads, resources


class FakeAPI:
    def __init__(self):
        self.calls = []

    async def pages(self, path, collection, *, page_size, params=None):
        self.calls.append((path, collection, page_size, params))
        yield [{"id": 101, "name": "Physical lead"}]


class FakeStore:
    def __init__(self):
        self.rows = []
        self.started = []
        self.completed = []

    def mark_started(self, name):
        self.started.append(name)

    def upsert_page(self, name, rows):
        self.rows.extend((name, row) for row in rows)

    def mark_complete(self, name):
        self.completed.append(name)


class PhysicalPipelineFilterTests(unittest.TestCase):
    def test_full_lead_collection_uses_physical_pipeline_filter(self):
        api, store = FakeAPI(), FakeStore()
        leads = asyncio.run(collect_physical_leads(api, store))

        self.assertEqual(api.calls, [(
            "api/v4/leads",
            "leads",
            250,
            {"filter[pipeline_id]": 379278, "with": "contacts"},
        )])
        self.assertEqual([row["id"] for row in leads], [101])
        self.assertEqual([row["id"] for name, row in store.rows if name == "leads"], [101])
        self.assertEqual(store.completed, ["leads"])

    def test_contact_directory_remains_unfiltered(self):
        contact_resources = [r for r in resources(250) if r[0] == "contacts"]
        self.assertEqual(
            contact_resources,
            [("contacts", "api/v4/contacts", "contacts", 250)],
        )


if __name__ == "__main__":
    unittest.main()
