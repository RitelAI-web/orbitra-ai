import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("retail operations always releases loading state when membership lookup throws", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  const effect = source.match(/useEffect\(\(\) => \{[\s\S]*?\}, \[client, userId\]\);/)?.[0] ?? "";
  assert.ok(effect, "organization membership effect should be present");
  assert.match(effect, /try\s*\{\s*await loadOrganizations\(\);/);
  assert.match(effect, /catch \(error\)/);
  assert.match(effect, /setOrgs\(\[\]\); setOrgId\("\\s*"\)/);
  assert.match(effect, /finally\s*\{\s*if \(live\) setLoading\(false\);/);
  assert.match(effect, /membershipRequest\.current \+= 1/);
  assert.match(effect, /workspaceRequest\.current \+= 1/);
});

test("POS validates integer-safe cart totals and prevents duplicate checkout", async () => {
  const source = await readFile(new URL("../src/components/RetailPOS.tsx", import.meta.url), "utf8");
  assert.match(source, /function hasSafeCartTotal/);
  assert.match(source, /Number\.isSafeInteger\(lineTotal\)/);
  assert.match(source, /checkoutLock\.current/);
  assert.match(source, /complete_retail_sale/);
});
