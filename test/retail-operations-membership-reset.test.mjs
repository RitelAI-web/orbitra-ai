import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("organization context is cleared when it is not in the current user's memberships", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  assert.match(source, /setOrgId\(current => rows\.length === 1/);
  assert.match(source, /rows\.some\(org => org\.id === current\) \? current : ""/);
  assert.match(source, /<option value="">Pilih organisasi aktif…<\/option>/);
  assert.match(source, /aria-label="Organisasi aktif"/);
});

test("tenant workspace requests still discard stale responses", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  assert.match(source, /const requestId = \+\+workspaceRequest\.current/);
  assert.match(source, /if \(requestId !== workspaceRequest\.current\) return/);
  assert.match(source, /return \(\) => \{ workspaceRequest\.current \+= 1; \}/);
});

test("membership lookup failures and user changes fail closed", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  assert.match(source, /const membershipRequest = useRef\(0\)/);
  assert.match(source, /if \(requestId !== membershipRequest\.current\) return/);
  assert.match(source, /setOrgs\(\[\]\); setOrgId\(""\); setLocations\(\[\]\); setProducts\(\[\]\); setMovements\(\[\]\)/);
  assert.match(source, /membershipRequest\.current \+= 1; workspaceRequest\.current \+= 1/);
});
