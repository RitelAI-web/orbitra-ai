import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("Supabase profile synchronization is deferred until the auth callback returns", async () => {
  const source = await readFile(new URL("../src/App.tsx", import.meta.url), "utf8");
  assert.match(source, /onAuthStateChange\(\(_event, session\) => \{/);
  assert.match(source, /const nextUser = session\?\.user \?\? null/);
  assert.match(source, /window\.setTimeout\(\(\) => \{/);
  assert.match(source, /if \(mounted\) void syncProfile\(nextUser\)/);
  assert.doesNotMatch(source, /onAuthStateChange\(\(_event, session\) => \{\s*void syncProfile/);
});
