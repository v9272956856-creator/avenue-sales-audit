from __future__ import annotations

import unittest
from datetime import datetime
from zoneinfo import ZoneInfo

from summari_collector.mapping import parse_call_html
from summari_collector.storage import SOURCE_TIMEZONE_RESOLUTION


class SummariMappingTests(unittest.TestCase):
    def test_storage_timezone_resolution_matches_database_enum(self) -> None:
        self.assertEqual(SOURCE_TIMEZONE_RESOLUTION, "configured_source_zone")

    def setUp(self) -> None:
        self.html = """<!doctype html>
        <html><head><title>ProcessedCall object (7001) | Изменить Звонок | Summari.ru</title></head>
        <body data-admin-utc-offset="10800">
          <div class="form-row"><label>ID заметки</label><div class="readonly">note-88</div></div>
          <div class="form-row"><label>Сущность в amoCRM</label><div class="readonly">
            43981445 · <a href="https://avenue1.amocrm.ru/leads/detail/43981445">открыть в amoCRM</a>
          </div></div>
          <div class="form-row"><label>Тип сущности</label><div class="readonly">lead</div></div>
          <div class="form-row"><label>Статус</label><div class="readonly">Готово</div></div>
          <div class="form-row"><label>URL аудио</label><div class="readonly">https://audio.example/call.mp3</div></div>
          <div class="form-row"><label>Длительность, сек</label><div class="readonly">57</div></div>
          <div class="form-row"><label>Хронология</label><div class="readonly"><table>
            <tr><td>Звонок начат</td><td>10.12.2026 09:42:06</td></tr>
            <tr><td>Звонок завершён</td><td>10.12.2026 09:43:03</td></tr>
          </table></div></div>
          <div class="form-row"><label>Саммари звонка</label><div class="readonly">
            <div style="white-space:pre-wrap">Менеджер уточнил планы клиента.\nКлиент попросил перезвонить позже.</div>
          </div></div>
          <div class="form-row"><label>Транскрипт</label><div class="readonly">
            <pre>[00:00:01 Менеджер] Добрый день.\n[00:00:03 Клиент] Здравствуйте.</pre>
          </div></div>
        </body></html>"""

    def test_maps_detail_page_to_section_26_fields(self) -> None:
        result = parse_call_html(self.html, "https://app.summari.ru/calls/processedcall/7001/change/")

        self.assertEqual(result["call_id"], "7001")
        self.assertEqual(result["note_id"], "note-88")
        self.assertEqual(result["entity_id"], "43981445")
        self.assertEqual(result["entity_type"], "Сделка")
        self.assertEqual(result["entity_type_code"], "lead")
        self.assertEqual(result["duration_sec"], 57)
        self.assertEqual(result["audio_url"], "https://audio.example/call.mp3")
        self.assertEqual(result["source_url"], "https://app.summari.ru/calls/processedcall/7001/change/")
        self.assertEqual(result["call_at"], datetime(2026, 12, 10, 9, 42, 6, tzinfo=ZoneInfo("Europe/Samara")))
        self.assertIn("Клиент попросил перезвонить позже.", result["call_summary"])
        self.assertIn("[00:00:03 Клиент] Здравствуйте.", result["transcript_text"])
        self.assertEqual(result["raw_payload"]["chronology"]["Звонок завершён"], "10.12.2026 09:43:03")
        self.assertEqual(result["raw_payload"]["fields"]["Статус"], "Готово")

    def test_uses_call_id_from_detail_url_when_title_has_no_id(self) -> None:
        html = self.html.replace("ProcessedCall object (7001)", "ProcessedCall object").replace(
            "calls/processedcall/7001/change/", "calls/processedcall/7002/change/"
        )
        result = parse_call_html(html, "https://app.summari.ru/calls/processedcall/7002/change/")
        self.assertEqual(result["call_id"], "7002")


if __name__ == "__main__":
    unittest.main()
