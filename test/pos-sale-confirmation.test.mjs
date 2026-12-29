import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("POS only clears the cart after the atomic sale RPC returns a valid sale id", async () => {
  const source = await readFile(new URL("../src/components/RetailPOS.tsx", import.meta.url), "utf8");
  assert.match(source, /if\(!row\|\|typeof row\.sale_id!==\"string\"\|\|!row\.sale_id\.trim\(\)\)throw new Error/);
  assert.match(source, /setReceipt\(row\.sale_id\);setNotice\("Transaksi berhasil/);
  assert.ok(source.indexOf("throw new Error(\"Server tidak mengembalikan ID transaksi") < source.indexOf("setCart([])"));
});
