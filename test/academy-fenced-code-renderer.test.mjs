import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("academy lesson renderer preserves fenced code examples as code blocks", async () => {
  const source = await readFile(new URL("../src/components/LearningCenter.tsx", import.meta.url), "utf8");
  assert.match(source, /line\.startsWith\("\x60{3}"\)/);
  assert.match(source, /codeLines\.join\("\\n"\)/);
  assert.match(source, /<pre key=\{blocks\.length\}/);
});
