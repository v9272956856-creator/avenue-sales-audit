UPDATE public.src_26_summari_1_poluchaem_neposredstvenno_iz_sum AS c
SET f_005_call_at_date = (c.f_005_call_at_at AT TIME ZONE 'Europe/Samara')::date
FROM public.source_records AS source
WHERE source.record_id = c.record_id
  AND source.section_id = 26
  AND source.record_kind = 'summari_processed_call'
  AND c.f_005_call_at_at IS NOT NULL
  AND c.f_005_call_at_date IS DISTINCT FROM
      (c.f_005_call_at_at AT TIME ZONE 'Europe/Samara')::date;

INSERT INTO public.schema_migrations(version)
VALUES ('003_summari_call_date_backfill')
ON CONFLICT DO NOTHING;
