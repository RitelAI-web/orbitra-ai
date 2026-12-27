import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(path, import.meta.url), "utf8");

test("simulator RPC payload matches the deployed payment-aware function contract", async () => {
  const component = await read("../src/components/BusinessSimulator.tsx");
  assert.match(component, /client\.rpc\("apply_simulation_transaction"/);
  assert.match(component, /p_tendered_amount:/);
  assert.match(component, /p_payment_method:/);
  assert.match(component, /p_simulation_id:active\.id/);
  assert.match(component, /p_product_id:selectedProduct\.id/);
});

test("simulator blocks unsafe client-side amounts and insufficient stock before RPC", async () => {
  const component = await read("../src/components/BusinessSimulator.tsx");
  assert.match(component, /Number\.isSafeInteger\(amount\)/);
  assert.match(component, /q>Number\(selectedProduct\.stock\)/);
  assert.match(component, /Number\(tender\)<amount/);
  assert.match(component, /operationLock\.current/);
});

test("simulator transaction migration enforces authenticated ownership and row locks", async () => {
  const migration = await read("../supabase/migrations/20261213000200_harden_simulation_transaction_amounts.sql");
  assert.match(migration, /auth\.uid\(\) is null/i);
  assert.match(migration, /v_owner <> auth\.uid\(\)/i);
  assert.match(migration, /for update/i);
  assert.match(migration, /Insufficient stock/i);
  assert.match(migration, /Insufficient cash/i);
});
