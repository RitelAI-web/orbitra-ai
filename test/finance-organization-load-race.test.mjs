import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("finance report ignores stale responses after organization changes", async () => {
  const source = await readFile(new URL("../src/components/FinanceAnalytics.tsx", import.meta.url), "utf8");
  assert.match(source, /const loadRequest\s*=\s*useRef\(0\)/);
  assert.match(source, /const requestId=\+\+loadRequest\.current/);
  assert.match(source, /const requestedOrgId=orgId/);
  assert.match(source, /if\(requestId!==loadRequest\.current\)return/);
  assert.match(source, /return\(\)=>\{loadRequest\.current\+=1\}/);
  assert.match(source, /\.eq\("organization_id",requestedOrgId\)/);
});

test("finance report surfaces location query failures instead of silently rendering an empty branch list", async () => {
  const source = await readFile(new URL("../src/components/FinanceAnalytics.tsx", import.meta.url), "utf8");
  assert.match(source, /\{data:l,error:le\}/);
  assert.match(source, /if\(se\|\|ee\|\|le\)/);
});
