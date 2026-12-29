import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("Android emulator smoke retries app launch after package-manager recovery", async () => {
  const source = await readFile(new URL("../.github/scripts/android-emulator-smoke.py", import.meta.url), "utf8");
  assert.match(source, /launched = False[\s\S]*?for attempt in range\(1, 6\):/);
  assert.match(source, /if not wait_for_android_services\(\):[\s\S]*?waiting before launch retry/);
  assert.match(source, /run\("shell", "monkey", "-p", "com\.orbitra\.ai", "1", check=False\)/);
  assert.match(source, /ORBITRA was installed but could not be launched after five readiness-checked attempts/);
});
