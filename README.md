# ORBITRA AI

**The Intelligence Behind Every Retail Business.**

ORBITRA AI is a multi-sector retail intelligence platform with two isolated experiences:

- **ORBITRA Business** — operational dashboards and decision support for real retail organizations.
- **ORBITRA Academy** — retail-management learning and a virtual Retail Business Simulator.

## Product principles

1. One AI orchestrator; users do not need to select specialist agents.
2. Human approval is required before actions that affect real transactions, money, purchasing, or inventory.
3. Academy simulation data is isolated from real company data.
4. Organization data is tenant-isolated and protected by Supabase Row Level Security (RLS).
5. AI secrets and service-role credentials stay server-side.
6. Sources, timestamps, confidence, and estimates must be clearly distinguished in AI answers.

## Initial stack

- React + TypeScript + Vite
- Tailwind CSS
- Supabase Auth + Postgres + Storage + Edge Functions
- PWA-first mobile experience
- Vercel deployment (planned)

## Repository status

This repository is the application foundation. The Supabase project and initial database migration have been created separately. Authentication screens, production RLS verification, AI Edge Functions, and deployment configuration are still pending.

## Local development

```bash
npm install
npm run dev
```

Copy `.env.example` to `.env.local` and add the Supabase project URL and publishable key. Never put a Supabase service-role key or AI provider secret in browser code.

## Roadmap

- [ ] Mobile-first PWA shell and navigation
- [ ] Supabase authentication and organization onboarding
- [ ] Business dashboard and tenant-safe data access
- [ ] Academy curriculum and learning modules
- [ ] Retail Business Simulator with isolated virtual data
- [ ] Server-side AI orchestration and source-grounded responses
- [ ] Subscription and usage controls
- [ ] Security review, RLS cross-tenant tests, and deployment
