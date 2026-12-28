import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const source = readFileSync(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");

test("retail operations requires an explicit selection when a user has multiple organizations", () => {
  assert.match(source, /if\s*\(!orgId\s*&&\s*rows\.length\s*===\s*1\)\s*setOrgId\(rows\[0\]\.id\)/);
  assert.doesNotMatch(source, /if\s*\(!orgId\s*&&\s*rows\[0\]\)\s*setOrgId\(rows\[0\]\.id\)/);
  assert.match(source, /value=\{orgId\}\s+onChange=\{e\s*=>\s*setOrgId\(e\.target\.value\)\}/);
  assert.match(source, /\.eq\("user_id",\s*userId\)/);
});

test("retail operations clears tenant-scoped collections before loading a newly selected organization", () => {
  assert.match(source, /useEffect\(\(\)\s*=>\s*\{\s*setLocations\(\[\]\);\s*setProducts\(\[\]\);\s*setMovements\(\[\]\);\s*setLocationId\("\);\s*if\s*\(orgId\)\s*void\s*loadWorkspace\(orgId\);/);
});
