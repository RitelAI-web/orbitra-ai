# ORBITRA AI

**The Intelligence Behind Every Retail Business.**

ORBITRA AI is one unified, multi-sector retail intelligence platform for learners, educators, retail professionals, consultants, and the public. It does not split users into separate Business and Academy applications.

## One platform, adaptive access
- Students use ORBITRA AI for Semester I–VII retail-management subjects, practice, research, analysis, and business simulation.
- Lecturers use it for teaching materials, cases, exercises, assessments, research, and data analysis.
- Staff, managers, and owners access operational capabilities according to organization role and permission.
- Consultants access only client data explicitly granted to them.
- Public users can ask general retail questions and explore public knowledge.

The interface and AI workflow adapt to role, permissions, and task. Users do not choose specialist agents manually.

## Product principles
1. One AI orchestrator routes tasks to specialist retail capabilities.
2. Semester I–VII coverage includes 864 chapter records; content quality and subject-matter review are tracked separately from record existence and publication status.
3. Human approval is required before actions affecting real transactions, money, purchasing, or inventory.
4. Virtual simulation data is isolated from real company data.
5. Organization data is tenant-isolated and protected by Supabase RLS.
6. AI distinguishes sourced facts, estimates, assumptions, and uncertainty; show source and date when available.
7. AI secrets and service-role credentials stay server-side.

## Stack
- React + TypeScript + Vite; Tailwind CSS
- Supabase Auth + Postgres + Storage + Edge Functions
- PWA-first mobile experience; Vercel deployment
- Capacitor Android application

## Verified production checkpoint — 22 December 2026

The connected Supabase project `drkfrxudxepyyomlqmxh` reports `ACTIVE_HEALTHY`. A database inventory confirms that the platform schema includes organization memberships, locations, products, inventory movements, sales, POS records, purchase workflows, ledger journals/entries, organization subscriptions, simulation transactions, simulation ledger journals/entries, learning chapters, sources, and chapter quality audits. The inspected public tables have RLS enabled.

Academy database snapshot (read-only query, 22 December 2026):
- Chapter records: **864**
- Records with missing titles: **0**
- Records with content shorter than 500 characters: **0**
- Records without a visualization payload: **0**
- Published records: **848**
- Not published: **16**
- Quality audit: **796 needs_revision**, **68 pending**, **0 pass** in the returned status groups.

These counts do **not** establish that all 864 chapters are academically complete or visually validated. In particular, the audit statuses remain unchanged; no status is promoted to pass without substantive review and renderer evidence. The remaining 864-chapter target therefore remains open.

The latest inspected Vercel production deployment was **READY** and linked to GitHub commit `8451e968fc226305044eeff7ab9dd21b79b1ccc5` (21 December 2026). The production alias is [orbitra-ai-six.vercel.app](https://orbitra-ai-six.vercel.app). A public-page fetch through the available web reader failed, so READY is a deployment state, not a completed browser smoke test.

## Knowledge architecture
See [Semester I–VII curriculum and AI knowledge blueprint](docs/curriculum-semester-1-7.md) for the subject register, shared AI capabilities, role access, source-ingestion requirements, and acceptance criteria.

## Local development
```bash
npm install
npm run dev
```
Copy `.env.example` to `.env.local`. Never put a Supabase service-role key or AI provider secret in browser code.

## Remaining release gates
- Review and improve the 864 chapter records against approved syllabus/source material; retain pending/needs-revision statuses until evidence is complete.
- Verify every supported visualization payload against the React renderer with representative render tests and visual evidence.
- Complete end-to-end simulator, POS, inventory, cash, and double-entry ledger tests, including failure and concurrency paths.
- Verify organization isolation and role authorization with cross-tenant negative tests.
- Verify subscription enforcement and billing/admin-only plan changes.
- Complete Google OAuth callback verification on web and Android with production signing fingerprints.
- Build, install, launch, and smoke-test a release APK/AAB; verify feature parity with web.
- Run production browser smoke tests on the canonical alias and all critical flows before declaring release complete.

## Roadmap
- [x] Unified mobile-first app shell and adaptive navigation foundation
- [x] Authentication, profiles, roles, and organization onboarding foundation
- [ ] Semester I–VII curriculum quality review and source validation
- [ ] Server-side AI orchestration and source-grounded responses
- [ ] Student and lecturer workflows inside the same app
- [x] Business dashboard and tenant-safe data access foundation
- [x] Isolated Retail Business Simulator foundation
- [x] Subscription and usage-control foundation
- [ ] Full security review, cross-tenant tests, Android release validation, and production smoke tests

## Deployment and Android verification — 22 December 2026 (recheck)

A fresh Vercel project lookup on 22 December 2026 found the intended project `orbitra-ai` (`prj_6oEPJ0PJXERp1MEsuD8JlVpTKXck`) in the connected account. Deployment `dpl_9N92vEGUosgDmPDqCzA8vbjortVt` is **READY**, targets production, and is linked to repository `RitelAI-web/orbitra-ai`, branch `main`, commit `6e4a9cb28396893f82cdb87a08f61afc0685fe62`. Its aliases include [orbitra-ai-six.vercel.app](https://orbitra-ai-six.vercel.app). This confirms deployment state and source linkage, but not a browser-level functional smoke test: the public-page reader request failed during this run.

GitHub Actions currently reports successful Android build workflows for commit `8451e968fc226305044eeff7ab9dd21b79b1ccc5` (21 December 2026), but the workflow run is not attached to the current `main` HEAD `6e4a9cb28396893f82cdb87a08f61afc0685fe62`. The published Android releases returned by the GitHub API are prereleases whose assets are named `app-debug.apk`; they are not signed production release APK evidence. Release signing, installation, and launch smoke tests remain open.

The latest direct Supabase audit-status query still returns **796 needs_revision** and **68 pending** across the 864 audit rows. Do not promote these statuses without chapter-by-chapter subject review and renderer evidence. Current chapter, simulator, POS, tenant/RLS, and OAuth implementation remains subject to the release gates above.
