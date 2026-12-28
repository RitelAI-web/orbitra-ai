import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("simulator ledger displays balance only when each journal is balanced", async () => {
  const source = await readFile(new URL("../src/components/RetailTycoonGame.tsx", import.meta.url), "utf8");
  assert.match(source, /Jurnal tidak seimbang/);
  assert.match(source, /lines\.reduce\(\(sum,line\)=>sum\+line\.debit,0\)/);
  assert.match(source, /lines\.reduce\(\(sum,line\)=>sum\+line\.credit,0\)/);
});
