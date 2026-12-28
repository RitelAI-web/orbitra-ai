import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const source = readFileSync(new URL("../src/components/FinanceAnalytics.tsx", import.meta.url), "utf8");

test("expense creation requires a location belonging to the active organization", () => {
  assert.match(source, /const locationBelongsToCurrentOrg=locations\.some\(location=>location\.id===locationId\)/);
  assert.match(source, /!locationBelongsToCurrentOrg/);
});

test("expense UI uses the shared strict rupiah parser", () => {
  assert.match(source, /import \{ parseRupiahAmount \}/);
  assert.match(source, /value===null/);
  assert.match(source, /parseRupiahAmount\(amount\)===null/);
});

test("expense submission remains protected against duplicate requests", () => {
  assert.match(source, /expenseLock\.current\|\|busy/);
  assert.match(source, /expenseLock\.current=false;setBusy\(false\)/);
});
