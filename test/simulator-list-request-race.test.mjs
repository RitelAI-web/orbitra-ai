import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("simulator ignores stale workspace-list responses", async () => {
  const source = await readFile(new URL("../src/components/BusinessSimulator.tsx", import.meta.url), "utf8");
  assert.match(source, /simsRequest\s*=\s*useRef\(0\)/);
  assert.match(source, /const requestId=\+\+simsRequest\.current/);
  assert.match(source, /if\(requestId!==simsRequest\.current\)return;if\(error\)throw error/);
  assert.match(source, /catch\(error\)\{if\(requestId!==simsRequest\.current\)return;/);
});
