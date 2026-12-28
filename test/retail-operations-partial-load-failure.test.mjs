import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const source = readFileSync(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");

test("partial workspace load failure clears all tenant-scoped data", () => {
  const failureBranch = source.match(/if \(le \|\| pe \|\| me\) \{([^}]+)\}/)?.[1] ?? "";
  assert.match(failureBranch, /setLocations\(\[\]\)/);
  assert.match(failureBranch, /setProducts\(\[\]\)/);
  assert.match(failureBranch, /setMovements\(\[\]\)/);
  assert.match(failureBranch, /setLocationId\(""/);
});
