"use client";

import { FormEvent, useEffect, useMemo, useState } from "react";

type Row = Record<string, unknown>;
type Choice = { id: string; label: string };
type DashboardData = {
  status: string;
  published_version: number;
  last_successful_refresh_at: string | null;
  history_start: string | null;
  history_end: string | null;
  source_event_count: number;
  metrics_available: boolean;
  filters: Record<string, string>;
  metrics: Record<string, number | null> | null;
  events: Row[];
  daily: Row[];
  services: Row[];
  additional_services: Row[];
  managers: Row[];
  filter_options: {
    managers: Choice[]; primary_services: Choice[]; additional_services: Choice[];
    service_directions: Choice[]; premises_types: Choice[]; sources: Choice[];
    sales_directions: Choice[]; event_types: Choice[];
  };
};

const todayInSamara = () => new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Samara", year: "numeric", month: "2-digit", day: "2-digit" }).format(new Date());
const startDate = () => { const d = new Date(`${todayInSamara()}T00:00:00Z`); d.setUTCDate(d.getUTCDate() - 29); return d.toISOString().slice(0, 10); };
const rub = (value: unknown) => typeof value === "number" ? new Intl.NumberFormat("ru-RU", { style: "currency", currency: "RUB", maximumFractionDigits: 0 }).format(value) : "—";
const number = (value: unknown) => typeof value === "number" ? new Intl.NumberFormat("ru-RU", { maximumFractionDigits: 1 }).format(value) : "—";
const percent = (value: unknown) => typeof value === "number" ? `${new Intl.NumberFormat("ru-RU", { maximumFractionDigits: 1 }).format(value)}%` : "—";
const displayDate = (value: unknown) => typeof value === "string" ? new Intl.DateTimeFormat("ru-RU", { timeZone: "Europe/Samara", day: "2-digit", month: "short" }).format(new Date(value)) : "";

function metricLabel(id: string) {
  return ({
    deals_count: "Количество продаж",
    budget_sum: "Объём продаж",
    average_check: "Средний чек",
    deals_with_addons: "Сделки с допуслугами",
    share_deals_with_addons: "Доля сделок с допуслугами",
    average_daily_sales: "Среднедневной объём",
  } as Record<string, string>)[id] || id;
}

export default function Dashboard() {
  const [filters, setFilters] = useState({ date_from: startDate(), date_to: todayInSamara(), event_type: "won", manager_id: "", primary_service_id: "", additional_service_id: "", service_direction_id: "", premises_type_id: "", source_id: "", sales_direction: "" });
  const [data, setData] = useState<DashboardData | null>(null);
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(true);
  const [detailOpen, setDetailOpen] = useState(false);
  const [detailRows, setDetailRows] = useState<Row[]>([]);
  const [detailCount, setDetailCount] = useState(0);

  const query = useMemo(() => new URLSearchParams(Object.entries(filters).filter(([, v]) => v !== "")).toString(), [filters]);
  async function load() {
    setLoading(true); setError("");
    try {
      const response = await fetch(`/api/dashboard?${query}`, { cache: "no-store" });
      if (response.status === 401) { window.location.assign("/login"); return; }
      const payload = await response.json();
      if (!response.ok) throw new Error(payload.error || "Ошибка запроса");
      setData(payload);
    } catch (e) { setError(e instanceof Error ? e.message : "Ошибка запроса"); }
    finally { setLoading(false); }
  }

  useEffect(() => { void load(); }, [query]);

  async function openDetails() {
    const response = await fetch(`/api/details?${query}`, { cache: "no-store" });
    if (!response.ok) { setError("Не удалось загрузить список сделок"); return; }
    const payload = await response.json();
    setDetailRows(payload.rows || []); setDetailCount(payload.total_count || 0); setDetailOpen(true);
  }

  function apply(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    const form = new FormData(event.currentTarget);
    setFilters(Object.fromEntries(Object.keys(filters).map((key) => [key, String(form.get(key) || "")])) as typeof filters);
  }
  function reset() {
    setFilters({ date_from: startDate(), date_to: todayInSamara(), event_type: "won", manager_id: "", primary_service_id: "", additional_service_id: "", service_direction_id: "", premises_type_id: "", source_id: "", sales_direction: "" });
  }

  const metrics = data?.metrics;
  const cards = [
    ["budget_sum", "money"], ["deals_count", "number"], ["average_check", "money"],
    ["deals_with_addons", "number"], ["share_deals_with_addons", "percent"], ["average_daily_sales", "money"],
  ] as const;
  const optionList = (key: keyof DashboardData["filter_options"]) => data?.filter_options?.[key] || [];
  const barRows = data?.daily || [];
  const maxDay = Math.max(0, ...barRows.map((r) => typeof r.budget_sum === "number" ? r.budget_sum : 0));

  return <main className="mx-auto max-w-[1440px] space-y-6 px-5 py-8 md:px-8">
    <header className="flex flex-wrap items-end justify-between gap-3">
      <div><p className="text-xs font-semibold tracking-[0.18em] text-sky-700">AVENUE SALES AUDIT</p><h1 className="mt-1 text-3xl font-semibold tracking-tight">Продажи</h1><p className="muted mt-1 text-sm">Успешно реализованные сделки · Europe/Samara</p></div>
      <div className="text-right text-xs muted"><div>Обновлено: {data?.last_successful_refresh_at ? new Date(data.last_successful_refresh_at).toLocaleString("ru-RU", { timeZone: "Europe/Samara" }) : "нет подтверждённой публикации"}</div><div className="mt-1">Версия данных: {data?.published_version ?? "—"}</div></div>
    </header>

    <form key={query} onSubmit={apply} className="card grid grid-cols-1 gap-3 p-4 sm:grid-cols-2 lg:grid-cols-5">
      <label className="text-xs font-medium text-slate-600">С даты<input className="control mt-1 w-full text-sm" type="date" name="date_from" defaultValue={filters.date_from} /></label>
      <label className="text-xs font-medium text-slate-600">По дату<input className="control mt-1 w-full text-sm" type="date" name="date_to" defaultValue={filters.date_to} /></label>
      <label className="text-xs font-medium text-slate-600">Событие<select className="control mt-1 w-full text-sm" name="event_type" defaultValue={filters.event_type}>{optionList("event_types").map((choice)=><option key={choice.id} value={choice.id}>{choice.label}</option>)}</select></label>
      <Filter label="Менеджер" name="manager_id" values={optionList("managers")} selected={filters.manager_id} />
      <Filter label="Основная услуга" name="primary_service_id" values={optionList("primary_services")} selected={filters.primary_service_id} />
      <Filter label="Дополнительная услуга" name="additional_service_id" values={optionList("additional_services")} selected={filters.additional_service_id} />
      <Filter label="Направление услуг" name="service_direction_id" values={optionList("service_directions")} selected={filters.service_direction_id} />
      <Filter label="Тип помещения" name="premises_type_id" values={optionList("premises_types")} selected={filters.premises_type_id} />
      <Filter label="Источник клиента" name="source_id" values={optionList("sources")} selected={filters.source_id} />
      <Filter label="Входящая / исходящая" name="sales_direction" values={optionList("sales_directions")} selected={filters.sales_direction} />
      <div className="flex items-end gap-2 sm:col-span-2 lg:col-span-5"><button className="rounded-lg bg-sky-600 px-4 py-2 text-sm font-medium text-white">Применить</button><button type="button" onClick={reset} className="control text-sm">Сбросить фильтры</button></div>
    </form>

    {error && <div role="alert" className="rounded-xl border border-red-200 bg-red-50 p-4 text-sm text-red-800">{error}</div>}
    {data && data.status !== "ready" && data.status !== "published_with_gaps" && <div className="rounded-xl border border-amber-200 bg-amber-50 p-4 text-sm text-amber-950"><strong>Показатели пока недоступны.</strong> История переходов этапов не загружена или её полнота не подтверждена. Сделки не подменяются нулевыми продажами. Записей источника событий: {number(data.source_event_count)}.</div>}
    {data && (data.status === "ready" || data.status === "published_with_gaps") && !data.metrics_available && <div className="rounded-xl border border-amber-200 bg-amber-50 p-4 text-sm text-amber-950"><strong>Период не покрыт подтверждённой историей.</strong> Показатели за него скрыты до публикации полного диапазона.</div>}
    {data?.status === "published_with_gaps" && <div className="rounded-xl border border-amber-200 bg-amber-50 p-4 text-sm text-amber-950"><strong>Данные опубликованы с ограничениями истории.</strong> Сверяйте отмеченные границы периода перед сравнением.</div>}

    <section className="grid grid-cols-1 gap-3 sm:grid-cols-2 xl:grid-cols-3">
      {cards.map(([id, kind]) => <button key={id} onClick={openDetails} className="card min-h-32 p-5 text-left transition hover:border-sky-300">
        <p className="muted text-sm">{metricLabel(id)}</p><p className="mt-3 text-3xl font-semibold tracking-tight">{loading ? "…" : !metrics ? "—" : kind === "money" ? rub(metrics[id]) : kind === "percent" ? percent(metrics[id]) : number(metrics[id])}</p>
        {id === "budget_sum" && metrics && <p className="mt-2 text-xs text-slate-500">Изменение: {rub(metrics.change_budget)} · {percent(metrics.change_budget_pct)}</p>}
        {id === "deals_count" && metrics && <p className="mt-2 text-xs text-slate-500">Изменение количества: {percent(metrics.change_deals_count_pct)}</p>}
        {id === "average_check" && metrics && <p className="mt-2 text-xs text-slate-500">Изменение среднего чека: {percent(metrics.change_average_check_pct)}</p>}
      </button>)}
    </section>

    <section className="grid gap-4 xl:grid-cols-[1.5fr_1fr]">
      <div className="card p-5"><div className="flex items-center justify-between"><div><h2 className="font-semibold">Динамика продаж</h2><p className="muted mt-1 text-xs">Текущий период · сумма текущих бюджетов</p></div><span className="text-xs text-slate-500">Сравнение: {rub(metrics?.previous_budget_sum)}</span></div>
        {barRows.length ? <div className="mt-5 flex h-48 items-end gap-1 border-b border-slate-200">{barRows.map((r, i) => <div key={`${r.event_date}-${i}`} title={`${displayDate(r.event_date)} · ${rub(r.budget_sum)}`} className="flex h-full min-w-1 flex-1 flex-col justify-end"><div className="rounded-t bg-sky-500/80" style={{height:`${maxDay ? Math.max(2, (Number(r.budget_sum || 0)/maxDay)*100) : 0}%`}} /></div>)}</div> : <Empty message={loading ? "Загружаем данные…" : "Нет подтверждённых событий за период"} />}
      </div>
      <div className="card p-5"><h2 className="font-semibold">Структура продаж по услугам</h2><p className="muted mt-1 text-xs">Количество, сумма и средний чек</p>{data?.services?.length ? <div className="mt-4 space-y-3">{data.services.map((r,i)=><div key={`${r.service_id}-${i}`} className="flex items-center justify-between gap-3 border-b border-slate-100 pb-3 text-sm"><span className="truncate">{String(r.service_name || r.service_id)}</span><span className="whitespace-nowrap text-right">{number(r.deals_count)} · {rub(r.budget_sum)}</span></div>)}</div> : <Empty message="Нет подтверждённых данных об услугах" />}</div>
    </section>

    <section className="grid gap-4 xl:grid-cols-2">
      <div className="card p-5"><h2 className="font-semibold">Продажи по менеджерам</h2><p className="muted mt-1 text-xs">Количество, сумма и доля сделок с допуслугами</p>{data?.managers?.length ? <div className="mt-4 overflow-x-auto"><table className="w-full text-left text-sm"><thead className="muted border-b text-xs"><tr><th className="py-2">Менеджер</th><th>Сделки</th><th>Бюджет</th><th>Допуслуги</th></tr></thead><tbody>{data.managers.map((r,i)=><tr key={`${r.manager_id}-${i}`} className="border-b border-slate-100"><td className="py-3">{String(r.manager_name || r.manager_id || "Не определён")}</td><td>{number(r.deals_count)}</td><td>{rub(r.budget_sum)}</td><td>{r.deals_with_known_services ? percent(Number(r.deals_with_addons)/Number(r.deals_with_known_services)*100) : "—"}</td></tr>)}</tbody></table></div> : <Empty message="Нет подтверждённых данных по менеджерам" />}</div>
      <div className="card p-5"><h2 className="font-semibold">Дополнительные услуги</h2><p className="muted mt-1 text-xs">Денежная разбивка отображается только при наличии подтверждённого источника</p>{data?.additional_services?.length ? <div className="mt-4 space-y-3">{data.additional_services.map((r,i)=><div key={`${r.service_id}-${i}`} className="flex justify-between border-b border-slate-100 pb-3 text-sm"><span>{String(r.service_name || r.service_id)}</span><span>{number(r.quantity_sum)} видов/единиц · {number(r.deals_count)} сделок</span></div>)}</div> : <Empty message="Состав и количество допуслуг пока не подтверждены" />}</div>
    </section>

    <section className="card p-5"><h2 className="font-semibold">Другие события</h2><p className="muted mt-1 text-xs">Новые, записанные, состоявшиеся, проигранные и отменённые сделки не смешиваются с успешными продажами.</p>{data?.events?.length ? <div className="mt-4 grid gap-3 sm:grid-cols-2 lg:grid-cols-3">{data.events.map((r,i)=><div key={`${r.event_type}-${i}`} className="rounded-lg bg-slate-50 p-3 text-sm"><div className="font-medium">{String(r.event_type)}</div><div className="muted mt-1">{number(r.deals_count)} сделок · {rub(r.budget_sum)}</div></div>)}</div> : <Empty message="Нет подтверждённых событий" />}</section>

    {detailOpen && <div className="fixed inset-0 z-50 flex items-end justify-center bg-slate-950/40 p-3 md:items-center" onClick={()=>setDetailOpen(false)}><section className="card max-h-[85vh] w-full max-w-6xl overflow-auto p-5" onClick={(e)=>e.stopPropagation()}><div className="flex items-center justify-between"><div><h2 className="text-lg font-semibold">Сделки по выбранному событию</h2><p className="muted text-sm">Всего: {number(detailCount)}</p></div><button className="control" onClick={()=>setDetailOpen(false)}>Закрыть</button></div><div className="mt-4 overflow-x-auto"><table className="w-full min-w-[900px] text-left text-sm"><thead className="muted border-b text-xs"><tr>{["ID сделки","Дата события","Менеджер","Бюджет","Основная услуга","Дополнительные услуги","Этап","Основание"].map(x=><th key={x} className="py-2 pr-3">{x}</th>)}</tr></thead><tbody>{detailRows.map((r,i)=><tr key={`${r.deal_id}-${i}`} className="border-b border-slate-100"><td className="py-3 pr-3"><a className="text-sky-700 underline" href={String(r.deal_url || "#")} target="_blank" rel="noreferrer">{String(r.deal_name || r.deal_id)}</a></td><td>{displayDate(r.event_date)}</td><td>{String(r.manager_name || r.manager_id || "—")}</td><td>{rub(r.current_budget)}</td><td>{String(r.primary_service_name || r.primary_service_id || "—")}</td><td>{Array.isArray(r.additional_service_names) ? r.additional_service_names.join(", ") : "—"}</td><td>{String(r.current_stage_name || r.current_stage_id || "—")}</td><td>{String(r.source_event_id || "—")}</td></tr>)}</tbody></table>{detailRows.length===0 && <Empty message="Сделки не найдены" />}</div></section></div>}
  </main>;
}

function Filter({ label, name, values, selected }: { label: string; name: string; values: Choice[]; selected: string }) {
  return <label className="text-xs font-medium text-slate-600">{label}<select className="control mt-1 w-full text-sm" name={name} defaultValue={selected}><option value="">Все значения</option>{values.map((choice)=><option key={choice.id} value={choice.id}>{choice.label}</option>)}</select></label>;
}

function Empty({ message }: { message: string }) { return <div className="muted grid min-h-24 place-items-center text-center text-sm">{message}</div>; }
