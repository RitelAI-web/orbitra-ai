import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("retail operations always releases loading state when membership lookup throws", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  const effect = source.match(/useEffect\(\(\) => \{[\s\S]*?\}, \[client, userId\]\);/)?.[0] ?? "";
  assert.ok(effect, "organization membership effect should be present");
  assert.match(effect, /try\s*\{\s*await loadOrganizations\(\);/);
  assert.match(effect, /catch \(error\)/);
  assert.match(effect, /setOrgs\(\[\]\); setOrgId\(""\)/);
  assert.match(effect, /finally\s*\{\s*if \(live\) setLoading\(false\);/);
  assert.match(effect, /membershipRequest\.current \+= 1/);
  assert.match(effect, /workspaceRequest\.current \+= 1/);
});

test("workspace fetch exceptions clear tenant-scoped data and ignore stale requests", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  const loader = source.match(/async function loadWorkspace\(id: string\) \{[\s\S]*?\n  \}/)?.[0] ?? "";
  assert.ok(loader, "workspace loader should be present");
  assert.match(loader, /try\s*\{/);
  assert.match(loader, /catch \(error\)/);
  assert.match(loader, /requestId !== workspaceRequest\.current/);
  assert.match(loader, /setLocations\(\[\]\); setProducts\(\[\]\); setMovements\(\[\]\); setLocationId\(""\)/);
  assert.match(loader, /Koneksi workspace gagal/);
});

test("stock quantity input matches the integer-only pcs validation", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  assert.match(source, /type="number" min="1" step="1" inputMode="numeric"[^>]*value=\{quantity\}/);
  assert.match(source, /!Number\.isInteger\(Number\(quantity\)\)/);
});

test("POS validates integer-safe cart totals and prevents duplicate checkout", async () => {
  const source = await readFile(new URL("../src/components/RetailPOS.tsx", import.meta.url), "utf8");
  assert.match(source, /function hasSafeCartTotal/);
  assert.match(source, /Number\.isSafeInteger\(lineTotal\)/);
  assert.match(source, /checkoutLock\.current/);
  assert.match(source, /complete_retail_sale/);
});

test("organization and location creation release busy state after rejected requests", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  const organization = source.match(/async function createOrganization\(\) \{[\s\S]*?\n  \}/)?.[0] ?? "";
  const location = source.match(/async function createLocation\(\) \{[\s\S]*?\n  \}/)?.[0] ?? "";
  for (const [name, handler] of [["organization", organization], ["location", location]]) {
    assert.ok(handler, `${name} handler should exist`);
    assert.match(handler, /try\s*\{/);
    assert.match(handler, /catch \(error\)/);
    assert.match(handler, /finally\s*\{\s*setBusy\(false\);\s*\}/);
  }
});

test("simulator cloud load exceptions settle loading and use only the active user's cache", async () => {
  const source = await readFile(new URL("../src/components/RetailTycoonGame.tsx", import.meta.url), "utf8");
  const effect = source.match(/useEffect\(\(\)=>\{let alive=true;saveRevision\.current\+\+[\s\S]*?\},\[client,userId\]\);/)?.[0] ?? "";
  assert.ok(effect, "cloud load effect should be present");
  assert.match(effect, /try\s*\{/);
  assert.match(effect, /catch\(error\)/);
  assert.match(effect, /finally\{if\(alive\)setCloudReady\(true\);\}/);
  assert.match(effect, /localStorage\.getItem\(key\)/);
  assert.match(effect, /\.eq\("user_id",userId\)/);
});

test("POS history refresh handles rejected network promises without showing a false empty state", async () => {
  const source = await readFile(new URL("../src/components/RetailPOS.tsx", import.meta.url), "utf8");
  assert.match(source, /Promise\.resolve\(client\.from\("sales"\)[\s\S]*?\.catch\(\(\)=>\{if\(requestId!==historyRequest\.current\)return;setSalesLoadFailed\(true\);setNotice\("Koneksi riwayat transaksi terputus/);
  assert.match(source, /Riwayat belum dapat dipastikan|Daftar belum dapat dipastikan/);
});
