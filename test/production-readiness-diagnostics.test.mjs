import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("production readiness SQL is read-only and covers academy, transactions, RLS, and RPC grants", async () => {
  const sql = await readFile(
    new URL("../supabase/diagnostics/20261227_run13_readiness.sql", import.meta.url),
    "utf8"
  );
  assert.match(sql, /retail_course_chapters/);
  assert.match(sql, /retail_course_chapter_quality_audit/);
  assert.match(sql, /semantic_status/);
  for (const table of [
    "public.sales",
    "public.sale_items",
    "public.inventory_movements",
    "public.retail_ledger_journals",
    "public.retail_ledger_entries",
    "public.simulations",
    "public.simulation_transactions"
  ]) assert.ok(sql.includes(table), `Missing transaction evidence for ${table}`);
  assert.match(sql, /pg_class/);
  assert.match(sql, /pg_policies/);
  assert.match(sql, /has_function_privilege\('authenticated'/);
  assert.match(sql, /complete_retail_sale/);
  assert.match(sql, /apply_simulation_transaction/);
  assert.doesNotMatch(sql, /\b(insert\s+into|update\s+\w|delete\s+from|truncate|drop\s+table|alter\s+table)\b/i);
});

test("run 15 transaction diagnostics are read-only and detect unbalanced ledger journals", async () => {
  const sql = await readFile(
    new URL("../supabase/diagnostics/20261227_run15_transaction_security.sql", import.meta.url),
    "utf8"
  );
  for (const table of [
    "public.organizations",
    "public.memberships",
    "public.sales",
    "public.sale_items",
    "public.inventory_movements",
    "public.retail_ledger_journals",
    "public.retail_ledger_entries",
    "public.simulations",
    "public.simulation_transactions"
  ]) assert.ok(sql.includes(table), `Missing security/transaction coverage for ${table}`);
  assert.match(sql, /prosecdef/);
  assert.match(sql, /has_function_privilege/);
  assert.match(sql, /pg_policies/);
  assert.match(sql, /having\s+coalesce\(sum\(e\.debit\)/i);
  assert.doesNotMatch(sql, /\b(insert\s+into|update\s+\w|delete\s+from|truncate|drop\s+table|alter\s+table)\b/i);
});
