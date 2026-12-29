import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const app = readFileSync(new URL("../src/App.tsx", import.meta.url), "utf8");
const migration = readFileSync(new URL("../supabase/migrations/20261229235500_platform_owner_access.sql", import.meta.url), "utf8");

test("platform owner access is verified server-side, not from editable profile metadata", () => {
  assert.match(app, /rpc\(["']current_user_is_platform_owner["']\)/);
  assert.match(app, /isPlatformOwner \? "owner" : accountType/);
  assert.match(app, /!isPlatformOwner && Boolean\(requiredFeature/);
  assert.match(app, /moduleFeature\[active\] && !isPlatformOwner/);
});

test("platform owner allowlist cannot be read or modified by browser roles", () => {
  assert.match(migration, /REVOKE ALL ON TABLE private\.platform_owners FROM PUBLIC, anon, authenticated/);
  assert.match(migration, /REVOKE ALL ON FUNCTION private\.is_platform_owner\(\) FROM PUBLIC, anon, authenticated/);
  assert.match(migration, /GRANT EXECUTE ON FUNCTION public\.current_user_is_platform_owner\(\) TO authenticated/);
  assert.match(migration, /auth\.uid\(\) IS NOT NULL/);
});

test("database feature checks honor platform-owner privileges only after organization membership validation", () => {
  assert.match(migration, /NOT private\.is_org_member\(p_organization_id\)[\s\S]*?IF private\.is_platform_owner\(\) THEN\s+RETURN true/);
  assert.match(migration, /IF private\.is_platform_owner\(\) THEN\s+RETURN NEW/);
});
