import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");
test("twelve cross-course Academy visuals use topic-specific structures supported by the React renderer", async () => {
 const migration = await read("supabase/migrations/20261221193000_add_cross_course_academy_visualizations.sql");
 assert.equal(migration.split("UPDATE public.retail_course_chapters SET visualization").length - 1, 12);
 for (const id of ["5668c2c2-337d-46e6-9758-cab0e6d7d8d5","50c1b104-3770-4716-8d01-a176bcc86c4c","22c1fedf-07d3-4e02-802c-470c6b9bf0c3","8f9134c1-3b75-477c-abf0-7a3b0528b82a","a09c85a0-0583-4747-bbfc-7a9e9a46de05","d08fc328-0cf7-44fb-8158-4bed1fe8edee","f14e7424-367e-430c-8f49-10f92a210d2b","ea67d924-9240-42c7-bf02-d995587268ca","3d30057e-6d10-4e20-a67e-15c7e007195e","c3d4ed7b-ae56-4721-9747-adf5d3ddbe05","94f79ef0-b51f-4200-81c0-87391537eb83","fb1b4925-f3d5-4d4b-bb48-22a05059ebe8"]) assert.ok(migration.includes(id));
 const refined = await read("supabase/migrations/20261221200000_refine_cross_course_academy_visualizations.sql");
 assert.equal(refined.split("UPDATE public.retail_course_chapters SET visualization").length - 1, 12);
 assert.doesNotMatch(refined, /semantic_status\\s*=/i);
 const renderer = await read("src/components/LearningCenter.tsx");
 const quote = String.fromCharCode(34);
 for (const kind of ["process_flow","dashboard","customer_journey","argument_map","audience_matrix","editing_checklist","fishbone"]) {
  const explicitBranch = renderer.includes("visualType===" + quote + kind + quote) || renderer.includes("visualType === " + quote + kind + quote);
  const guardedFallback = kind === "fishbone" && renderer.includes("visualType!=="+quote+"fishbone"+quote+" || !Array.isArray(data.branches)") && renderer.includes("data.branches as Array");
  assert.ok(explicitBranch || guardedFallback, "Renderer missing: " + kind);
 }
});


test("academy practice and simulation expose honest local storage failure states", async () => {
  const renderer = await read("src/components/LearningCenter.tsx");
  assert.match(renderer, /function save\(index:number\)\{const next=\[\.\.\.new Set\(\[\.\.\.saved,index\]\)\];try\{localStorage\.setItem/);
  assert.match(renderer, /Penyimpanan perangkat tidak tersedia/);
  assert.match(renderer, /function persist\(\)\{try\{localStorage\.setItem/);
  assert.match(renderer, /Penyimpanan perangkat gagal/);
  assert.match(renderer, /Draf lokal tidak dapat dibaca/);
});

test("process-flow chapter steps are keyboard-accessible selectable controls", async () => {
 const renderer = await read("src/components/LearningCenter.tsx");
 assert.match(renderer, /const \\[activeFlowStep,setActiveFlowStep\\]=useState<number>\\(0\\);/);
 assert.match(renderer, /aria-pressed=\\{activeFlowStep===i\\} onClick=\\{\\(\\)=>setActiveFlowStep\\(i\\)\\}/);
 assert.match(renderer, /if\\(visualType==="process_flow" && Array\\.isArray\\(data\\.steps\\)\\)/);
});
