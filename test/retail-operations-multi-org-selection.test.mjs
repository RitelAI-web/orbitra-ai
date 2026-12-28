import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

test("retail operations auto-selects only a sole membership and requires explicit multi-org choice", () => {
  const source = readFileSync(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  assert.match(source, /setOrgId\(current => rows\.length === 1/);
  assert.match(source, /rows\.some\(org => org\.id === current\) \? current : ""/);
  assert.match(source, /<option value="">Pilih organisasi aktif…<\/option>/);
  assert.doesNotMatch(source, /if\s*\(!orgId\s*&&\s*rows\[0\]\)\s*setOrgId\(rows\[0\]\.id\)/);
});
