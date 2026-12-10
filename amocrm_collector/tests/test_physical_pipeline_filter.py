import asyncio
import unittest

from amocrm_collector.app import collect_filtered, collect_physical_leads, related_queries, resources


class FakeAPI:
    def __init__(self):
        self.calls = []

    async def pages(self, path, collection, *, page_size, params=None):
        self.calls.append((path, collection, page_size, params))
        yield [{"id": 101, "name": "Physical lead"}] if collection == "leads" else []


class FakeStore:
    def __init__(self):
        self.rows = []
        self.started = []
        self.completed = []
        self.heartbeats = 0

    def mark_started(self, name):
        self.started.append(name)

    def upsert_page(self, name, rows):
        self.rows.extend((name, row) for row in rows)

    def mark_complete(self, name):
        self.completed.append(name)

    def heartbeat(self):
        self.heartbeats += 1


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

    def test_events_are_batched_by_ten_ids_and_use_endpoint_page_limit(self):
        api, store = FakeAPI(), FakeStore()
        relations = {
            "leads": {str(i) for i in range(11)},
            "contacts": set(),
            "companies": set(),
            "customers": set(),
        }
        queries = related_queries("events", relations)
        self.assertEqual(len(queries), 1)
        self.assertEqual(queries[0][3], 10)

        asyncio.run(collect_filtered(api, store, "events", queries))
        self.assertEqual([call[2] for call in api.calls], [100, 100])
        self.assertEqual([len(call[3]["filter[entity_id][]"]) for call in api.calls], [10, 1])
        self.assertEqual(store.heartbeats, 4)

    def test_contact_directory_remains_unfiltered(self):
        contact_resources = [r for r in resources(250) if r[0] == "contacts"]
        self.assertEqual(
            contact_resources,
            [("contacts", "api/v4/contacts", "contacts", 250)],
        )


if __name__ == "__main__":
    unittest.main()
