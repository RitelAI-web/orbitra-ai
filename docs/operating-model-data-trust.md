# ORBITRA AI — Operating Model, Roles & Data Trust

## Product scope
ORBITRA AI is one unified intelligence and operations platform for the entire retail ecosystem. It is not limited to students or lecturers and does not split into separate Business and Academy products. The interface and permissions adapt to the user's verified role and organization membership.

Supported retail contexts include minimarkets, supermarkets, fashion, electronics, pharmacies, beauty, food and beverage, specialty retail, e-commerce, omnichannel operators, distributors, suppliers, retail chains, consultants, and retail education/research.

## User groups and permitted use
- Public user: retail knowledge, general consultation, public learning resources, and non-private examples. No access to company records.
- Student: Semester I–VII learning support, explanations, worked examples, quizzes, cases, and isolated business simulations. No access to real company records unless separately granted.
- Lecturer / educator: professional teaching support through retail knowledge access, lesson preparation, teaching materials, examples, case studies, reference discovery, curriculum explanations, and research/data-analysis assistance. Lecturer is not a gradebook, grading, student-ranking, attendance-scoring, or academic evaluation role in ORBITRA AI. No automatic access to private company records.
- Staff: assigned operational tasks such as product, stock, and sales entry within an explicitly assigned organization/location and granted permissions.
- Manager: operational oversight, sales/inventory/customer analytics, staff workflows, and recommendations within assigned organization scope.
- Owner: organization administration, locations, financial/operational oversight, member invitations and permission approval, and business-level decisions.
- Consultant: client workspaces only after explicit invitation/grant; no cross-client access by default.

Roles are not self-selected by a user in the browser. Privileged roles must be granted by an authorized organization owner/admin or a trusted platform process. A profile label alone must never grant access to organization data; organization membership and RLS are authoritative.

## Unified AI orchestration
The user describes their goal in natural language. A central orchestrator classifies the task, checks the user's role and data scope, invokes only permitted capabilities, and returns one coherent answer. Users do not need to select a specialist manually.

Specialist capabilities:
1. Retail Strategic Intelligence
2. Retail Financial Intelligence
3. Supply Chain & Inventory Intelligence
4. Merchandise & Category Intelligence
5. Retail Marketing Intelligence
6. Consumer & Customer Intelligence
7. Human Capital Intelligence
8. Retail Location & Geospatial Intelligence
9. Omnichannel & Digital Retail Intelligence
10. Retail Project Management Intelligence
11. Retail Research & Data Intelligence
12. Retail Governance & Business Development
13. Retail Academy / Learning and Teaching support

The orchestrator must ask for missing inputs when a calculation or recommendation cannot be supported. It must not fabricate live data, source documents, prices, regulations, course materials, or business records.

## Data trust and display labels
Every data item and AI output must be classifiable as one of:
- Actual / verified: captured from a connected operational system or reconciled source with a known owner and period.
- Imported: uploaded or integrated by a user; show source, import time, and validation state.
- User-entered: manually entered; show who entered it and when.
- Simulated: generated inside the Retail Business Simulator; never mix with real organization reporting.
- AI estimate / forecast: model-derived; show assumptions, method/model version where available, time horizon, and uncertainty/confidence.
- Unverified / incomplete: missing provenance, conflicting totals, stale period, or incomplete required fields. Do not present as verified fact.

Each dataset should retain source_system, source_record_id, organization_id or simulation_id, period_start, period_end, captured_at, imported_at, created_by, validation_status, and currency/unit where relevant. Store only fields that apply to the relevant source.

## Validity checks
- Sales: receipt/transaction identity, timestamp, store/location, currency, line quantities and prices, discounts/tax handling, duplicate detection, and reconciliation of header totals to line totals.
- Inventory: opening balance plus stock movements equals calculated on-hand; record location, SKU, movement reason, timestamp, and user; reconcile to physical stock counts.
- Finance: trace each figure to a ledger or source transaction; distinguish cash vs accrual; define tax treatment and accounting period; reconcile opening cash + inflows - outflows to closing cash.
- Customer: deduplicate by permitted identifiers, record consent/legal basis, and minimize personal data.
- External research/market: retain source URL/publisher, publication date, retrieval date, geography, metric definition, and licensing/usage constraints.
- Academic content: retain course, semester, learning outcome, chapter/topic, source/RPS reference, author, review status, and version. A course title in the curriculum register is not proof that detailed teaching content has been ingested.
- AI analysis: cite the data and sources used, state time window and assumptions, separate observed facts from inference, and label estimates. If evidence is insufficient, say so.

No generic percentage such as “95% accurate” may be claimed without a defined evaluation dataset, metric, test protocol, and measured result.

## Human approval boundaries
AI may analyze, draft, forecast, explain, and propose. It must not independently execute real payments, purchasing orders, stock adjustments, price changes, payroll, customer communications at scale, or other material business actions. These require an authorized human review and confirmation with an audit trail.

## Simulator isolation
The Retail Business Simulator uses simulation_id and owner_id scoped records. Simulated products, cash, sales, purchases, and expenses must never enter real organization tables or real business dashboards. Clearly label simulator results as simulated. Students and public users can learn using virtual data without access to a real company's private data.

## Current implementation boundary (as of this document)
The current application has Google sign-in, a basic profile, a 54-course Semester I–VII register, and an initial Supabase schema for organizations, memberships, locations, products, inventory movements, sales, sale items, and isolated simulation tables. The current app still labels itself Preview; live sales/inventory feeds, POS/ERP integrations, AI model orchestration, source ingestion, and full role-based UI/workflows are not yet connected. No Supabase Edge Functions are currently deployed. Therefore no live business analytics or AI answer should be represented as operational/verified until these integrations and tests exist.

## Delivery sequence
1. Confirm user/profile creation and role-grant workflow.
2. Build organization onboarding, locations, invitations, and membership permissions.
3. Connect product, stock movement, sales, and finance workflows with audit trails and reconciliation.
4. Build simulator flows isolated from live business tables.
5. Add secure server-side AI orchestration; provider secrets remain server-side.
6. Add governed knowledge ingestion for curriculum, regulations, research, and approved SOPs.
7. Add source-aware analytics and AI explanations.
8. Run RLS cross-tenant tests, simulator isolation tests, data reconciliation tests, and mobile/production acceptance tests.
