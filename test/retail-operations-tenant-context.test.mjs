import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const source = readFileSync(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");

test("retail operations requires explicit organization selection for multi-org users", () => {
  assert.match(source, /setOrgId\(current => rows\.length === 1/);
  assert.match(source, /rows\.some\(org => org\.id === current\) \? current : ""/);
  assert.ok(source.includes('value={orgId} onChange={e => setOrgId(e.target.value)}'));
  assert.ok(source.includes('aria-label="Organisasi aktif"'));
  assert.ok(source.includes('<option value="">Pilih organisasi aktif…</option>'));
  assert.ok(source.includes('.eq("user_id", userId)'));
});

test("retail operations clears organization-scoped data before loading another tenant", () => {
  assert.ok(source.includes("setLocations([]); setProducts([]); setMovements([]); setLocationId(\"\");"));
  assert.ok(source.includes("if (orgId) void loadWorkspace(orgId);"));
  assert.ok(source.includes("const membershipRequest = useRef(0)"));
  assert.ok(source.includes("if (requestId !== membershipRequest.current) return"));
  assert.ok(source.includes("Konteks tenant dikosongkan demi keamanan"));
});

test("retail operations clears prior tenant immediately when auth context changes", () => {
  const effect = source.match(/useEffect\(\(\) => \{[\s\S]*?\}, \[client, userId\]\);/)?.[0] ?? "";
  assert.match(effect, /membershipRequest\.current \+= 1/);
  assert.match(effect, /workspaceRequest\.current \+= 1/);
  assert.match(effect, /setOrgs\(\[\]\)/);
  assert.match(effect, /setOrgId\(""\)/);
  assert.match(effect, /setLocations\(\[\]\)/);
  assert.match(effect, /setProducts\(\[\]\)/);
  assert.match(effect, /setMovements\(\[\]\)/);
});
