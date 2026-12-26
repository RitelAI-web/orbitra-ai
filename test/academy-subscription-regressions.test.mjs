import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");

test("Academy clears prior-course state and exposes an explicit loading state while chapters change", async () => {
  const source = await read("src/components/LearningCenter.tsx");
  const start = source.indexOf("async function loadChapters()");
  const end = source.indexOf("const filtered=useMemo", start);
  assert.ok(start >= 0 && end > start, "chapter loader should be present");
  const loader = source.slice(start, end);

  const courseStart = source.indexOf("useEffect(()=>{let alive=true; async function load(){", source.indexOf("export default function LearningCenter"));
  const courseEnd = source.indexOf("useEffect(()=>{let alive=true;async function loadChapters()", courseStart);
  assert.ok(courseStart >= 0 && courseEnd > courseStart, "semester loader should be present");
  const courseLoader = source.slice(courseStart, courseEnd);
  assert.match(courseLoader, /setSelected\(null\);[\s\S]*setCourses\(\[\]\);[\s\S]*setAssessments\(\[\]\);/);
  assert.match(courseLoader, /catch\s*\{/);
  assert.match(courseLoader, /finally\s*\{[\s\S]*setLoading\(false\)/);

  assert.match(loader, /setChapters\(\[\]\);[\s\S]*setActiveChapter\(null\);[\s\S]*setChapterSources\(\[\]\);/);
  assert.match(loader, /setChaptersLoading\(true\)/);
  assert.match(loader, /finally\s*\{[\s\S]*setChaptersLoading\(false\)/);
  assert.match(source, /chaptersLoading&&<div role="status" aria-live="polite"/);
  assert.match(source, /!chaptersLoading&&chapters\.length===0&&!error/);
});

test("Academy process-flow graph and linear views expose selectable steps and announced detail panels", async () => {
  const source = await read("src/components/LearningCenter.tsx");

  assert.ok(source.includes('const [activeFlowNode,setActiveFlowNode]=useState<string>("");'));
  assert.match(source, /aria-pressed=\{selectedFlowNode===node\.id\}/);
  assert.match(source, /onClick=\{\(\)=>setActiveFlowNode\(node\.id\)\}/);
  assert.match(source, /DETAIL TAHAP TERPILIH/);
  assert.match(source, /aria-pressed=\{activeIndex===i\}/);
  assert.match(source, /LANGKAH TERPILIH/);
  assert.match(source, /role="status" aria-live="polite"/);
});

test("subscription status display fails closed for expired or non-active entitlements", async () => {
  const source = await read("src/components/SubscriptionStatus.tsx");

  assert.match(source, /const isEntitlementActive =/);
  assert.match(source, /\["active", "trialing"\]/);
  assert.match(source, /periodEnd > Date\.now\(\)/);
  assert.match(source, /!isEntitlementActive \|\| entitlement\.features\?\.\[feature\] !== true/);
  assert.match(source, /statusTone/);
  assert.match(source, /Langganan tidak aktif atau telah berakhir/);
});
