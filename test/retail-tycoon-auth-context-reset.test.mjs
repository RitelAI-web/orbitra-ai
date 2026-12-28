import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("retail simulator clears the previous user's save before loading a new auth context", async () => {
  const source = await readFile(new URL("../src/components/RetailTycoonGame.tsx", import.meta.url), "utf8");
  const effect = source.match(/useEffect\(\s*\(\)\s*=>\s*\{let alive=true;[\s\S]*?\},\[client,userId\]\);/)?.[0] ?? "";
  assert.ok(effect, "simulator cloud-load effect should be present");
  assert.match(effect, /saveRevision\.current\+\+/);
  assert.match(effect, /setGame\(null\)/);
  assert.match(effect, /setCloudReady\(false\)/);
  assert.match(effect, /Memuat progres akun aktif/);
  assert.match(effect, /\.eq\("user_id",userId\)/);
  assert.match(effect, /if\(!alive\)return/);
  const saveEffect = source.match(/useEffect\(\s*\(\)\s*=>\s*\{if\(!cloudReady\|\|!game\)return;[\s\S]*?\},\[game,key,client,userId,cloudReady\]\);/)?.[0] ?? "";
  assert.ok(saveEffect, "simulator cloud-save effect should be present");
  assert.match(saveEffect, /saveTimer\.current=timer/);
  assert.match(saveEffect, /window\.clearTimeout\(timer\)/);
  assert.match(source, /if\(saveTimer\.current!==null\)\{window\.clearTimeout\(saveTimer\.current\);saveTimer\.current=null;\}/);
});
