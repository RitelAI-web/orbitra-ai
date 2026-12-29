# ORBITRA run 20 — 2026-12-29

## Verified GitHub CI
Source commit: 174d28ef46ee753ab7c458a5f4931753d46520e5
Repository: RitelAI-web/orbitra-ai

- Android APK download workflow run 52471907985 (#742): SUCCESS.
- Build ORBITRA Android APK workflow run 52471908109 (#601): SUCCESS.
- Android APK workflow steps: automated application tests, web build, Android generation, OAuth deep-link registration, launcher branding, native splash/system bars, Capacitor sync, APK build, HTTP smoke test, package/label/icon/OAuth callback verification, emulator install and launch all succeeded.
- Signed AAB build/verification/archive were skipped.
- Signed APK verification and direct signed APK publish/download steps were skipped.
- Artifact: ORBITRA-Android-APK-debug, ID 18124722266, 6,467,371 bytes, SHA-256 87154e8a767808cd140d5b8102756cc8cb1a6a9dd8dabf3cf86c2af65aa8f049. This is a debug artifact, not a signed release APK.

## Vercel
Deployment dpl_J9bZvmsr7rXzSnXLcPfWhhMwTvF4 is READY, source SHA 174d28ef46ee753ab7c458a5f4931753d46520e5, URL https://orbitra-kqpy1arc6-adilesmana1207-3280.vercel.app.
Vercel deployment metadata reports target=null (not confirmed as production target). A public browser open attempt returned inaccessible URL; no browser production smoke-test pass is claimed.
Recent list also reports dpl_47eqYDJxMAFbtGnd7EyQJNMfj2gs and dpl_BSJiSjz9GAGH9zJfFxfGsRRwyhaC as ERROR.

## Supabase project drkfrxudxepyyomlqmxh
- retail_course_chapters: published 842, review 22.
- retail_course_chapter_quality_audit: needs_revision 796, pending 68; no pass rows.
- Operational counts: sales 0, sale_items 0, inventory_movements 0, retail_ledger_journals 0, retail_ledger_entries 0.
- Table discovery confirmed ledger table names are retail_ledger_journals and retail_ledger_entries (not ledger_journals / ledger_entries).

## Remaining blockers
- No signed release APK/AAB or public direct .apk URL.
- Android release signing and release publication steps were skipped.
- Vercel READY deployment is not confirmed production-target and public browser open failed.
- 22 chapters remain in review; audit statuses are not promoted.
- No real POS/inventory/ledger transaction evidence exists in the inspected tables.
- Google OAuth real-account round-trip and adversarial tenant tests remain unverified.
