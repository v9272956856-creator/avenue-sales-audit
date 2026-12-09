CREATE SCHEMA IF NOT EXISTS amocrm_raw;

CREATE TABLE IF NOT EXISTS amocrm_raw.records (
    entity_type text NOT NULL,
    external_id text NOT NULL,
    source_updated_at timestamptz,
    raw jsonb NOT NULL,
    ingested_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (entity_type, external_id)
);
CREATE INDEX IF NOT EXISTS records_updated_idx
    ON amocrm_raw.records (entity_type, source_updated_at);

CREATE TABLE IF NOT EXISTS amocrm_raw.sync_state (
    entity_type text PRIMARY KEY,
    last_success_at timestamptz NOT NULL,
    max_source_timestamp bigint,
    complete boolean NOT NULL DEFAULT false,
    rows_seen bigint NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS amocrm_raw.sync_runs (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    started_at timestamptz NOT NULL DEFAULT now(),
    finished_at timestamptz,
    mode text NOT NULL,
    status text NOT NULL,
    records_seen bigint NOT NULL DEFAULT 0,
    details jsonb NOT NULL DEFAULT '{}'::jsonb
);
