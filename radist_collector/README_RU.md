# Сборщик Radist.Online API v2

Read-only сборщик для разделов 17–19 реестра: сообщения, контакты, авторы. Исходный JSON каждого объекта записывается в `source_records.raw_payload`; выбранные поля дополнительно раскладываются в типизированные таблицы, найденные через `field_registry`. Ключи записи — исходные Radist IDs, повторный прогон безопасен.

## Архитектура сбора

1. Список источников чатов: `GET /companies/{company_id}/messaging/chats/sources/`; по названию источника определяются ID трёх разрешённых каналов.
2. Список чатов с контактами: `GET /companies/{company_id}/messaging/chats/with_contacts/`, отфильтрованный по `connection_ids`, все страницы по `cursor`.
3. Полный список контактов: `GET /companies/{company_id}/contacts/`, все страницы по `cursor`.
4. История каждого разрешённого чата: `GET /companies/{company_id}/messaging/messages/?chat_id=...`, от новых к старым, страницы через `until`. Сбор останавливается на дате начала включительно, так как Radist отдаёт сообщения от новых к старым.
5. Первый запуск `--mode full` проходит историю целиком. Повторные `--mode incremental` используют обратный порядок Radist и останавливаются на первом уже сохранённом сообщении чата.
6. Лимиты API соблюдаются: до 5 обычных запросов/с и 1 тяжёлого запроса/с; при 429/5xx применяется ограниченный exponential backoff.

## Ограничение по каналам

В таблицу попадают чаты только каналов `MAX Avenue Fiziki`, `MAX Rassylki` и `TG Avenue` (сравнение названий без учёта регистра и лишних пробелов). Сообщения собираются только из этих чатов; контакты — только связанные с ними, авторы — только из их сообщений. Остальные каналы компании исключаются.

Сообщения при полном сборе включаются с 1 января 2026 года: `python -m radist_collector --mode full --start-date 2026-01-01`. Дата начала включается. Дата начала включается. Поле `created_at`, отсутствующее или нераспознаваемое в источнике, сохраняется и отдельно учитывается в `messages_without_timestamp`.

Для получения сообщений в реальном времени Radist рекомендует подписку на webhooks `messages.create` и `messages.delivery.*`; REST-сверка нужна для первоначального архива и восстановления пропусков. Этот пакет пока реализует REST-получение, workflow не создаёт и не меняет подписки Radist.

## Секреты

GitHub Actions secrets: `RADIST_API_KEY`, `RADIST_COMPANY_ID` и `DATABASE_URL` либо `DATABASE_SESSION_POOLER`. API-ключ должен иметь scope `messaging`. Опционально задаётся `RADIST_API_BASE_URL`.

## Запуск

```bash
python -m radist_collector --mode full --start-date 2026-01-01
python -m radist_collector --mode incremental --start-date 2026-01-01
```

Локальные проверки:

```bash
python -m unittest discover -s radist_collector/tests -v
```

Коллектор не создаёт чаты и не вызывает POST/PUT/PATCH/DELETE на стороне Radist.
