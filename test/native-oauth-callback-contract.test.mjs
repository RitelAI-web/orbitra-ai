import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("native Google OAuth callback is restricted to the ORBITRA scheme and host", async () => {
  const app = await readFile(new URL("../src/App.tsx", import.meta.url), "utf8");
  assert.match(app, /callback\.protocol !== "com\.orbitra\.ai:"/);
  assert.match(app, /callback\.hostname !== "login-callback"/);
  assert.match(app, /CapacitorApp\.addListener\("appUrlOpen"/);
  assert.match(app, /CapacitorApp\.getLaunchUrl\(\)/);
});

test("native OAuth callback exchanges authorization code once and closes the external browser", async () => {
  const app = await readFile(new URL("../src/App.tsx", import.meta.url), "utf8");
  assert.match(app, /handledOAuthCallbacks = new Set<string>\(\)/);
  assert.match(app, /if \(handledOAuthCallbacks\.has\(url\)\) return/);
  assert.match(app, /exchangeCodeForSession\(code\)/);
  assert.match(app, /await Browser\.close\(\)\.catch\(\(\) => undefined\)/);
});

test("OAuth callback errors are surfaced to the sign-in panel", async () => {
  const app = await readFile(new URL("../src/App.tsx", import.meta.url), "utf8");
  const auth = await readFile(new URL("../src/components/AuthPanel.tsx", import.meta.url), "utf8");
  assert.match(app, /orbitra:oauth-failed/);
  assert.match(auth, /window\.addEventListener\("orbitra:oauth-failed"/);
  assert.match(auth, /setBusy\(false\)/);
});
