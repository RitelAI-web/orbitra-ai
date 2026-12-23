import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");

test("POS resets payment selection when the active organization changes", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /setCart\(\[\]\);setReceipt\(""?\);setPaymentMethod\("cash"\)/);
});

test("simulator resets payment and expense drafts when switching simulations", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(simulator, /setChosen\("?"?\);setQty\("10"\);setTender\("0"\);setPaymentMethod\("cash"\);setExpense\("?"?\);setExpenseAmount\("?"?\)/);
});
