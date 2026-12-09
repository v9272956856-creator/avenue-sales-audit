from __future__ import annotations

import json
import unittest
from datetime import UTC, datetime
from decimal import Decimal

from onlinepbx_collector.mapping import map_call
from onlinepbx_collector.storage import FIELD_COLUMNS


class OnlinePBXMappingTests(unittest.TestCase):
    def test_maps_all_section_33_columns_and_preserves_original_call(self) -> None:
        raw = {
            "uuid": "call-1",
            "caller_id_number": 79000000000,
            "caller_id_name": "101",
            "destination_number": 101,
            "from_host": "outside.example",
            "to_host": "pbx.example",
            "start_stamp": 1760000000,
            "end_stamp": 1760000040,
            "duration": 40,
            "user_talk_time": 25,
            "hangup_cause": "NORMAL_CLEARING",
            "accountcode": "inbound",
            "gateway": "74990000000",
            "quality_score": 4.5,
            "contacted": False,
            "events": [
                {
                    "type": "user",
                    "timestamp": 1760000005,
                    "number": "101",
                    "answered_stamp": 1760000010,
                    "end_stamp": 1760000040,
                },
                {"type": "transfer", "timestamp": 1760000020, "number": "102"},
            ],
        }

        mapped = map_call(raw)
        self.assertEqual(set(mapped), set(FIELD_COLUMNS))
        self.assertEqual(len(mapped), len(FIELD_COLUMNS))
        self.assertEqual(mapped["f_001_unikalnyy_identifikator_zvonka"], "call-1")
        self.assertEqual(mapped["f_004_napravlenie_zvonka"], "inbound")
        self.assertEqual(mapped["f_005_nomer_zvonyashchego"], "79000000000")
        self.assertEqual(mapped["f_012_priznak_contacted"], False)
        self.assertEqual(mapped["f_013_otsenka_kachestva_telefonnoy_svyaz"], Decimal("4.5"))
        self.assertEqual(mapped["f_017_vse_vnutrennie_sobytiya_zvonka"], raw["events"])
        self.assertEqual(json.loads(mapped["f_018_tip_kazhdogo_vnutrennego_sobytiya"]), ["user", "transfer"])
        self.assertEqual(json.loads(mapped["f_020_vnutrenniy_nomer_sotrudnika"]), ["101", "102"])
        self.assertEqual(mapped["f_021_vremya_postupleniya_vyzova_sotrudn_at"], datetime.fromtimestamp(1760000005, UTC))
        self.assertEqual(mapped["f_022_vremya_otveta_sotrudnika_at"], datetime.fromtimestamp(1760000010, UTC))
        self.assertEqual(mapped["f_023_vremya_zaversheniya_vnutrennego_so_at"], datetime.fromtimestamp(1760000040, UTC))
        self.assertEqual(mapped["f_024_polnyy_originalnyy_otvet_api"], raw)

    def test_missing_or_undocumented_values_remain_null(self) -> None:
        raw = {"uuid": "call-2", "contacted": None, "events": [{"type": "user", "uuid": "call-2"}]}
        mapped = map_call(raw)
        self.assertIsNone(mapped["f_012_priznak_contacted"])
        self.assertIsNone(mapped["f_016_sposob_initsiirovaniya_zvonka_esli"])
        self.assertIsNone(mapped["f_019_id_vnutrennego_sobytiya"])
        self.assertIsNone(mapped["f_020_vnutrenniy_nomer_sotrudnika"])
        self.assertIsNone(mapped["f_021_vremya_postupleniya_vyzova_sotrudn_at"])

    def test_zero_is_preserved_as_a_real_value(self) -> None:
        mapped = map_call({"uuid": "call-3", "duration": 0, "user_talk_time": 0, "contacted": False})
        self.assertEqual(mapped["f_009_obshchaya_prodolzhitelnost_vyzova"], 0)
        self.assertEqual(mapped["f_010_prodolzhitelnost_razgovora"], 0)
        self.assertIs(mapped["f_012_priznak_contacted"], False)


if __name__ == "__main__":
    unittest.main()

