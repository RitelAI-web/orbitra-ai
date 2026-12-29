# ORBITRA run 21 — 2026-12-29

## Scope
Only repository `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and its linked Vercel project `orbitra-ai` were accessed.

## GitHub
- Latest observed main commit at start: `ddca0fc514fda79a72af11fdde8b593dcb901a64` (`docs(ops): record run 20 verified CI and platform blockers`).
- No push-triggered workflow runs were returned for this documentation HEAD.
- Source review of `src/components/RetailPOS.tsx` confirms rejected Promise handling is in an async try/catch/finally flow; this includes the previous Supabase thenable normalization fix.
- The earlier POS fix commit is `97a0ac4de6c34403215b84688fcc3c349de1a913`; regression test commit is `174d28ef46ee753ab7c458a5f4931753d46520e5`.

## Android CI evidence
Workflow run `52471907985` (#742): job conclusion SUCCESS. Automated app tests, web build, Android generation, OAuth deep-link registration, launcher branding, native splash/system bars, Capacitor sync, APK build, HTTP smoke test, package/label/icon/OAuth callback checks, emulator install and launch all succeeded.
- APK artifact: `18124722266`, `ORBITRA-Android-APK-debug`, 6,467,371 bytes.
- SHA-256: `87154e8a767808cd140d5b8102756cc8cb1a6a9dd8dabf3cf86c2af65aa8f049`.
- Signed APK verification and direct signed APK publish/download were skipped.
- Signed AAB build/verification/archive were skipped.
Workflow run `52471908109` (#601): build job SUCCESS; signed GitHub Release publication skipped.

## Supabase verification
Project: `drkfrxudxepyyomlqmxh`.
- `retail_course_chapters`: 864 rows; `publication_status`: 842 published, 22 review.
- `retail_course_chapter_quality_audit`: 864 rows; `semantic_status`: 796 needs_revision, 68 pending; 0 pass.
- Content structural query: 864 chapters; 0 content bodies shorter than 3,000 characters; 0 empty titles; 589 distinct normalized titles. This is a similarity-review signal only, not proof that 275 chapters are duplicate content.
- Operational tables: `sales` 0, `sale_items` 0, `inventory_movements` 0, `retail_ledger_journals` 0, `retail_ledger_entries` 0.
- Public tables: 42; RLS enabled: 42; FORCE RLS: 0.
- Reviewed policies for organizations, memberships, locations, products, inventory movements, sales, sale items, ledger journals/entries, and organization subscriptions. The inspected policies scope reads by membership and writes by role checks; adversarial cross-tenant execution tests remain outstanding.
- Subscription plans found: Free (1 location), Pro (5), Enterprise (unlimited); all active. Feature JSON differs by tier.
- Supabase Security Advisor still reports WARN `auth_leaked_password_protection`: Leaked Password Protection Disabled. No Auth configuration change was made because the connected tool surface did not expose that setting.

## Vercel
- Project: `orbitra-ai`, project ID `prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`.
- Previous deployment `dpl_J9bZvmsr7rXzSnXLcPfWhhMwTvF4` was READY but target=null (not confirmed production).
- Previous production deployment `dpl_8BYV9g4Y8AvkzDScrjyisEQPehWK` remained READY on older source SHA `504f3087607cbe07d6499194e0fa2b749fe8f2d8`.
- Two more recent deployments were ERROR: `dpl_47eqYDJxMAFbtGnd7EyQJNMfj2gs` and `dpl_BSJiSjz9GAGH9zJfFxfGsRRwyhaC`.
- Started a fresh explicit production deployment of current main HEAD `ddca0fc514fda79a72af11fdde8b593dcb901a64`.
- New deployment ID: `dpl_C3GHr36sdJUWbs8b7QFaDsXbUarS`.
- URL: https://orbitra-10c7lldon-adilesmana1207-3280.vercel.app
- Target: production. Latest observed state: BUILDING. Build had cloned the requested GitHub main SHA and started npm install; final build outcome not yet available.
- Public browser open attempts for the stable Vercel alias and prior deployment URL were inaccessible; no browser smoke-test pass is claimed.

## Changes this run
- No application source code was changed because the current inspections did not establish a new safe code defect to patch without running the repository test/build suite.
- A fresh production-target Vercel deployment was explicitly started from the current main SHA.
- This checkpoint records the new run's evidence and blockers.

## Blockers / acceptance gaps
1. No signed release APK or signed AAB; no public direct .apk URL verified.
2. Latest explicit production deployment is still BUILDING at checkpoint time.
3. Browser production smoke test could not be completed because Vercel URLs were inaccessible to the browser tool.
4. 22 chapters remain in review; all 864 audit rows are needs_revision/pending and none pass. Academic semantic review and React render evidence remain outstanding.
5. No operational sales, sale-item, inventory-movement, or retail-ledger rows exist; transaction-to-stock-cash-ledger E2E is unproven.
6. OAuth real-account native round-trip and adversarial tenant isolation remain unverified.
7. Leaked Password Protection remains disabled per Supabase Security Advisor.
