# ORBITRA operations checkpoint — 2026-12-29 run 23

## Scope
Only GitHub repository RitelAI-web/orbitra-ai, Supabase project drkfrxudxepyyomlqmxh, and its connected Vercel project.

## Fresh verification
- Vercel deployment dpl_6J69p28KNdeKBzeBv7Gks1cUiN5W is READY, target production, URL https://orbitra-26996vkk7-adilesmana1207-3280.vercel.app, source SHA 76ad0dea0928af5599428c483790a0517c1623a2.
- Vercel deployment dpl_Hh5KTZ3HNvU7Fiff4UJfzHdZZDi8 is also READY, target production, source SHA 4af9c22e7640be00c853311ed95f1f2bb75e9c2c.
- GitHub workflow lookup for commit 2314ae18c0503e292dd51453ab12d63d0622e448 found Android APK download run 52499980832 (run #743) SUCCESS and Android build run 52499980856 (run #603) FAILURE.
- Run #603 jobs: npm ci, dependency audit reporting, repository contract tests, Vite/TypeScript web build, Capacitor project generation, OAuth deep-link registration, and Capacitor sync all succeeded. Step "Configure optional Android release signing" failed; APK build, release publication, and artifact upload were skipped.
- The failure proves release signing credentials were not available to the workflow. No keystore or credentials were generated or guessed.
- GitHub workflow source confirms the signing step fails closed if the four ORBITRA_ANDROID_* secrets are absent or incomplete.
- The package scripts are npm test (node --test) and npm run build (tsc -b && vite build).

## Supabase query correction and results
The chapter table uses publication_status, not status. Corrected read-only aggregate query:
select 'chapters' metric,count(*)::text value from public.retail_course_chapters
union all select 'published',count(*)::text from public.retail_course_chapters where publication_status='published'
union all select 'not_published',count(*)::text from public.retail_course_chapters where publication_status is distinct from 'published'
union all select 'audit_pass',count(*)::text from public.retail_course_chapter_quality_audit where semantic_status='pass'
union all select 'audit_needs_revision',count(*)::text from public.retail_course_chapter_quality_audit where semantic_status='needs_revision'
union all select 'sales',count(*)::text from public.sales
union all select 'sale_items',count(*)::text from public.sale_items
union all select 'inventory_movements',count(*)::text from public.inventory_movements
union all select 'ledger_journals',count(*)::text from public.retail_ledger_journals
union all select 'ledger_entries',count(*)::text from public.retail_ledger_entries;

Results: 864 chapters, 842 published, 22 not published, 0 audit pass, 796 needs_revision, and 0 rows in each of the five operational tables listed above.

Schema inspection confirmed chapter columns include title, learning_objectives, content, key_terms, case_study, exercises, simulation, publication_status, visualization. POS source uses complete_retail_sale RPC and handles failed history refresh; operational end-to-end still lacks live transaction evidence.

## Delivery state
- Latest inspected Vercel production deployment is READY, but this run did not perform a browser end-to-end smoke test.
- No signed APK/AAB or verified public direct .apk download exists.
- The Android release blocker is missing/inaccessible signing secrets. This requires repository secret configuration by an authorized owner; no secret values belong in this checkpoint.

## Remaining acceptance blockers
- Complete substantive and render-backed review of all 864 academy chapters; no audit pass may be inferred from structural counts.
- Validate POS → inventory → cash → ledger with controlled test data and reconcile debit/credit, then clean up test data safely.
- Complete subscription gating matrix and adversarial two-tenant authorization tests.
- Verify Google OAuth native callback round-trip on a real installable release.
- Produce signed APK and AAB, verify signatures, publish GitHub Release assets, and verify direct APK download.
- Browser smoke-test production main flows and preserve evidence.
