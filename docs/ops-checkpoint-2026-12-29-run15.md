# ORBITRA operational checkpoint — 2026-12-29 run 15

Scope: GitHub `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, connected Vercel project `orbitra-ai` only.

## Changes committed
- `b52ba46c62afae94dacdd02027bb25fe63fe17d1` — `src/components/RetailOperations.tsx`: stock quantity control now uses `min=1`, `step=1`, and numeric input mode, matching the existing integer-only `pcs` validation.
- `9fb7a18fde5c1c422c130bbe494947184fd44814` — `test/retail-operations-membership-load.test.mjs`: regression contract asserts the integer-only input matches the validation.
- This checkpoint is a separate documentation commit.

## CI evidence
- Prior run #590, GitHub Actions `52432253957`: SUCCESS. Repository tests, web build, Android generation, OAuth deep-link, Capacitor sync, APK assembly all completed.
- Prior run #732, GitHub Actions `52432253940`: SUCCESS. Automated application tests, web build, Android generation, OAuth deep-link, branding, APK assembly, production HTTP smoke test, package/callback check, emulator install/launch completed.
- Artifact #732: `18106983283`, `ORBITRA-Android-APK-debug`, 6,467,314 bytes, SHA-256 `4eac390aa6e7fbbce9e689e255cc6ae876a580a124e531755de6192df354abac`.
- Signed AAB, signed APK verification, direct signed APK publication, and direct download verification were skipped.
- GitHub push workflow lookup for latest commit `9fb7a18fde5c1c422c130bbe494947184fd44814` returned no runs at checkpoint time.

## Supabase verification
- Project status: ACTIVE_HEALTHY.
- `retail_course_chapters`: 864 rows.
- `retail_course_chapter_quality_audit`: 864 rows.
- Audit distribution: `needs_revision` 796; `pending` 68; no `pass`.
- Public table RLS: 42/42 enabled (query used `pg_class.relrowsecurity`).
- Sales, sale_items, inventory_movements, retail_ledger_journals, retail_ledger_entries: 0 rows each.
- `complete_retail_sale(uuid,uuid,jsonb,text,text)` public wrapper exists and delegates to `private.complete_retail_sale`; the public wrapper is not SECURITY DEFINER.
- Trigger inventory: organization creation adds creator as owner and creates default subscription; inventory movements and sales have ledger-posting triggers.
- Security issue remains: Supabase Auth leaked-password protection disabled. No Auth configuration mutation was made.
- Chapter title diagnostic: 864 rows, 642 unique normalized titles (222 repeated title rows). This is not by itself proof of duplicate content because titles can recur across courses. Substantive review remains required.

## Vercel
- Latest confirmed production deployment at lookup: `dpl_wYJzAM85yAgESTmRkiPmA9YnYfDc`, READY, source SHA `590d9614bb0bdc06da5401fc645fc07bbbacc233`, URL https://orbitra-ea3zw3076-adilesmana1207-3280.vercel.app.
- The two code/test commits above were newer than that deployment and were not yet visible in Vercel deployment listing at checkpoint time. Do not claim they are live.
- Interactive production browser smoke test remains unverified.

## Remaining blockers
- Review and renderer proof for all 864 Academy chapters; no audit status promoted.
- End-to-end real organization POS -> stock -> cash -> ledger transaction and reconciliation.
- Full tenant adversarial tests and Google OAuth native account round-trip.
- Auth leaked-password protection configuration.
- Signed release APK/AAB and a publicly published direct `.apk` download.
- CI and Vercel deployment for the latest two commits not yet observed.

No production-completion notification sent.

## Production deployment initiated for run 15 checkpoint
- Created production deployment `dpl_8BYV9g4Y8AvkzDScrjyisEQPehWK` from exact Git source SHA `504f3087607cbe07d6499194e0fa2b749fe8f2d8`.
- URL: https://orbitra-hcm8a1kd4-adilesmana1207-3280.vercel.app
- State at latest lookup: BUILDING. Build events had not appeared yet; no READY or smoke-test claim.
