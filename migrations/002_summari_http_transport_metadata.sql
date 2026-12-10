UPDATE field_registry
SET retrieval_method = replace(
    retrieval_method,
    'Summari: карточка обработанного звонка / API',
    'Summari: авторизованная HTML-карточка обработанного звонка через HTTP'
)
WHERE section_id = 26
  AND retrieval_method LIKE '%Summari: карточка обработанного звонка / API%';

INSERT INTO schema_migrations(version)
VALUES ('002_summari_http_transport_metadata')
ON CONFLICT DO NOTHING;
