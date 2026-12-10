# Avenue Sales Dashboard

Next.js App Router application for the “Продажи” analytics view. It is additive; existing collectors and the current Python/Streamlit application are not changed.

## Current data readiness

The current Supabase project has 15,608 typed deal rows and zero typed deal-stage history rows, zero stage dictionary rows, and zero typed deal custom-field rows. This means a first transition, historic owner attribution, and service dimensions cannot yet be verified. The migration seeds `analytics.sales_publication_state` as `blocked_missing_history`; the UI renders an unavailable state and does not show missing metrics as zero.

The source events table is `public.src_04_amocrm_4_istoriya_izmeneniy_sdelok`. The actual stage dictionary table uses `src_12_amocrm_12_spravochnik_voronki_i_etapov` (the supplied specification has a different spelling). No source collector or parser is modified by this dashboard change.

## Local setup

1. Install Node.js 20.9 or later.
2. Copy `.env.example` to `.env.local` and set the Supabase URL, anon key, and service role key.
3. Keep both keys server-side. The browser submits login details to a same-origin route; it receives neither the anon key nor the service role key.
4. Apply `../migrations/003_sales_dashboard_v1.sql` only after review and an approved deployment window.
5. In Supabase API settings, add `analytics` to the exposed schemas. The migration grants its objects only to `service_role`; the server first checks a Supabase Auth user and uses the service key only from route handlers.
6. Run `npm install`, `npm test`, `npx playwright install chromium`, `npm run test:e2e`, `npm run build`, then `npm run dev`.

Configure a Vercel project for this directory and add the same server environment variables there. No Vercel project or production URL has been configured by this change.

## Database contract

The migration adds the `analytics` schema, sales event and service facts, daily aggregates, a publication state row, server-only RPCs, and indexes. It does not write to or change RLS on existing public source tables. Refresh and publication routines are separate so a failed calculation can leave the prior published version intact.

`get_sales_dashboard_v1` returns `metrics: null` until the requested period is covered by a published history range. Comparisons are returned only when the immediately preceding period is covered as well. NULL budgets remain NULL; a confirmed zero remains zero. Additional-service revenue remains unavailable unless an amount is known for every qualifying deal.

## Remaining data work

The stage dictionary and deal history must be collected through the existing approved source pipeline. Before populating facts, verify actual stage IDs, service-field shapes, history start date, and owner reconstruction. Do not mark a publication ready until the source coverage and first-transition rules are verified. Deals without defensible history or owner attribution must not be silently assigned to a manager.
