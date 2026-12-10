-- Preserve each nested OnlinePBX event as an independently queryable row.
CREATE TABLE IF NOT EXISTS public.onlinepbx_call_events (
    record_id bigint NOT NULL REFERENCES public.source_records(record_id) ON DELETE CASCADE,
    event_ordinal integer NOT NULL CHECK (event_ordinal > 0),
    event_uuid text,
    event_type text,
    employee_number text,
    event_timestamp timestamptz,
    answered_at timestamptz,
    ended_at timestamptz,
    raw_event jsonb NOT NULL,
    PRIMARY KEY (record_id, event_ordinal)
);

CREATE INDEX IF NOT EXISTS idx_onlinepbx_call_events_uuid
    ON public.onlinepbx_call_events (event_uuid)
    WHERE event_uuid IS NOT NULL;

CREATE INDEX IF NOT EXISTS idx_onlinepbx_call_events_employee_time
    ON public.onlinepbx_call_events (employee_number, event_timestamp)
    WHERE employee_number IS NOT NULL;

COMMENT ON TABLE public.onlinepbx_call_events IS
    'One row per nested OnlinePBX events[] item; preserves event order and employee-level timestamps.';
COMMENT ON COLUMN public.onlinepbx_call_events.event_ordinal IS
    '1-based position of the event in the original OnlinePBX events array.';
COMMENT ON COLUMN public.onlinepbx_call_events.raw_event IS
    'Unmodified original event object from the OnlinePBX API response.';
