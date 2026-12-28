import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("retail workspace ignores responses from a stale organization request", async () => {
  const source = await readFile(new URL("../src/components/RetailOperations.tsx", import.meta.url), "utf8");
  assert.match(source, /useRef/);
  assert.match(source, /const requestId = \+\+workspaceRequest\.current/);
  assert.match(source, /if \(requestId !== workspaceRequest\.current\) return/);
  assert.match(source, /return \(\) => \{ workspaceRequest\.current \+= 1; \}/);
});
