create schema if not exists analytics;
revoke all on schema analytics from public, anon, authenticated;
grant usage on schema analytics to service_role;

create table if not exists analytics.sales_publication_state (
  state_id smallint primary key default 1 check (state_id = 1),
  published_version bigint not null default 0 check (published_version >= 0),
  status text not null default 'not_started'
    check (status in ('not_started', 'blocked_missing_history', 'ready', 'published_with_gaps')),
  history_start date,
  history_end date,
  source_event_count bigint not null default 0 check (source_event_count >= 0),
  last_successful_refresh_at timestamptz,
  updated_at timestamptz not null default now(),
  check ((history_start is null) = (history_end is null)),
  check (history_start is null or history_start <= history_end)
);

insert into analytics.sales_publication_state (state_id, status)
values (1, 'blocked_missing_history')
on conflict (state_id) do nothing;

create table if not exists analytics.fact_sales_events (
  sales_event_id bigint generated always as identity primary key,
  deal_id text not null,
  client_id text,
  event_type text not null check (event_type in ('created', 'booked', 'completed', 'won', 'lost', 'cancelled')),
  event_at timestamptz,
  event_date date not null,
  manager_id text,
  manager_name text,
  current_budget numeric(14,2),
  primary_service_id text,
  primary_service_name text,
  service_direction_id text,
  service_direction_name text,
  premises_type_id text,
  premises_type_name text,
  area_m2 numeric,
  source_id text,
  source_name text,
  sales_direction text check (sales_direction is null or sales_direction in ('inbound', 'outbound', 'unknown')),
  has_additional_services boolean,
  additional_services_count integer check (additional_services_count is null or additional_services_count >= 0),
  additional_services_amount numeric(14,2),
  is_inferred_event boolean not null default false,
  source_event_id text,
  deal_name text,
  current_stage_id text,
  current_stage_name text,
  deal_url text,
  data_quality_status text not null default 'unverified'
    check (data_quality_status in ('unverified', 'verified', 'incomplete_history', 'unresolved_manager', 'unresolved_services')),
  data_version bigint not null default 0,
  updated_at timestamptz not null default now(),
  unique (deal_id, event_type),
  unique (sales_event_id, deal_id),
  check (area_m2 is null or area_m2 >= 0),
  check (additional_services_amount is null or additional_services_amount >= 0),
  check (event_at is null or event_date = (event_at at time zone 'Europe/Samara')::date)
);

create table if not exists analytics.fact_sale_services (
  sales_event_id bigint not null,
  deal_id text not null,
  service_id text not null,
  service_name text,
  service_role text not null check (service_role in ('primary', 'additional')),
  quantity numeric check (quantity is null or quantity >= 0),
  service_amount numeric(14,2),
  amount_is_known boolean not null default false,
  primary key (sales_event_id, service_id, service_role),
  foreign key (sales_event_id, deal_id) references analytics.fact_sales_events(sales_event_id, deal_id) on delete cascade,
  check (service_amount is null or service_amount >= 0),
  check ((amount_is_known and service_amount is not null) or (not amount_is_known and service_amount is null))
);

create index if not exists fact_sale_services_service_event_idx
  on analytics.fact_sale_services (service_id, service_role, sales_event_id);

create table if not exists analytics.mart_sales_daily (
  report_date date not null,
  manager_id text,
  event_type text not null check (event_type in ('created', 'booked', 'completed', 'won', 'lost', 'cancelled')),
  primary_service_id text,
  source_id text,
  sales_direction text,
  deals_count bigint not null check (deals_count >= 0),
  budget_sum numeric(16,2),
  known_budget_count bigint not null check (known_budget_count >= 0),
  deals_with_addons bigint not null check (deals_with_addons >= 0),
  deals_with_known_services bigint not null check (deals_with_known_services >= 0),
  addons_count bigint check (addons_count is null or addons_count >= 0),
  addons_amount_sum numeric(16,2),
  known_addons_amount_count bigint not null check (known_addons_amount_count >= 0),
  budget_with_addons numeric(16,2),
  known_budget_with_addons_count bigint not null check (known_budget_with_addons_count >= 0),
  budget_without_addons numeric(16,2),
  known_budget_without_addons_count bigint not null check (known_budget_without_addons_count >= 0),
  area_sum numeric,
  known_area_count bigint not null check (known_area_count >= 0),
  comparable_area_sum numeric,
  comparable_budget_sum numeric(16,2),
  data_version bigint not null default 0,
  updated_at timestamptz not null default now(),
  unique nulls not distinct (report_date, manager_id, event_type, primary_service_id, source_id, sales_direction),
  check (sales_direction is null or sales_direction in ('inbound', 'outbound', 'unknown'))
);

create index if not exists fact_sales_event_type_date_idx
  on analytics.fact_sales_events (event_type, event_date);
create index if not exists fact_sales_manager_type_date_idx
  on analytics.fact_sales_events (manager_id, event_type, event_date);
create index if not exists fact_sales_service_type_date_idx
  on analytics.fact_sales_events (primary_service_id, event_type, event_date);
create index if not exists mart_sales_event_date_idx
  on analytics.mart_sales_daily (event_type, report_date);
create index if not exists mart_sales_manager_event_date_idx
  on analytics.mart_sales_daily (manager_id, event_type, report_date);

revoke all on all tables in schema analytics from public, anon, authenticated;
revoke all on all sequences in schema analytics from public, anon, authenticated;
grant select, insert, update, delete on all tables in schema analytics to service_role;
grant usage, select on all sequences in schema analytics to service_role;

alter default privileges in schema analytics revoke all on tables from public, anon, authenticated;
alter default privileges in schema analytics revoke all on sequences from public, anon, authenticated;
alter default privileges in schema analytics grant select, insert, update, delete on tables to service_role;
alter default privileges in schema analytics grant usage, select on sequences to service_role;

create or replace function analytics.get_sales_dashboard_v1(p_filters jsonb)
returns jsonb
language sql
stable
security invoker
set search_path = pg_catalog, analytics
as $$
with state as (
  select status, published_version, history_start, history_end, source_event_count,
         last_successful_refresh_at
  from analytics.sales_publication_state where state_id = 1
), filter_values as (
  select (p_filters->>'date_from')::date as date_from,
         (p_filters->>'date_to')::date as date_to,
         coalesce(p_filters->>'event_type', 'won') as event_type,
         p_filters->>'manager_id' as manager_id,
         p_filters->>'primary_service_id' as primary_service_id,
         p_filters->>'additional_service_id' as additional_service_id,
         p_filters->>'service_direction_id' as service_direction_id,
         p_filters->>'premises_type_id' as premises_type_id,
         p_filters->>'source_id' as source_id,
         p_filters->>'sales_direction' as sales_direction
), current_rows as (
  select e.* from analytics.fact_sales_events e cross join filter_values f
  where e.data_quality_status = 'verified' and e.is_inferred_event = false
    and e.event_type = f.event_type
    and e.event_date between f.date_from and f.date_to
    and (f.manager_id is null or e.manager_id = f.manager_id)
    and (f.primary_service_id is null or e.primary_service_id = f.primary_service_id)
    and (f.service_direction_id is null or e.service_direction_id = f.service_direction_id)
    and (f.premises_type_id is null or e.premises_type_id = f.premises_type_id)
    and (f.source_id is null or e.source_id = f.source_id)
    and (f.sales_direction is null or e.sales_direction = f.sales_direction)
    and (f.additional_service_id is null or exists (
      select 1 from analytics.fact_sale_services s
      where s.sales_event_id = e.sales_event_id and s.service_role = 'additional'
        and s.service_id = f.additional_service_id
    ))
), days as (
  select (date_to - date_from + 1)::integer day_count,
         (date_from - (date_to - date_from + 1))::date previous_from,
         (date_from - 1)::date previous_to
  from filter_values
), previous_rows as (
  select e.* from analytics.fact_sales_events e cross join filter_values f cross join days d
  where e.data_quality_status = 'verified' and e.is_inferred_event = false
    and e.event_type = f.event_type
    and e.event_date between d.previous_from and d.previous_to
    and (f.manager_id is null or e.manager_id = f.manager_id)
    and (f.primary_service_id is null or e.primary_service_id = f.primary_service_id)
    and (f.service_direction_id is null or e.service_direction_id = f.service_direction_id)
    and (f.premises_type_id is null or e.premises_type_id = f.premises_type_id)
    and (f.source_id is null or e.source_id = f.source_id)
    and (f.sales_direction is null or e.sales_direction = f.sales_direction)
    and (f.additional_service_id is null or exists (
      select 1 from analytics.fact_sale_services s
      where s.sales_event_id = e.sales_event_id and s.service_role = 'additional'
        and s.service_id = f.additional_service_id
    ))
), current_metrics as (
  select count(*)::bigint as deals_count,
         sum(current_budget) as budget_sum,
         count(current_budget)::bigint as known_budget_count,
         avg(current_budget) as average_check,
         count(*) filter (where has_additional_services is true)::bigint as deals_with_addons,
         count(*) filter (where has_additional_services is not null)::bigint as deals_with_known_services,
         sum(additional_services_count)::bigint as addons_count,
         sum(additional_services_amount) as addons_amount_sum,
         count(additional_services_amount)::bigint as known_addons_amount_count,
         sum(current_budget) filter (where has_additional_services is true) as budget_with_addons,
         count(current_budget) filter (where has_additional_services is true)::bigint as known_budget_with_addons_count,
         sum(current_budget) filter (where has_additional_services is false) as budget_without_addons,
         count(current_budget) filter (where has_additional_services is false)::bigint as known_budget_without_addons_count,
         sum(area_m2) as area_sum,
         count(area_m2)::bigint as known_area_count,
         sum(area_m2) filter (where area_m2 > 0 and current_budget is not null and primary_service_id is not null) as comparable_area_sum,
         sum(current_budget) filter (where area_m2 > 0 and current_budget is not null and primary_service_id is not null) as comparable_budget_sum
  from current_rows
), previous_metrics as (
  select count(*)::bigint as deals_count,
         sum(current_budget) as budget_sum,
         count(current_budget)::bigint as known_budget_count,
         avg(current_budget) as average_check
  from previous_rows
), event_rollup as (
  select e.event_type,
         count(*)::bigint deals_count,
         sum(current_budget) budget_sum,
         count(current_budget)::bigint known_budget_count
  from analytics.fact_sales_events e cross join filter_values f
  where e.data_quality_status = 'verified' and e.is_inferred_event = false
    and e.event_date between f.date_from and f.date_to
    and (f.event_type is null or e.event_type = f.event_type)
    and (f.manager_id is null or e.manager_id = f.manager_id)
    and (f.primary_service_id is null or e.primary_service_id = f.primary_service_id)
    and (f.service_direction_id is null or e.service_direction_id = f.service_direction_id)
    and (f.premises_type_id is null or e.premises_type_id = f.premises_type_id)
    and (f.source_id is null or e.source_id = f.source_id)
    and (f.sales_direction is null or e.sales_direction = f.sales_direction)
    and (f.additional_service_id is null or exists (
      select 1 from analytics.fact_sale_services s where s.sales_event_id=e.sales_event_id
        and s.service_role='additional' and s.service_id=f.additional_service_id
    ))
  group by e.event_type
), daily_rollup as (
  select event_date, count(*)::bigint deals_count, sum(current_budget) budget_sum
  from current_rows group by event_date order by event_date
), service_rollup as (
  select s.service_id, max(s.service_name) service_name, count(distinct e.deal_id)::bigint deals_count,
         sum(e.current_budget) budget_sum, count(e.current_budget)::bigint known_budget_count
  from current_rows e join analytics.fact_sale_services s
    on s.sales_event_id=e.sales_event_id and s.service_role='primary'
  group by s.service_id
), addon_rollup as (
  select s.service_id, max(s.service_name) service_name, count(distinct e.deal_id)::bigint deals_count,
         sum(s.quantity) quantity_sum
  from current_rows e join analytics.fact_sale_services s
    on s.sales_event_id=e.sales_event_id and s.service_role='additional'
  group by s.service_id
), manager_rollup as (
  select manager_id, max(manager_name) manager_name, count(*)::bigint deals_count,
         sum(current_budget) budget_sum, count(current_budget)::bigint known_budget_count,
         count(*) filter (where has_additional_services is true)::bigint deals_with_addons,
         count(*) filter (where has_additional_services is not null)::bigint deals_with_known_services
  from current_rows group by manager_id
), assembled as (
  select jsonb_build_object(
    'status', st.status,
    'published_version', st.published_version,
    'last_successful_refresh_at', st.last_successful_refresh_at,
    'history_start', st.history_start,
    'history_end', st.history_end,
    'source_event_count', st.source_event_count,
    'filters', jsonb_build_object('date_from', f.date_from, 'date_to', f.date_to,
      'event_type', f.event_type, 'previous_from', d.previous_from, 'previous_to', d.previous_to),
    'metrics_available', st.status in ('ready','published_with_gaps') and st.history_start <= f.date_from and st.history_end >= f.date_to,
    'comparison_available', st.status in ('ready','published_with_gaps') and st.history_start <= d.previous_from and st.history_end >= d.previous_to,
    'metrics', case when st.status not in ('ready','published_with_gaps') or st.history_start > f.date_from or st.history_end < f.date_to then null else jsonb_build_object(
      'deals_count', cm.deals_count,
      'budget_sum', cm.budget_sum,
      'known_budget_count', cm.known_budget_count,
      'average_check', cm.average_check,
      'deals_with_addons', cm.deals_with_addons,
      'deals_with_known_services', cm.deals_with_known_services,
      'addons_count', cm.addons_count,
      'addons_amount_sum', case when cm.deals_with_addons > 0 and cm.known_addons_amount_count = cm.deals_with_addons then cm.addons_amount_sum end,
      'addons_amount_available', cm.deals_with_addons > 0 and cm.known_addons_amount_count = cm.deals_with_addons,
      'addons_revenue_share_pct', case when cm.deals_with_addons > 0 and cm.known_addons_amount_count = cm.deals_with_addons then (cm.addons_amount_sum / nullif(cm.budget_sum,0)) * 100 end,
      'share_deals_with_addons', cm.deals_with_addons::numeric / nullif(cm.deals_with_known_services,0),
      'average_check_with_addons', cm.budget_with_addons / nullif(cm.known_budget_with_addons_count,0),
      'average_check_without_addons', cm.budget_without_addons / nullif(cm.known_budget_without_addons_count,0),
      'average_check_delta', cm.budget_with_addons / nullif(cm.known_budget_with_addons_count,0)
        - cm.budget_without_addons / nullif(cm.known_budget_without_addons_count,0),
      'area_sum', cm.area_sum,
      'average_area', cm.area_sum / nullif(cm.known_area_count,0),
      'price_per_m2', case when f.primary_service_id is not null then cm.comparable_budget_sum / nullif(cm.comparable_area_sum,0) end,
      'average_daily_sales', cm.budget_sum / nullif(d.day_count,0),
      'previous_deals_count', case when st.history_start <= d.previous_from and st.history_end >= d.previous_to then pm.deals_count end,
      'previous_budget_sum', case when st.history_start <= d.previous_from and st.history_end >= d.previous_to then pm.budget_sum end,
      'previous_average_check', case when st.history_start <= d.previous_from and st.history_end >= d.previous_to then pm.average_check end,
      'change_budget', case when st.history_start <= d.previous_from and st.history_end >= d.previous_to then cm.budget_sum - pm.budget_sum end,
      'change_budget_pct', case when st.history_start <= d.previous_from and st.history_end >= d.previous_to then (cm.budget_sum / nullif(pm.budget_sum,0) - 1) * 100 end,
      'change_average_check_pct', case when st.history_start <= d.previous_from and st.history_end >= d.previous_to then (cm.average_check / nullif(pm.average_check,0) - 1) * 100 end,
      'change_deals_count_pct', case when st.history_start <= d.previous_from and st.history_end >= d.previous_to then (cm.deals_count::numeric / nullif(pm.deals_count,0) - 1) * 100 end
    ) end,
    'events', coalesce((select jsonb_agg(to_jsonb(er) order by er.event_type) from event_rollup er),'[]'::jsonb),
    'daily', coalesce((select jsonb_agg(to_jsonb(dr) order by dr.event_date) from daily_rollup dr),'[]'::jsonb),
    'services', coalesce((select jsonb_agg(to_jsonb(sr) order by sr.service_id) from service_rollup sr),'[]'::jsonb),
    'additional_services', coalesce((select jsonb_agg(to_jsonb(ar) order by ar.service_id) from addon_rollup ar),'[]'::jsonb),
    'managers', coalesce((select jsonb_agg(to_jsonb(mr) order by mr.manager_name nulls last, mr.manager_id) from manager_rollup mr),'[]'::jsonb),
    'filter_options', jsonb_build_object(
      'managers', coalesce((select jsonb_agg(jsonb_build_object('id', x.manager_id, 'label', coalesce(x.manager_name,x.manager_id)) order by x.manager_name nulls last, x.manager_id) from (select distinct manager_id, manager_name from analytics.fact_sales_events where data_quality_status='verified' and is_inferred_event=false and manager_id is not null) x),'[]'::jsonb),
      'primary_services', coalesce((select jsonb_agg(jsonb_build_object('id', x.primary_service_id, 'label', coalesce(x.primary_service_name,x.primary_service_id)) order by x.primary_service_name nulls last, x.primary_service_id) from (select distinct primary_service_id, primary_service_name from analytics.fact_sales_events where data_quality_status='verified' and is_inferred_event=false and primary_service_id is not null) x),'[]'::jsonb),
      'additional_services', coalesce((select jsonb_agg(jsonb_build_object('id', x.service_id, 'label', coalesce(x.service_name,x.service_id)) order by x.service_name nulls last, x.service_id) from (select distinct service_id, service_name from analytics.fact_sale_services where service_role='additional') x),'[]'::jsonb),
      'service_directions', coalesce((select jsonb_agg(jsonb_build_object('id', x.service_direction_id, 'label', coalesce(x.service_direction_name,x.service_direction_id)) order by x.service_direction_name nulls last, x.service_direction_id) from (select distinct service_direction_id, service_direction_name from analytics.fact_sales_events where data_quality_status='verified' and service_direction_id is not null) x),'[]'::jsonb),
      'premises_types', coalesce((select jsonb_agg(jsonb_build_object('id', x.premises_type_id, 'label', coalesce(x.premises_type_name,x.premises_type_id)) order by x.premises_type_name nulls last, x.premises_type_id) from (select distinct premises_type_id, premises_type_name from analytics.fact_sales_events where data_quality_status='verified' and premises_type_id is not null) x),'[]'::jsonb),
      'sources', coalesce((select jsonb_agg(jsonb_build_object('id', x.source_id, 'label', coalesce(x.source_name,x.source_id)) order by x.source_name nulls last, x.source_id) from (select distinct source_id, source_name from analytics.fact_sales_events where data_quality_status='verified' and source_id is not null) x),'[]'::jsonb),
      'sales_directions', '[{"id":"inbound","label":"Входящая"},{"id":"outbound","label":"Исходящая"},{"id":"unknown","label":"Не определено"}]'::jsonb,
      'event_types', '[{"id":"created","label":"Новая сделка"},{"id":"booked","label":"Записан на уборку"},{"id":"completed","label":"Уборка состоялась"},{"id":"won","label":"Успешно реализовано"},{"id":"lost","label":"Проигранная сделка"},{"id":"cancelled","label":"Отменённая уборка"}]'::jsonb
    )
  ) payload
  from state st cross join filter_values f cross join days d
  cross join current_metrics cm cross join previous_metrics pm
)
select payload from assembled;
$$;

revoke all on function analytics.get_sales_dashboard_v1(jsonb) from public, anon, authenticated;
grant execute on function analytics.get_sales_dashboard_v1(jsonb) to service_role;

create or replace function analytics.get_sales_deals_v1(p_filters jsonb, p_limit integer default 50, p_offset integer default 0)
returns table (
  total_count bigint,
  deal_id text,
  deal_name text,
  event_at timestamptz,
  event_date date,
  manager_id text,
  manager_name text,
  current_budget numeric(14,2),
  primary_service_id text,
  primary_service_name text,
  additional_service_names text[],
  current_stage_id text,
  current_stage_name text,
  source_event_id text,
  deal_url text
)
language sql
stable
security invoker
set search_path = pg_catalog, analytics
as $$
  select count(*) over (), e.deal_id, e.deal_name, e.event_at, e.event_date, e.manager_id, e.manager_name,
         e.current_budget, e.primary_service_id, e.primary_service_name,
         array(select coalesce(s.service_name,s.service_id) from analytics.fact_sale_services s
               where s.sales_event_id=e.sales_event_id and s.service_role='additional' order by s.service_id),
         e.current_stage_id, e.current_stage_name, e.source_event_id,
         coalesce(e.deal_url, 'https://avenue1.amocrm.ru/leads/detail/' || e.deal_id)
  from analytics.fact_sales_events e
  where e.data_quality_status='verified' and e.is_inferred_event=false
    and e.event_date between (p_filters->>'date_from')::date and (p_filters->>'date_to')::date
    and e.event_type=coalesce(p_filters->>'event_type','won')
    and (p_filters->>'manager_id' is null or e.manager_id=p_filters->>'manager_id')
    and (p_filters->>'primary_service_id' is null or e.primary_service_id=p_filters->>'primary_service_id')
    and (p_filters->>'service_direction_id' is null or e.service_direction_id=p_filters->>'service_direction_id')
    and (p_filters->>'premises_type_id' is null or e.premises_type_id=p_filters->>'premises_type_id')
    and (p_filters->>'source_id' is null or e.source_id=p_filters->>'source_id')
    and (p_filters->>'sales_direction' is null or e.sales_direction=p_filters->>'sales_direction')
    and (p_filters->>'additional_service_id' is null or exists (
      select 1 from analytics.fact_sale_services s where s.sales_event_id=e.sales_event_id
       and s.service_role='additional' and s.service_id=p_filters->>'additional_service_id'
    ))
  order by e.event_at desc, e.deal_id
  limit least(greatest(p_limit,1),100) offset greatest(p_offset,0)
$$;

revoke all on function analytics.get_sales_deals_v1(jsonb,integer,integer) from public, anon, authenticated;
grant execute on function analytics.get_sales_deals_v1(jsonb,integer,integer) to service_role;

create or replace function analytics.refresh_sales_daily(p_date_from date, p_date_to date)
returns bigint
language plpgsql
security invoker
set search_path = pg_catalog, analytics
as $$
declare
  refreshed_rows bigint;
begin
  if p_date_from is null or p_date_to is null or p_date_from > p_date_to then
    raise exception 'Invalid sales refresh date range';
  end if;

  delete from analytics.mart_sales_daily
   where report_date between p_date_from and p_date_to;

  insert into analytics.mart_sales_daily (
    report_date, manager_id, event_type, primary_service_id, source_id, sales_direction,
    deals_count, budget_sum, known_budget_count, deals_with_addons, deals_with_known_services,
    addons_count, addons_amount_sum, known_addons_amount_count, budget_with_addons,
    known_budget_with_addons_count, budget_without_addons, known_budget_without_addons_count,
    area_sum, known_area_count, comparable_area_sum, comparable_budget_sum, data_version, updated_at
  )
  select e.event_date, e.manager_id, e.event_type, e.primary_service_id, e.source_id, e.sales_direction,
         count(*)::bigint, sum(e.current_budget), count(e.current_budget)::bigint,
         count(*) filter (where e.has_additional_services is true)::bigint,
         count(*) filter (where e.has_additional_services is not null)::bigint,
         sum(e.additional_services_count)::bigint, sum(e.additional_services_amount),
         count(e.additional_services_amount)::bigint,
         sum(e.current_budget) filter (where e.has_additional_services is true),
         count(e.current_budget) filter (where e.has_additional_services is true)::bigint,
         sum(e.current_budget) filter (where e.has_additional_services is false),
         count(e.current_budget) filter (where e.has_additional_services is false)::bigint,
         sum(e.area_m2), count(e.area_m2)::bigint,
         sum(e.area_m2) filter (where e.area_m2 > 0 and e.current_budget is not null and e.primary_service_id is not null),
         sum(e.current_budget) filter (where e.area_m2 > 0 and e.current_budget is not null and e.primary_service_id is not null),
         (select published_version + 1 from analytics.sales_publication_state where state_id=1), now()
  from analytics.fact_sales_events e
  where e.event_date between p_date_from and p_date_to and e.data_quality_status='verified' and e.is_inferred_event=false
  group by e.event_date, e.manager_id, e.event_type, e.primary_service_id, e.source_id, e.sales_direction;

  get diagnostics refreshed_rows = row_count;
  return refreshed_rows;
end;
$$;

revoke all on function analytics.refresh_sales_daily(date,date) from public, anon, authenticated;
grant execute on function analytics.refresh_sales_daily(date,date) to service_role;

create or replace function analytics.publish_sales_v1(
  p_history_start date,
  p_history_end date,
  p_source_event_count bigint,
  p_has_history_gaps boolean default false
)
returns bigint
language plpgsql
security invoker
set search_path = pg_catalog, analytics
as $$
declare
  next_version bigint;
begin
  if p_history_start is null or p_history_end is null or p_history_start > p_history_end then
    raise exception 'A valid history coverage range is required';
  end if;
  if p_source_event_count is null or p_source_event_count <= 0 then
    raise exception 'Cannot publish without source event history';
  end if;
  if exists (select 1 from analytics.fact_sales_events where data_quality_status='unverified') then
    raise exception 'Resolve unverified sales facts before publication';
  end if;
  if exists (select 1 from analytics.fact_sales_events where data_quality_status in ('incomplete_history','unresolved_manager','unresolved_services'))
     and not p_has_history_gaps then
    raise exception 'Declare known data gaps before publication';
  end if;

  update analytics.sales_publication_state
     set published_version = published_version + 1,
         status = case when p_has_history_gaps then 'published_with_gaps' else 'ready' end,
         history_start = p_history_start,
         history_end = p_history_end,
         source_event_count = p_source_event_count,
         last_successful_refresh_at = now(),
         updated_at = now()
   where state_id = 1
   returning published_version into next_version;
  return next_version;
end;
$$;

revoke all on function analytics.publish_sales_v1(date,date,bigint,boolean) from public, anon, authenticated;
grant execute on function analytics.publish_sales_v1(date,date,bigint,boolean) to service_role;
