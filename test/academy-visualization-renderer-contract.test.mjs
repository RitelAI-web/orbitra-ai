import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("academy renderer explicitly handles every stored visualization family", async () => {
  const source = await readFile(new URL("../src/components/LearningCenter.tsx", import.meta.url), "utf8");
  for (const kind of ["customer_journey", "process_flow", "dashboard", "audience_matrix", "editing_checklist", "argument_map"]) {
    assert.ok(source.includes('visualType==="' + kind + '"'), "missing renderer branch: " + kind);
  }
  assert.match(source, /visualType!=="fishbone" \|\| !Array\.isArray\(data\.branches\)/);\n  assert.match(source, /Jenis visualisasi bab belum didukung atau belum tervalidasi/);
  assert.match(source, /Visualisasi khusus bab belum tersedia atau belum tervalidasi/);
});

test("academy renderer exposes keyboard-operable controls for process flow and checklists", async () => {
  const source = await readFile(new URL("../src/components/LearningCenter.tsx", import.meta.url), "utf8");
  assert.match(source, /aria-pressed=\{selectedFlowNode===node\.id\}/);
  assert.match(source, /aria-pressed=\{activeIndex===i\}/);
  assert.match(source, /type="checkbox" checked=\{!!checkedSteps\[i\]\}/);
});
