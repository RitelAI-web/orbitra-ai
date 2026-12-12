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
2. Semester I–VII coverage must include every listed subject; detailed chapters, outcomes, formulas, and references must be populated and verified before claiming complete coverage.
3. Human approval is required before actions affecting real transactions, money, purchasing, or inventory.
4. Virtual simulation data is isolated from real company data.
5. Organization data is tenant-isolated and protected by Supabase RLS.
6. AI distinguishes sourced facts, estimates, assumptions, and uncertainty; show source and date when available.
7. AI secrets and service-role credentials stay server-side.

## Stack
- React + TypeScript + Vite; Tailwind CSS
- Supabase Auth + Postgres + Storage + Edge Functions
- PWA-first mobile experience; Vercel deployment

## Repository status
This is the application foundation. The Supabase project and initial database migration exist separately. Authentication screens, production RLS verification, AI Edge Functions, and complete curriculum content are still pending. The current dashboard is not yet a connected AI product.

## Knowledge architecture
See [Semester I–VII curriculum and AI knowledge blueprint](docs/curriculum-semester-1-7.md) for the subject register, shared AI capabilities, role access, source-ingestion requirements, and acceptance criteria.

## Local development
```bash
npm install
npm run dev
```
Copy `.env.example` to `.env.local`. Never put a Supabase service-role key or AI provider secret in browser code.

## Roadmap
- [ ] Unified mobile-first app shell and adaptive navigation
- [ ] Authentication, profiles, roles, and organization onboarding
- [ ] Semester I–VII curriculum knowledge base and source ingestion
- [ ] Server-side AI orchestration and source-grounded responses
- [ ] Student and lecturer workflows inside the same app
- [ ] Business dashboard and tenant-safe data access
- [ ] Isolated Retail Business Simulator
- [ ] Subscription and usage controls
- [ ] Security review, RLS cross-tenant tests, and deployment verification
