# Avenue Sales Audit

Проект для сбора исходных данных из amoCRM в отдельную схему PostgreSQL. Парсер находится в папке `amocrm_collector`; описание его работы и ограничений — в [инструкции на русском](amocrm_collector/README_RU.md).

## Первый запуск

1. Скачайте или клонируйте репозиторий.
2. Создайте файл настроек командой: `cp amocrm_collector/.env.example amocrm_collector/.env` (в Windows PowerShell: `Copy-Item amocrm_collector/.env.example amocrm_collector/.env`).
3. Откройте `amocrm_collector/.env` и заполните `AMOCRM_BASE_URL`, `AMOCRM_ACCESS_TOKEN` и `DATABASE_URL`. Для `DATABASE_URL` используйте строку подключения PostgreSQL нового проекта Supabase. Не публикуйте заполненный `.env` в GitHub.
4. В терминале из корня репозитория выполните одну команду:

```bash
python -m pip install -r amocrm_collector/requirements.txt && python -m amocrm_collector
```

Первый успешный запуск загружает полные исходные данные. Сборщик сам создаёт изолированную схему `amocrm_raw`; после первого успешного полного прохода обычный запуск работает инкрементально.
