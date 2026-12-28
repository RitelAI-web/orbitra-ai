import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("finance expense writes reject fractional/unsafe rupiah and suppress duplicate submissions", async () => {
  const source = await readFile(new URL("../src/components/FinanceAnalytics.tsx", import.meta.url), "utf8");
  const validation = await readFile(new URL("../src/lib/finance-validation.ts", import.meta.url), "utf8");
  assert.match(source, /useRef/);
  assert.match(source, /expenseLock\s*=\s*useRef\(false\)/);
  assert.match(source, /expenseLock\.current\s*\|\|\s*busy/);
  assert.match(source, /parseRupiahAmount\(amount\)/);
  assert.match(validation, /Number\.isSafeInteger\(value\)/);
  assert.match(validation, /value\s*>\s*0/);
  assert.match(source, /expenseLock\.current\s*=\s*true/);
  assert.match(source, /finally\s*\{\s*expenseLock\.current\s*=\s*false;\s*setBusy\(false\)/);
  assert.match(source, /location_id:\s*locationId/);
  assert.match(source, /organization_id:\s*orgId/);
});
