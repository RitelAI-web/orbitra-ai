import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

test("retail operations does not silently choose the first organization for multi-org users", () => {
  const source = readFileSync(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  assert.match(source, /if\s*\(!orgId\s*&&\s*rows\.length\s*===\s*1\)\s*setOrgId\(rows\[0\]\.id\)/);
  assert.doesNotMatch(source, /if\s*\(!orgId\s*&&\s*rows\[0\]\)\s*setOrgId\(rows\[0\]\.id\)/);
});
