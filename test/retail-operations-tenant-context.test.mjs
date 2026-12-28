import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const source = readFileSync(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");

test("retail operations requires explicit organization selection for multi-org users", () => {
  assert.match(source, /if\s*\(!orgId\s*&&\s*rows\.length\s*===\s*1\)\s*setOrgId\(rows\[0\]\.id\)/);
  assert.doesNotMatch(source, /if\s*\(!orgId\s*&&\s*rows\[0\]\)\s*setOrgId\(rows\[0\]\.id\)/);
  assert.ok(source.includes('value={orgId} onChange={e => setOrgId(e.target.value)}'));
  assert.ok(source.includes('.eq("user_id", userId)'));
});

test("retail operations clears organization-scoped data before loading another tenant", () => {
  assert.ok(source.includes("setLocations([]); setProducts([]); setMovements([]); setLocationId(\"\");"));
  assert.ok(source.includes("if (orgId) void loadWorkspace(orgId);"));
});
