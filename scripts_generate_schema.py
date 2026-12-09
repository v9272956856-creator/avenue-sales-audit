"""Generate the PostgreSQL registry and schema from the approved field map."""
from __future__ import annotations

import csv
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SPEC = ROOT / "docs" / "Техническая_спецификация_данных.md"
OUT_CSV = ROOT / "docs" / "реестр_полей.csv"
OUT_SQL = ROOT / "migrations" / "001_initial_schema.sql"
OUT_SQL_PARTS = ROOT / "migrations"
MAX_SQL_PART_BYTES = 350_000
TRANSLIT = str.maketrans({
    "а":"a","б":"b","в":"v","г":"g","д":"d","е":"e","ё":"e","ж":"zh","з":"z","и":"i","й":"y","к":"k","л":"l","м":"m","н":"n","о":"o","п":"p","р":"r","с":"s","т":"t","у":"u","ф":"f","х":"h","ц":"ts","ч":"ch","ш":"sh","щ":"shch","ъ":"","ы":"y","ь":"","э":"e","ю":"yu","я":"ya",
})


def slug(value: str, limit: int = 42) -> str:
    value = value.lower().translate(TRANSLIT)
    value = re.sub(r"[^a-z0-9]+", "_", value).strip("_")
    return value[:limit].rstrip("_") or "section"


def sql_literal(value: str) -> str:
    return "'" + value.replace("'", "''") + "'"


def sql_json(value: object) -> str:
    return sql_literal(json.dumps(value, ensure_ascii=False, separators=(",", ":"))) + "::jsonb"


def parse_spec() -> list[dict[str, str]]:
    section = ""
    rows: list[dict[str, str]] = []
    for line in SPEC.read_text(encoding="utf-8").splitlines():
        if line.startswith("### "):
            section = line[4:].strip()
        if re.match(r"^\|\s*\d+\s*\|", line):
            cells = [cell.strip() for cell in line.strip().strip("|").split("|")]
            if len(cells) != 7:
                raise ValueError(f"Unexpected data row in section {section}: {line}")
            rows.append({
                "section": section,
                "source": section.split(" — ", 1)[0],
                "source_field_number": cells[0],
                "field_name": cells[1],
                "retrieval_method": cells[2],
                "storage_format": cells[3],
                "requiredness": cells[4],
                "update_policy": cells[5],
                "source_status": cells[6],
            })
    return rows


def base_type(fmt: str) -> str:
    low = fmt.lower()
    if "jsonb" in low or "массив объектов" in low:
        return "jsonb"
    if "boolean" in low:
        return "boolean"
    if "numeric(14,2)" in low:
        return "numeric(14,2)"
    if "numeric" in low:
        return "numeric"
    if "integer/decimal" in low:
        # Project format rules specify whole seconds and whole-number counters.
        return "bigint"
    if "timestamptz" in low:
        return "timestamp_date_pair"
    if "(внешний id" in low:
        return "text"
    return "text"


def metric_kind(field_name: str) -> str:
    n = field_name.lower()
    if any(w in n for w in ("конверс", "доля", "процент", "дозваниваемость")):
        return "ratio"
    if any(w in n for w in ("достоверност", "уверенност", "confidence")):
        return "confidence"
    if any(w in n for w in ("оценка", "score", "качества", "quality")):
        return "quality_score"
    return "numeric_score"


def main() -> None:
    rows = parse_spec()
    if len(rows) != 821:
        raise SystemExit(f"Specification has {len(rows)} rows; expected 821")
    sections = list(dict.fromkeys(row["section"] for row in rows))
    section_ids = {section: i + 1 for i, section in enumerate(sections)}
    by_section: dict[str, list[dict[str, str]]] = defaultdict(list)
    for row in rows:
        by_section[row["section"]].append(row)

    # Stable physical mappings are written to the registry so collectors do not reimplement slug rules.
    used_names: dict[str, set[str]] = defaultdict(set)
    for row in rows:
        section_id = section_ids[row["section"]]
        row["section_id"] = str(section_id)
        row["storage_table"] = f"src_{section_id:02d}_{slug(row['section'])}"
        number = int(row["source_field_number"])
        stem = f"f_{number:03d}_{slug(row['field_name'], 34)}"
        if row["storage_format"].startswith("text; хранить оригинал"):
            physical = {"original": stem + "_original", "normalized": stem + "_normalized"}
        elif "text; для справочника" in row["storage_format"]:
            physical = {"display_name": stem, "reference_id": stem + "_id"}
        elif "timestamptz" in row["storage_format"]:
            physical = {"timestamp": stem + "_at", "date": stem + "_date"}
        else:
            physical = {"value": stem}
        for key, name in list(physical.items()):
            base = name
            suffix = 2
            while name in used_names[row["storage_table"]]:
                name = f"{base}_{suffix}"
                suffix += 1
            physical[key] = name
            used_names[row["storage_table"]].add(name)
        row["physical_columns"] = physical
        row["identity_required"] = str(row["requiredness"].startswith("Да")).lower()

    with OUT_CSV.open("w", encoding="utf-8-sig", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=[
            "section_id", "section", "source", "source_field_number", "field_name",
            "retrieval_method", "storage_format", "requiredness", "update_policy", "source_status",
            "storage_table", "physical_columns", "identity_required",
        ], delimiter=";")
        writer.writeheader()
        for row in rows:
            exported = dict(row)
            exported["physical_columns"] = json.dumps(row["physical_columns"], ensure_ascii=False)
            writer.writerow(exported)

    sql = [
        "-- Generated from docs/Техническая_спецификация_данных.md by scripts_generate_schema.py.",
        "CREATE TABLE IF NOT EXISTS schema_migrations (version text PRIMARY KEY, applied_at timestamptz NOT NULL DEFAULT now());",
        "CREATE TABLE IF NOT EXISTS field_sections (section_id integer PRIMARY KEY, source_name text NOT NULL, section_name text NOT NULL UNIQUE);",
        "CREATE TABLE IF NOT EXISTS field_registry (",
        " registry_id bigserial PRIMARY KEY, section_id integer NOT NULL REFERENCES field_sections(section_id),",
        " source_field_number text NOT NULL, field_name text NOT NULL, retrieval_method text NOT NULL,",
        " storage_format text NOT NULL, requiredness text NOT NULL, update_policy text NOT NULL, source_status text NOT NULL,",
        " storage_table text NOT NULL, physical_columns jsonb NOT NULL, is_identity_field boolean NOT NULL DEFAULT false,",
        " verification_status text NOT NULL DEFAULT 'check' CHECK (verification_status IN ('confirmed','partial','check','availability_research','not_available','not_applicable')),",
        " implementation_status text NOT NULL DEFAULT 'not_started' CHECK (implementation_status IN ('not_started','in_progress','done','not_applicable')),",
        " UNIQUE (section_id, source_field_number), UNIQUE (section_id, registry_id)",
        ");",
        "CREATE INDEX IF NOT EXISTS ix_field_registry_status ON field_registry(source_status,verification_status,implementation_status);",
        "CREATE TABLE IF NOT EXISTS record_identity_fields (section_id integer NOT NULL,registry_id bigint NOT NULL,PRIMARY KEY(section_id,registry_id),FOREIGN KEY(section_id,registry_id) REFERENCES field_registry(section_id,registry_id));",
        "CREATE TABLE IF NOT EXISTS ingestion_runs (",
        " run_id bigserial PRIMARY KEY, source_name text NOT NULL, started_at timestamptz NOT NULL DEFAULT now(),",
        " finished_at timestamptz, status text NOT NULL CHECK (status IN ('running','succeeded','partial','failed')),",
        " cursor_start text, cursor_end text, records_seen bigint NOT NULL DEFAULT 0, records_saved bigint NOT NULL DEFAULT 0,",
        " error_summary text, details jsonb NOT NULL DEFAULT '{}'::jsonb);",
        "CREATE TABLE IF NOT EXISTS ingestion_checkpoints (source_name text NOT NULL,stream_name text NOT NULL,checkpoint_value text,updated_at timestamptz NOT NULL DEFAULT now(),PRIMARY KEY(source_name,stream_name));",
        "CREATE TABLE IF NOT EXISTS analysis_runs (",
        " analysis_run_id bigserial PRIMARY KEY, analysis_type text NOT NULL, algorithm_name text NOT NULL, algorithm_version text NOT NULL,",
        " rules_version text NOT NULL DEFAULT 'n/a', prompt_version text NOT NULL DEFAULT 'n/a', model_name text NOT NULL DEFAULT 'n/a', input_fingerprint text NOT NULL,",
        " status text NOT NULL CHECK (status IN ('running','succeeded','partial','failed')), started_at timestamptz NOT NULL DEFAULT now(), completed_at timestamptz,",
        " input_tokens bigint, output_tokens bigint, details jsonb NOT NULL DEFAULT '{}'::jsonb,",
        " UNIQUE (analysis_type,algorithm_version,rules_version,prompt_version,model_name,input_fingerprint));",
        "CREATE TABLE IF NOT EXISTS source_records (",
        " record_id bigserial PRIMARY KEY, section_id integer NOT NULL REFERENCES field_sections(section_id),record_kind text NOT NULL,",
        " record_key text NOT NULL, identity_origin text NOT NULL CHECK (identity_origin IN ('source','derived','manual')),",
        " external_record_id text, key_registry_id bigint, update_policy text NOT NULL CHECK (update_policy IN ('A1','A2','A3','A4','A5','A6')),",
        " analysis_run_id bigint REFERENCES analysis_runs(analysis_run_id), raw_payload jsonb NOT NULL DEFAULT '{}'::jsonb,",
        " source_created_at timestamptz, source_updated_at timestamptz, source_timezone text, timezone_resolution text CHECK(timezone_resolution IN ('explicit_offset','unix_epoch','account_timezone','configured_source_zone','unknown')), ingested_at timestamptz NOT NULL DEFAULT now(),",
        " ingestion_run_id bigint REFERENCES ingestion_runs(run_id), is_deleted boolean,",
        " CHECK ((identity_origin='source' AND external_record_id IS NOT NULL AND key_registry_id IS NOT NULL AND record_key=external_record_id) OR (identity_origin IN ('derived','manual') AND external_record_id IS NULL AND key_registry_id IS NULL)),",
        " FOREIGN KEY(section_id,key_registry_id) REFERENCES record_identity_fields(section_id,registry_id),",
        " UNIQUE(record_id,section_id), UNIQUE(analysis_run_id,record_id));",
        "CREATE UNIQUE INDEX IF NOT EXISTS uq_source_records_source_key ON source_records(section_id,record_kind,record_key) WHERE analysis_run_id IS NULL;",
        "CREATE UNIQUE INDEX IF NOT EXISTS uq_source_records_analysis_key ON source_records(section_id,record_kind,record_key,analysis_run_id) WHERE analysis_run_id IS NOT NULL;",
        "CREATE INDEX IF NOT EXISTS ix_source_records_kind ON source_records(section_id,record_kind);",
        "CREATE TABLE IF NOT EXISTS source_record_versions (",
        " version_id bigserial PRIMARY KEY, record_id bigint NOT NULL REFERENCES source_records(record_id), version_no integer NOT NULL,",
        " captured_at timestamptz NOT NULL DEFAULT now(), source_updated_at timestamptz, content_hash text NOT NULL,",
        " raw_payload jsonb NOT NULL, normalized_snapshot jsonb NOT NULL DEFAULT '{}'::jsonb, UNIQUE(record_id,version_no));",
        "CREATE TABLE IF NOT EXISTS ingestion_quarantine (",
        " quarantine_id bigserial PRIMARY KEY, source_name text NOT NULL,stream_name text NOT NULL,reason text NOT NULL,",
        " raw_payload jsonb NOT NULL,external_record_id text,detected_at timestamptz NOT NULL DEFAULT now(),resolved_at timestamptz,",
        " resolution_note text,ingestion_run_id bigint REFERENCES ingestion_runs(run_id));",
        "CREATE TABLE IF NOT EXISTS record_links (",
        " link_id bigserial PRIMARY KEY,from_record_id bigint NOT NULL REFERENCES source_records(record_id),to_record_id bigint NOT NULL REFERENCES source_records(record_id),",
        " relation_type text NOT NULL,link_status text NOT NULL CHECK(link_status IN ('candidate','confirmed','rejected')),link_method text NOT NULL,",
        " confidence numeric, evidence jsonb NOT NULL DEFAULT '{}'::jsonb,created_at timestamptz NOT NULL DEFAULT now(),reviewed_at timestamptz,reviewed_by text,",
        " CHECK(from_record_id<>to_record_id),UNIQUE(from_record_id,to_record_id,relation_type,link_method));",
        "CREATE INDEX IF NOT EXISTS ix_record_links_target ON record_links(to_record_id,link_status);",
        "CREATE TABLE IF NOT EXISTS analysis_inputs (analysis_run_id bigint NOT NULL REFERENCES analysis_runs(analysis_run_id),record_id bigint NOT NULL REFERENCES source_records(record_id),input_role text NOT NULL,PRIMARY KEY(analysis_run_id,record_id,input_role));",
        "CREATE TABLE IF NOT EXISTS analysis_outputs (analysis_run_id bigint NOT NULL REFERENCES analysis_runs(analysis_run_id),record_id bigint NOT NULL,output_role text NOT NULL,result_key text NOT NULL,PRIMARY KEY(analysis_run_id,result_key),UNIQUE(analysis_run_id,record_id,output_role),FOREIGN KEY(analysis_run_id,record_id) REFERENCES source_records(analysis_run_id,record_id));",
        "CREATE TABLE IF NOT EXISTS metric_definitions (",
        " metric_id bigserial PRIMARY KEY,registry_id bigint NOT NULL UNIQUE REFERENCES field_registry(registry_id),measurement_kind text NOT NULL,",
        " unit text,formula text,scoring_rubric text,methodology_status text NOT NULL DEFAULT 'open' CHECK(methodology_status IN ('open','approved','retired')),",
        " approved_at timestamptz,definition_version text NOT NULL DEFAULT '0.1');",
    ]

    # Registry rows and typed columns are produced from each exact source row.
    sql.append("CREATE OR REPLACE FUNCTION snapshot_source_section_row() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE source_policy text; old_payload jsonb; source_updated timestamptz; next_version integer; BEGIN IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Section rows are retained; mark the source record deleted instead'; END IF; IF to_jsonb(OLD)=to_jsonb(NEW) THEN RETURN NEW; END IF; SELECT update_policy,raw_payload,source_updated_at INTO source_policy,old_payload,source_updated FROM source_records WHERE record_id=OLD.record_id FOR UPDATE; IF source_policy='A2' THEN RAISE EXCEPTION 'A2 event rows are append-only'; END IF; SELECT COALESCE(MAX(version_no),0)+1 INTO next_version FROM source_record_versions WHERE record_id=OLD.record_id; INSERT INTO source_record_versions(record_id,version_no,source_updated_at,content_hash,raw_payload,normalized_snapshot) VALUES(OLD.record_id,next_version,source_updated,md5(COALESCE(old_payload::text,'') || to_jsonb(OLD)::text),COALESCE(old_payload,'{}'::jsonb),to_jsonb(OLD)); PERFORM set_config('avenue.skip_record_snapshot','on',true); UPDATE source_records SET ingested_at=now() WHERE record_id=OLD.record_id; PERFORM set_config('avenue.skip_record_snapshot','off',true); RETURN NEW; END; $$;")
    for section in sections:
        sid = section_ids[section]
        sql.append(f"INSERT INTO field_sections(section_id,source_name,section_name) VALUES ({sid},{sql_literal(by_section[section][0]['source'])},{sql_literal(section)}) ON CONFLICT(section_id) DO UPDATE SET source_name=EXCLUDED.source_name,section_name=EXCLUDED.section_name;")
    for row in rows:
        vals = [row["section_id"], row["source_field_number"], row["field_name"], row["retrieval_method"], row["storage_format"], row["requiredness"], row["update_policy"], row["source_status"], row["storage_table"]]
        sql.append("INSERT INTO field_registry(section_id,source_field_number,field_name,retrieval_method,storage_format,requiredness,update_policy,source_status,storage_table,physical_columns,is_identity_field) VALUES (" + ",".join(sql_literal(v) for v in vals) + f",{sql_json(row['physical_columns'])},{row['identity_required']}) ON CONFLICT(section_id,source_field_number) DO UPDATE SET field_name=EXCLUDED.field_name,retrieval_method=EXCLUDED.retrieval_method,storage_format=EXCLUDED.storage_format,requiredness=EXCLUDED.requiredness,update_policy=EXCLUDED.update_policy,source_status=EXCLUDED.source_status,storage_table=EXCLUDED.storage_table,physical_columns=EXCLUDED.physical_columns,is_identity_field=EXCLUDED.is_identity_field;")

    sql.append("INSERT INTO record_identity_fields(section_id,registry_id) SELECT section_id,registry_id FROM field_registry WHERE is_identity_field ON CONFLICT DO NOTHING;")

    for row in rows:
        if base_type(row["storage_format"]) == "numeric" and "numeric(14,2)" not in row["storage_format"]:
            sql.append(f"INSERT INTO metric_definitions(registry_id,measurement_kind,methodology_status) SELECT registry_id,{sql_literal(metric_kind(row['field_name']))},'open' FROM field_registry WHERE section_id={row['section_id']} AND source_field_number={sql_literal(row['source_field_number'])} ON CONFLICT(registry_id) DO NOTHING;")

    for section in sections:
        sid = section_ids[section]
        table = f"src_{sid:02d}_{slug(section)}"
        cols = [f" record_id bigint NOT NULL", f" section_id integer NOT NULL DEFAULT {sid} CHECK(section_id={sid})"]
        checks = []
        mappings = [r for r in rows if r["section"] == section]
        for row in mappings:
            fmt = row["storage_format"]
            phys = row["physical_columns"]
            kind = base_type(fmt)
            if kind == "timestamp_date_pair":
                cols.extend([f" {phys['timestamp']} timestamptz", f" {phys['date']} date"])
                checks.append(f"CHECK ({phys['timestamp']} IS NULL OR {phys['date']} IS NULL)")
            elif "text; для справочника" in fmt:
                cols.extend([f" {phys['display_name']} text", f" {phys['reference_id']} text"])
            elif fmt.startswith("text; хранить оригинал"):
                cols.extend([f" {phys['original']} text", f" {phys['normalized']} text"])
            else:
                cols.append(f" {phys['value']} {kind}")
        cols.append(" PRIMARY KEY(record_id)")
        cols.append(" FOREIGN KEY(record_id,section_id) REFERENCES source_records(record_id,section_id) ON DELETE CASCADE")
        sql.append(f"CREATE TABLE IF NOT EXISTS {table} (\n" + ",\n".join(cols + checks) + "\n);")
        sql.append(f"COMMENT ON TABLE {table} IS {sql_literal(section)};")
        sql.append(f"DROP TRIGGER IF EXISTS trg_snapshot_row_change ON {table};")
        sql.append(f"CREATE TRIGGER trg_snapshot_row_change BEFORE UPDATE OR DELETE ON {table} FOR EACH ROW EXECUTE FUNCTION snapshot_source_section_row();")
        for row in mappings:
            for col in row["physical_columns"].values():
                sql.append(f"COMMENT ON COLUMN {table}.{col} IS {sql_literal(row['field_name']+' / '+row['storage_format'])};")
        identity_rows = [r for r in mappings if r["identity_required"] == "true"]
        if identity_rows:
            function = f"validate_identity_{sid:02d}"
            body = [f"CREATE OR REPLACE FUNCTION {function}() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE parent_row source_records%ROWTYPE; matched boolean := false; BEGIN SELECT * INTO parent_row FROM source_records WHERE record_id=NEW.record_id; IF parent_row.identity_origin='source' THEN"]
            for key_row in identity_rows:
                key_col = key_row["physical_columns"]["value"]
                body.append(f" IF parent_row.key_registry_id=(SELECT registry_id FROM field_registry WHERE section_id={sid} AND source_field_number={sql_literal(key_row['source_field_number'])}) THEN matched := true; IF NEW.{key_col} IS DISTINCT FROM parent_row.record_key THEN RAISE EXCEPTION 'Record key does not match required source ID field {key_row['field_name']}'; END IF; END IF;")
            body.append(" IF NOT matched THEN RAISE EXCEPTION 'Source record key field is not registered for this section'; END IF; END IF; RETURN NEW; END; $$;")
            sql.append(" ".join(body))
            sql.append(f"DROP TRIGGER IF EXISTS trg_validate_identity ON {table};")
            sql.append(f"CREATE TRIGGER trg_validate_identity BEFORE INSERT OR UPDATE ON {table} FOR EACH ROW EXECUTE FUNCTION {function}();")

    # Immutable snapshots preserve prior states; A2 rows cannot be edited or deleted.
    sql.extend([
        "CREATE OR REPLACE FUNCTION preserve_source_record_history() RETURNS trigger LANGUAGE plpgsql AS $$ DECLARE history_table text; snapshot jsonb; next_version integer; BEGIN IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Source records are retained; mark is_deleted instead'; END IF; IF OLD.update_policy='A2' THEN RAISE EXCEPTION 'A2 event records are append-only'; END IF; IF COALESCE(current_setting('avenue.skip_record_snapshot',true),'off')='on' THEN RETURN NEW; END IF; SELECT storage_table INTO history_table FROM field_registry WHERE section_id=OLD.section_id ORDER BY registry_id LIMIT 1; IF history_table IS NOT NULL THEN EXECUTE format('SELECT to_jsonb(t) FROM %I t WHERE record_id=$1',history_table) INTO snapshot USING OLD.record_id; END IF; SELECT COALESCE(MAX(version_no),0)+1 INTO next_version FROM source_record_versions WHERE record_id=OLD.record_id; INSERT INTO source_record_versions(record_id,version_no,source_updated_at,content_hash,raw_payload,normalized_snapshot) VALUES(OLD.record_id,next_version,OLD.source_updated_at,md5(OLD.raw_payload::text || COALESCE(snapshot::text,'')),OLD.raw_payload,COALESCE(snapshot,'{}'::jsonb)); RETURN NEW; END; $$;",
        "DROP TRIGGER IF EXISTS trg_source_record_history ON source_records;",
        "CREATE TRIGGER trg_source_record_history BEFORE UPDATE OR DELETE ON source_records FOR EACH ROW EXECUTE FUNCTION preserve_source_record_history();",
        "CREATE OR REPLACE FUNCTION prevent_version_mutation() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN RAISE EXCEPTION 'source_record_versions are append-only'; END; $$;",
        "DROP TRIGGER IF EXISTS trg_source_record_version_immutable ON source_record_versions;",
        "CREATE TRIGGER trg_source_record_version_immutable BEFORE UPDATE OR DELETE ON source_record_versions FOR EACH ROW EXECUTE FUNCTION prevent_version_mutation();",
        "INSERT INTO schema_migrations(version) VALUES ('001_initial_schema') ON CONFLICT DO NOTHING;",
    ])
    # Keep each file small enough for CI and managed database migration APIs.
    parts: list[list[str]] = []
    current: list[str] = []
    current_size = 0
    for statement in sql:
        statement_size = len((statement + "\n").encode("utf-8"))
        if current and current_size + statement_size > MAX_SQL_PART_BYTES:
            parts.append(current)
            current = []
            current_size = 0
        current.append(statement)
        current_size += statement_size
    if current:
        parts.append(current)

    for old_part in OUT_SQL_PARTS.glob("001_initial_schema_part_*.sql"):
        old_part.unlink()
    for index, statements in enumerate(parts, start=1):
        path = OUT_SQL_PARTS / f"001_initial_schema_part_{index:02}.sql"
        path.write_text("\n".join(statements) + "\n", encoding="utf-8")
    if OUT_SQL.exists():
        OUT_SQL.unlink()
    print(f"Generated {len(rows)} fields across {len(sections)} sections")
    print(f"CSV: {OUT_CSV.relative_to(ROOT)} ({OUT_CSV.stat().st_size} bytes)")
    print(f"SQL: {len(parts)} migration parts ({MAX_SQL_PART_BYTES} bytes maximum per file)")


if __name__ == "__main__":
    main()
