# ORBITRA operational checkpoint — 2026-12-27 run 6

## Scope
- GitHub: `RitelAI-web/orbitra-ai` only.
- Supabase: `drkfrxudxepyyomlqmxh`.
- Vercel project: `orbitra-ai` only.

## New change
- Added `test/android-release-signing-gate.test.mjs`.
- The test requires all four Android signing secrets to be referenced by the release workflow and verifies that signed APK publication and signature verification remain conditional on successful signing.
- Purpose: prevent a debug APK from being represented as a distributable signed release.
- Commit: `7d7c4e870ede91b77a934de3bfb6e4e12b88892e`.

## Verified GitHub Actions evidence (commit `a9869167f6d5b5f52624d34f580cee2331a9fbf8`)
- Android build workflow run `52030719969`: completed / success.
- APK workflow run `52030719971`: completed / success.
- Job log confirms `npm ci`, `npm audit` with zero reported vulnerabilities, `npm test`, Vite build, Capacitor Android generation/sync, Gradle `assembleDebug`, and emulator install/launch/HTTP smoke steps.
- The uploaded artifact is explicitly `ORBITRA-Android-APK-debug`, artifact `17945011562`, size 6,466,366 bytes, SHA-256 `5d2a9f6bd8ff8e0ec2e2143579fbd90bf6636d3dc31deac68290d4ef9551a148`.
- Release workflow evidence: `android-release.yml` requires four secrets (`ORBITRA_ANDROID_KEYSTORE_BASE64`, `ORBITRA_ANDROID_KEYSTORE_PASSWORD`, `ORBITRA_ANDROID_KEY_ALIAS`, `ORBITRA_ANDROID_KEY_PASSWORD`). If incomplete, it explicitly sets `release_signing=false`; signed AAB/APK verification and GitHub Release publication are skipped. The current Actions job shows the release publication step skipped.
- The Actions connector does not expose repository-secret mutation. Do not fabricate a signed APK or publish the debug artifact as release. Blocker: owner/admin must configure the four signing secrets in GitHub repository Actions secrets.

## Supabase read-only verification
- `retail_course_chapters`: 864 rows, 54 distinct `document_id` values, content length min 3,000 / average 7,664 / max 13,571 characters, 0 content under 500 chars, 864 distinct content hashes.
- `retail_course_chapter_quality_audit`: 864 rows; 0 `pass`, 796 `needs_revision`, 68 `pending`. No audit status was changed.
- Live retail tables: sales 0, sale_items 0, inventory_movements 0, retail_ledger_journals 0, retail_ledger_entries 0.
- Simulations 1; simulation_transactions 0.
- Database triggers exist for sales-to-ledger, inventory-movement-to-ledger, expenses-to-ledger, and purchase receipt-to-ledger.
- RLS enabled on checked core organization, membership, sales, inventory, ledger and subscription tables. Policies use `private.is_org_member` / `private.has_org_role` for the inspected access paths. This metadata inspection is not an adversarial tenant-isolation test.
- `retail_organization_entitlements` is a view. Its definition maps inactive/expired subscriptions to the free plan and joins only active plans.

## Vercel
- Production deployment `dpl_6JUW7o8aPJ5Vki7aVrfcWPzyasnB` is `READY`, target `production`.
- Git source SHA: `a9869167f6d5b5f52624d34f580cee2331a9fbf8`.
- Aliases include `https://orbitra-ai-six.vercel.app`.
- This deployment predates the new run-6 test/checkpoint commits; a deployment of the newest commit must be confirmed separately.

## Remaining blockers / acceptance gaps
- Signed release: missing four repository signing secrets; debug artifact is not acceptable as final APK.
- Retail transaction E2E: production tables have no transaction evidence. Need controlled authenticated test fixtures and full POS → stock → cash/ledger assertions.
- Academy: structural uniqueness/length checks passed, but substantive content review and browser render evidence across all 864 chapters remain incomplete; keep audit statuses unchanged.
- Tenant isolation: perform authenticated adversarial tests across two organizations.
- OAuth: workflow proves deep-link configuration and emulator launch, not a real Google account sign-in round-trip.
- Production browser smoke: deployment metadata is READY, but live interactive route tests have not been evidenced.
