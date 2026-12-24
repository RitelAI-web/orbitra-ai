import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("simulator disables stock purchase for fractional or non-positive quantities", async () => {
  const source = await readFile(new URL("../src/components/BusinessSimulator.tsx", import.meta.url), "utf8");
  assert.match(source, /async function movement\(kind:"purchase"\|"sale"\).*?Number\.isSafeInteger\(Number\(qty\)\)/s);
  assert.match(source, /disabled=\{busy\|\|!selectedProduct\|\|!Number\.isSafeInteger\(Number\(qty\)\)\|\|Number\(qty\)<=0\} onClick=\{\(\)=>void movement\("purchase"\)\}/);
});

test("simulator rejects zero-cost products and invalidates in-flight list loads on unmount", async () => {
  const source = await readFile(new URL("../src/components/BusinessSimulator.tsx", import.meta.url), "utf8");
  assert.match(source, /Number\(cost\)<=0/);
  assert.match(source, /disabled=\{busy\|\|!name\.trim\(\)\|\|!Number\.isSafeInteger\(Number\(cost\)\)\|\|Number\(cost\)<=0\|\|!Number\.isSafeInteger\(Number\(price\)\)\|\|Number\(price\)<=0\}/);
  assert.match(source, /return\(\)=>\{alive=false;simsRequest\.current\+\+\}/);
});

test("simulator rejects fractional and unsafe cash tender before sale", async () => {
  const source = await readFile(new URL("../src/components/BusinessSimulator.tsx", import.meta.url), "utf8");
  assert.match(source, /!Number\\.isSafeInteger\\(Number\\(tender\\)\\)\\|\\|Number\\(tender\\)<amount/);
});
