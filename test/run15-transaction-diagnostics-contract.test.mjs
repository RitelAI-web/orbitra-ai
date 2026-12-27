import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("run 15 SQL diagnostic enumerates tenant relations using catalog relation names", async () => {
  const sql = await readFile(
    new URL("../supabase/diagnostics/20261227_run15_transaction_security.sql", import.meta.url),
    "utf8"
  );
  const relations = [
    "organizations", "memberships", "locations", "products", "sales",
    "sale_items", "inventory_movements", "retail_ledger_journals",
    "retail_ledger_entries", "simulations", "simulation_transactions"
  ];
  for (const relation of relations) {
    assert.ok(sql.includes(`'${relation}'`), `Missing relation ${relation}`);
  }
  assert.match(sql, /c\.relrowsecurity/);
  assert.match(sql, /pg_policies/);
  assert.match(sql, /having\s+coalesce\(sum\(e\.debit\)/i);
  assert.doesNotMatch(sql, /\b(insert\s+into|update\s+\w|delete\s+from|truncate|drop\s+table|alter\s+table)\b/i);
});
