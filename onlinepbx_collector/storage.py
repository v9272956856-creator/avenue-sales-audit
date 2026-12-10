from __future__ import annotations

import json
from typing import Any

from psycopg.types.json import Jsonb

from .mapping import map_call, map_events

TABLE = "src_33_onlinepbx_1_onlinepbx_sobiraemye_dannye_po"
EVENT_TABLE = "onlinepbx_call_events"
SOURCE_NAME = "onlinePBX"
STREAM_NAME = "calls"
SECTION_ID = 33
RECORD_KIND = "onlinepbx_call"

# Calls on these three trunks are excluded from persisted OnlinePBX data.
EXCLUDED_GATEWAYS = frozenset({"78462192121", "79699992750", "73412278095"})

FIELD_COLUMNS = [
    "f_001_unikalnyy_identifikator_zvonka",
    "f_002_data_i_vremya_nachala_zvonka_at", "f_002_data_i_vremya_nachala_zvonka_date",
    "f_003_data_i_vremya_okonchaniya_zvonka_at", "f_003_data_i_vremya_okonchaniya_zvonka_date",
    "f_004_napravlenie_zvonka", "f_004_napravlenie_zvonka_id",
    "f_005_nomer_zvonyashchego", "f_005_nomer_zvonyashchego_id",
    "f_006_imya_ili_vnutrenniy_nomer_zvonyash", "f_006_imya_ili_vnutrenniy_nomer_zvonyash_id",
    "f_007_nomer_poluchatelya", "f_007_nomer_poluchatelya_id",
    "f_008_telefonnaya_liniya_original", "f_008_telefonnaya_liniya_normalized",
    "f_009_obshchaya_prodolzhitelnost_vyzova", "f_010_prodolzhitelnost_razgovora",
    "f_011_prichina_zaversheniya_zvonka", "f_011_prichina_zaversheniya_zvonka_id",
    "f_012_priznak_contacted", "f_013_otsenka_kachestva_telefonnoy_svyaz",
    "f_014_domen_otpravitelya", "f_014_domen_otpravitelya_id",
    "f_015_domen_poluchatelya", "f_015_domen_poluchatelya_id",
    "f_016_sposob_initsiirovaniya_zvonka_esli", "f_016_sposob_initsiirovaniya_zvonka_esli_id",
    "f_017_vse_vnutrennie_sobytiya_zvonka",
    "f_018_tip_kazhdogo_vnutrennego_sobytiya", "f_018_tip_kazhdogo_vnutrennego_sobytiya_id",
    "f_019_id_vnutrennego_sobytiya",
    "f_020_vnutrenniy_nomer_sotrudnika", "f_020_vnutrenniy_nomer_sotrudnika_id",
    "f_021_vremya_postupleniya_vyzova_sotrudn_at", "f_021_vremya_postupleniya_vyzova_sotrudn_date",
    "f_022_vremya_otveta_sotrudnika_at", "f_022_vremya_otveta_sotrudnika_date",
    "f_023_vremya_zaversheniya_vnutrennego_so_at", "f_023_vremya_zaversheniya_vnutrennego_so_date",
    "f_024_polnyy_originalnyy_otvet_api",
]


class PostgresStore:
    def __init__(self, database_url: str) -> None:
        if not database_url.strip():
            raise ValueError("Не задан DATABASE_URL")
        import psycopg

        psycopg_url = database_url.replace("postgresql+psycopg://", "postgresql://", 1)
        # Keep standalone reads (such as get_checkpoint) from opening an
        # implicit transaction around all later per-window transaction blocks.
        # Each explicit transaction below then commits independently.
        self.conn = psycopg.connect(psycopg_url, autocommit=True)

    def close(self) -> None:
        self.conn.close()

    def start_run(self, start_epoch: int, end_epoch: int) -> int:
        with self.conn.transaction():
            row = self.conn.execute(
                """INSERT INTO ingestion_runs(source_name,status,cursor_start,cursor_end)
                   VALUES (%s,'running',%s,%s) RETURNING run_id""",
                (SOURCE_NAME, str(start_epoch), str(end_epoch)),
            ).fetchone()
        return int(row[0])

    def get_checkpoint(self) -> int | None:
        row = self.conn.execute(
            "SELECT checkpoint_value FROM ingestion_checkpoints WHERE source_name=%s AND stream_name=%s",
            (SOURCE_NAME, STREAM_NAME),
        ).fetchone()
        if not row or row[0] is None:
            return None
        return int(row[0])

    def save_window(self, run_id: int, end_epoch: int, calls: list[dict[str, Any]]) -> tuple[int, int]:
        valid: dict[str, dict[str, Any]] = {}
        quarantined: list[dict[str, Any]] = []
        for call in calls:
            gateway = str(call.get("gateway") or "").strip()
            if gateway in EXCLUDED_GATEWAYS:
                continue
            uuid = call.get("uuid")
            if uuid is None or str(uuid).strip() == "":
                quarantined.append(call)
            else:
                valid[str(uuid)] = call

        with self.conn.transaction():
            if quarantined:
                with self.conn.cursor() as cursor:
                    cursor.executemany(
                        """INSERT INTO ingestion_quarantine
                           (source_name,stream_name,reason,raw_payload,external_record_id,ingestion_run_id)
                           VALUES (%s,%s,%s,%s,%s,%s)""",
                        [
                            (SOURCE_NAME, STREAM_NAME, "missing_uuid", Jsonb(call), None, run_id)
                            for call in quarantined
                        ],
                    )

            record_ids: dict[str, int] = {}
            if valid:
                registry_row = self.conn.execute(
                    """SELECT registry_id FROM field_registry
                       WHERE section_id=%s AND source_field_number='1' AND is_identity_field""",
                    (SECTION_ID,),
                ).fetchone()
                if not registry_row:
                    raise RuntimeError("В field_registry не зарегистрирован ID звонка OnlinePBX")
                registry_id = int(registry_row[0])
                payload = [
                    {"external_record_id": key, "raw_payload": call, "ingestion_run_id": run_id}
                    for key, call in valid.items()
                ]
                self.conn.execute(
                    """WITH incoming AS (
                         SELECT * FROM jsonb_to_recordset(%s::jsonb)
                           AS x(external_record_id text, raw_payload jsonb, ingestion_run_id bigint)
                       )
                       INSERT INTO source_records
                         (section_id,record_kind,record_key,identity_origin,external_record_id,
                          key_registry_id,update_policy,raw_payload,source_timezone,timezone_resolution,ingestion_run_id)
                       SELECT 33,'onlinepbx_call',external_record_id,'source',external_record_id,
                              %s,'A1',raw_payload,'UTC','unix_epoch',ingestion_run_id
                       FROM incoming
                       ON CONFLICT (section_id,record_kind,record_key)
                         WHERE analysis_run_id IS NULL
                       DO UPDATE SET raw_payload=EXCLUDED.raw_payload,
                                     ingestion_run_id=EXCLUDED.ingestion_run_id,
                                     ingested_at=now()
                         WHERE source_records.raw_payload IS DISTINCT FROM EXCLUDED.raw_payload""",
                    (json.dumps(payload, ensure_ascii=False), registry_id),
                )
                ids = self.conn.execute(
                    """SELECT record_key,record_id FROM source_records
                       WHERE section_id=%s AND record_kind=%s AND record_key = ANY(%s)
                         AND analysis_run_id IS NULL""",
                    (SECTION_ID, RECORD_KIND, list(valid)),
                ).fetchall()
                record_ids = {str(key): int(record_id) for key, record_id in ids}
                if len(record_ids) != len(valid):
                    raise RuntimeError("Не все UUID звонков получили запись в source_records")

                values = []
                for key, call in valid.items():
                    mapped = map_call(call)
                    mapped["f_017_vse_vnutrennie_sobytiya_zvonka"] = (
                        Jsonb(mapped["f_017_vse_vnutrennie_sobytiya_zvonka"])
                        if mapped["f_017_vse_vnutrennie_sobytiya_zvonka"] is not None
                        else None
                    )
                    mapped["f_024_polnyy_originalnyy_otvet_api"] = Jsonb(
                        mapped["f_024_polnyy_originalnyy_otvet_api"]
                    )
                    values.append((record_ids[key], SECTION_ID, *(mapped[column] for column in FIELD_COLUMNS)))
                columns = ",".join(["record_id", "section_id", *FIELD_COLUMNS])
                placeholders = ",".join(["%s"] * (len(FIELD_COLUMNS) + 2))
                updates = ",".join(f"{column}=EXCLUDED.{column}" for column in FIELD_COLUMNS)
                with self.conn.cursor() as cursor:
                    cursor.executemany(
                        f"""INSERT INTO {TABLE} ({columns}) VALUES ({placeholders})
                            ON CONFLICT (record_id) DO UPDATE SET {updates}""",
                        values,
                    )

                # Replace the event children for each changed call atomically so
                # removed or reordered source events cannot leave stale rows.
                event_record_ids = list(record_ids.values())
                self.conn.execute(
                    f"DELETE FROM {EVENT_TABLE} WHERE record_id = ANY(%s)",
                    (event_record_ids,),
                )
                event_values = []
                for key, call in valid.items():
                    for event in map_events(call):
                        event_values.append(
                            (
                                record_ids[key],
                                event["event_ordinal"],
                                event["event_uuid"],
                                event["event_type"],
                                event["employee_number"],
                                event["event_timestamp"],
                                event["answered_at"],
                                event["ended_at"],
                                Jsonb(event["raw_event"]),
                            )
                        )
                if event_values:
                    with self.conn.cursor() as cursor:
                        cursor.executemany(
                            f"""INSERT INTO {EVENT_TABLE}
                                (record_id,event_ordinal,event_uuid,event_type,employee_number,
                                 event_timestamp,answered_at,ended_at,raw_event)
                                VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s)""",
                            event_values,
                        )

            self.conn.execute(
                """INSERT INTO ingestion_checkpoints(source_name,stream_name,checkpoint_value,updated_at)
                   VALUES (%s,%s,%s,now())
                   ON CONFLICT (source_name,stream_name) DO UPDATE
                   SET checkpoint_value=EXCLUDED.checkpoint_value,updated_at=now()""",
                (SOURCE_NAME, STREAM_NAME, str(end_epoch)),
            )
        return len(calls), len(valid)

    def finish_run(
        self,
        run_id: int,
        status: str,
        seen: int,
        saved: int,
        details: dict[str, Any],
        error: str | None = None,
    ) -> None:
        with self.conn.transaction():
            self.conn.execute(
                """UPDATE ingestion_runs
                   SET finished_at=now(),status=%s,records_seen=%s,records_saved=%s,
                       details=%s,error_summary=%s
                   WHERE run_id=%s""",
                (status, seen, saved, Jsonb(details), error, run_id),
            )

