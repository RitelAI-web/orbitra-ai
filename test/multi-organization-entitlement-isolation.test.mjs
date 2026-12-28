import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("multi-organization accounts are not silently assigned the oldest tenant", async () => {
  const source = await readFile(new URL("../src/App.tsx", import.meta.url), "utf8");
  assert.match(source, /\.from\(["']memberships["']\)[\s\S]*?\.limit\(2\)/);
  assert.match(source, /\(memberships\?\.length \?\? 0\) > 1/);
  assert.match(source, /Pemilihan organisasi aktif diperlukan/);
  assert.doesNotMatch(source, /\.order\(["']created_at["'][\s\S]*?\.limit\(1\)/);
});
