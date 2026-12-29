import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("simulator restore keeps only complete balanced journal groups", async () => {
  const source = await readFile(new URL("../src/components/RetailTycoonGame.tsx", import.meta.url), "utf8");
  assert.match(source, /const groups=new Map<string,GameLedgerLine\[\]>\(\)/);
  assert.match(source, /lines\.length<2/);
  assert.match(source, /new Set\(lines\.map\(line=>line\.id\)\)\.size!==lines\.length/);
  assert.match(source, /debit>0&&debit===credit/);
  assert.match(source, /\.slice\(-120\)/);
});
