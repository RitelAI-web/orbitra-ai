import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");

test("production build and test commands remain available", async () => {
  const pkg = JSON.parse(await read("package.json"));
  assert.equal(pkg.scripts.build, "tsc -b && vite build");
  assert.equal(pkg.scripts.test, "node --test");
});

test("browser Supabase client never embeds a service-role credential", async () => {
  const source = await read("src/lib/supabase.ts");
  assert.match(source, /VITE_SUPABASE_URL/);
  assert.match(source, /VITE_SUPABASE_PUBLISHABLE_KEY/);
  assert.doesNotMatch(source, /VITE_[A-Z0-9_]*SERVICE_ROLE/i);
  assert.doesNotMatch(source, /createClient\s*\([^)]*service_role/i);
  assert.match(source, /flowType:\s*"pkce"/);
});

test("native OAuth callback is handled by the Capacitor app", async () => {
  const app = await read("src/App.tsx");
  const workflow = await read(".github/workflows/android-apk.yml");
  assert.match(app, /appUrlOpen/);
  assert.match(app, /com\.orbitra\.ai:/);
  assert.match(app, /exchangeCodeForSession/);
  assert.match(workflow, /android:host="login-callback"/);
  assert.match(workflow, /android:launchMode="singleTask"/);
});

test("academy structural evidence cannot silently approve semantic review", async () => {
  const migration = await read("supabase/migrations/20261220142037_record_chapter_structural_evidence.sql");
  assert.match(migration, /structural_evidence_only/);
  assert.match(migration, /semantic_review_required/);
  assert.doesNotMatch(migration, /semantic_review_status\s*=\s*'pass'/i);
});

test("app exposes the core academy and retail operation modules", async () => {
  const app = await read("src/App.tsx");
  for (const moduleName of ["LearningCenter", "BusinessSimulator", "RetailOperations", "RetailPOS", "FinanceAnalytics", "Procurement"]) {
    assert.ok(app.includes(moduleName), `Missing module registration: ${moduleName}`);
  }
});

test("retail simulator scopes records to the signed-in owner and validates stock before sale", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(simulator, /\.eq\("owner_id",\s*userId\)/);
  assert.match(simulator, /q>Number\(selectedProduct\.stock\)/);
  assert.match(simulator, /apply_simulation_transaction/);
  assert.match(simulator, /operationLock\.current/);
});

test("POS loads organization-scoped catalog and completes sales through the atomic RPC", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /\.eq\("organization_id",\s*orgId\)/);
  assert.match(pos, /complete_retail_sale/);
  assert.match(pos, /checkoutLock\.current/);
  assert.match(pos, /setCart\(\[\]\)/);
});

test("academy renderer handles structured headings, lists, tables, and accessible assessment feedback", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  assert.match(renderer, /function FormattedLesson/);
  assert.match(renderer, /list-decimal/);
  assert.match(renderer, /<table/);
  assert.match(renderer, /Sumber ilmiah dan referensi bab/);
  assert.match(renderer, /STUDI KASUS BAB INI/);
  assert.match(renderer, /chapterTextMatchesTitle/);
});
