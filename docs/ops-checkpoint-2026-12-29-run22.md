# ORBITRA operations checkpoint — 2026-12-29 run 22

## Scope
Only `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and its connected Vercel project.

## Verified source and delivery
- Main before this run: `cec1cc8547166e3ed90860792b6d2c9419c6f0a1`.
- Existing Vercel deployment `dpl_C3GHr36sdJUWbs8b7QFaDsXbUarS` is `READY`, target `production`, URL `https://orbitra-10c7lldon-adilesmana1207-3280.vercel.app`, source SHA `ddca0fc514fda79a72af11fdde8b593dcb901a64`. It does not include the current main commit.
- Public browser inspection of that URL was inaccessible; no end-to-end browser smoke test is claimed.
- Android workflow run `52471907985` produced only debug artifact `18124722266`, 6,467,371 bytes, SHA-256 `87154e8a767808cd140d5b8102756cc8cb1a6a9dd8dabf3cf86c2af65aa8f049`. It is not a distributable signed release.
- Workflow source showed signing was optional and explicitly fell back to debug APK when all four `ORBITRA_ANDROID_*` secrets were absent.

## Change in this run
- `.github/workflows/android-apk.yml`: changed the zero-signing-secrets branch to fail explicitly. A successful Android delivery workflow can no longer silently produce only a debug APK when release signing is not configured.
- Commit: `e575a2e43f05760603fb0fa951af1262afeb3ca3`.
- This is a guardrail, not a signed release. The repository must have all four signing secrets configured before the release job can pass.

## Supabase evidence
Project status: `ACTIVE_HEALTHY`, region `ap-southeast-1`.

Queries:
1. `select count(*) total, count(*) filter(where publication_status='published') published, count(*) filter(where publication_status is distinct from 'published') not_published, count(*) filter(where length(trim(coalesce(content,'')))<3000) short_content, count(distinct lower(regexp_replace(trim(title),'\\s+',' ','g'))) unique_titles from public.retail_course_chapters`
   - Result: 864 total, 842 published, 22 not published, 0 under 3,000 chars, 589 normalized unique titles.
2. `select c.relname, c.relrowsecurity as rls_enabled, c.relforcerowsecurity as force_rls from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname='public' and c.relkind='r' order by c.relname`
   - All 42 returned public tables have RLS enabled; none has FORCE RLS.
3. `select 'sales' as t,count(*) from public.sales union all select 'sale_items',count(*) from public.sale_items union all select 'inventory_movements',count(*) from public.inventory_movements union all select 'retail_ledger_journals',count(*) from public.retail_ledger_journals union all select 'retail_ledger_entries',count(*) from public.retail_ledger_entries`
   - All five counts are 0.
4. Audit schema confirmed `retail_course_chapter_quality_audit.semantic_status`. Audit pass was not modified; substantive content/render review remains outstanding.

## Blockers
- Four Android signing secrets are not confirmed configured. The workflow now fails rather than emitting a debug-only artifact as if release were complete.
- No signed APK/AAB or verified direct `.apk` download exists.
- Production deployment READY is on older source SHA; latest main change has not yet been built/deployed.
- Public browser smoke test could not access the production URL.
- Academy: 22 chapters not published; 589 normalized unique titles across 864 chapters requires content-similarity review; no audit pass claimed.
- Operational tables are empty, so live POS → inventory → cash → ledger reconciliation is not evidenced.
- Tenant isolation adversarial tests, Google OAuth native round-trip, renderer visual proof, and full subscription matrix remain unverified.
