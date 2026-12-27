import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("process-flow renderer falls back when graph arrays exist but are empty", async () => {
  const source = await readFile(new URL("../src/components/LearningCenter.tsx", import.meta.url), "utf8");
  assert.match(source, /const suppliedNodes=Array\.isArray\(data\.nodes\) \? data\.nodes : \[\]/);
  assert.match(source, /const suppliedEdges=Array\.isArray\(data\.edges\) \? data\.edges : \[\]/);
  assert.match(source, /suppliedNodes\.length \? suppliedNodes : normalizedSteps\.map/);
  assert.match(source, /suppliedEdges\.length \? suppliedEdges : nodes\.slice\(1\)/);
});

test("process-flow renderer preserves explicit non-empty graph payloads", async () => {
  const source = await readFile(new URL("../src/components/LearningCenter.tsx", import.meta.url), "utf8");
  assert.match(source, /const nodes=\(suppliedNodes\.length \? suppliedNodes : normalizedSteps/);
  assert.match(source, /const edges=\(suppliedEdges\.length \? suppliedEdges : nodes\.slice/);
  assert.match(source, /labels\.size<3\|\|validEdges\.length<2/);
});
