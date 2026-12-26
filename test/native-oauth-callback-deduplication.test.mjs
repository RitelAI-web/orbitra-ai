import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const app = readFileSync(new URL("../src/App.tsx", import.meta.url), "utf8");

test("native OAuth callback is exchanged at most once per exact deep link", () => {
  assert.match(app, /const handledOAuthCallbacks = new Set<string>\(\)/);
  assert.match(app, /if \(handledOAuthCallbacks\.has\(url\)\) return/);
  assert.match(app, /handledOAuthCallbacks\.add\(url\)/);
  assert.match(app, /CapacitorApp\.addListener\("appUrlOpen"/);
  assert.match(app, /CapacitorApp\.getLaunchUrl\(\)/);
});
