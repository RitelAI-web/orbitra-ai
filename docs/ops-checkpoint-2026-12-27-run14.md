# ORBITRA run 14 checkpoint — 2026-12-27

## Scope
Only `RitelAI-web/orbitra-ai`, Supabase project `drkfrxudxepyyomlqmxh`, and linked Vercel project `orbitra-ai`.

## Changes committed
- `.github/workflows/android-release.yml`: fixed release-readiness summary so it no longer reads `steps.apk.outputs.build_type` before the APK build step. Summary now reports signing configuration only and leaves APK/signature verification to downstream steps.
  - Commit: `bfee1920f41eb469711010ac32efbcc309f92533`
- `test/android-release-signing-gate.test.mjs`: added regression assertion against premature references to APK build outputs in the summary step.
  - Commit: `a6ddfc1607f2e2f3ccabed13767a058f5df14bd7`
- `supabase/diagnostics/20261227_run14_academy_depth.sql`: read-only content-depth profile across all Academy chapters, required instructional JSON fields, review timestamps, reviewer notes, and a small title sample. Null learning-objective JSON is explicitly counted as missing.
  - Commits: `d1a9a085831fe2983529deee4b1e6750e7da07cb`, null-handling correction `779d36938d5f2386b82296bc4956af84cd282d5c`
- `test/academy-depth-diagnostic.test.mjs`: regression coverage for required Academy diagnostic fields and mutation-free SQL; fixed the mutation-keyword regex to use actual word boundaries.
  - Commits: `aef2f79615764594dcf0f1e2126592227ee69b61`, regex correction `b35dc6f9b3558ecb66282a8a6e155c88f0e4ff46`

## Supabase verification
Read-only query on `retail_course_chapters` returned:
- Chapters: 864
- Blank titles: 0
- Content under 2,500 characters: 0
- Minimum content length: 3,000 characters
- Average content length: 7,664 characters
- Maximum content length: 13,571 characters
- Missing learning objectives: 0
- Missing case study JSON: 0
- Missing exercises JSON: 0
- Missing simulation JSON: 0
- Missing visualization JSON: 0

Audit query returned:
- `needs_revision`: 796; audited_at populated for 73; reviewer notes present for 796.
- `pending`: 68; audited_at populated for 0; reviewer notes present for 5.
- No audit status was changed and no chapter was marked pass.

Transactional counts remain: sales 0; sale_items 0; inventory_movements 0; retail_ledger_journals 0; retail_ledger_entries 0; simulations 1; simulation_transactions 0.

## CI
- Android APK workflow run `52094081344`: application tests and web build passed; later Android branding stage was in progress at last inspection.
- Android build workflow run `52094128648`: dependency install was in progress at last inspection.
- Latest push on commit `b35dc6f9b3558ecb66282a8a6e155c88f0e4ff46` triggered:
  - Build ORBITRA Android run `52094156346` (queued).
  - Android APK download run `52094156477` (queued).
- Prior run `52087270582` completed successfully as a debug-only build; signing, release publication, and direct download were skipped.

## Vercel
- Latest confirmed deployment at inspection: `dpl_5rZbx1R8TzWM1TF9DVbAdSLsxhor`, READY, commit `37f6347e3bb15f75c87c7ae835b9b8606204db7a`, URL `https://orbitra-9vcktdu8o-adilesmana1207-3280.vercel.app`.
- It does not yet include run 14 changes. A new production deployment must be tied to the final checkpoint commit.
- Project SSO protection is enabled for non-custom domains. Use the configured custom production domain for external smoke checks where permitted; do not treat an inaccessible protected preview hostname as application failure.

## Remaining blockers
- 796 Academy chapters remain needs_revision; 68 pending. Content length/field presence is not substantive academic approval and renderer evidence is not yet complete.
- No live POS/simulator transaction exists to prove stock, cash, and ledger reconciliation.
- Tenant adversarial tests and real Google OAuth account round-trip remain unproven.
- Signed Android release still requires owner/admin GitHub secrets: `ORBITRA_ANDROID_KEYSTORE_BASE64`, `ORBITRA_ANDROID_KEYSTORE_PASSWORD`, `ORBITRA_ANDROID_KEY_ALIAS`, `ORBITRA_ANDROID_KEY_PASSWORD`.
- No direct signed `.apk` download has been verified.
