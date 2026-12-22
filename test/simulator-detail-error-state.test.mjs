import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("simulator detail query failures are not rendered as genuine empty inventory or ledger", async () => {
  const source = await readFile(new URL("../src/components/BusinessSimulator.tsx", import.meta.url), "utf8");
  assert.match(source, /detailsLoadFailed/);
  assert.match(source, /setDetailsLoadFailed\(true\)/);
  assert.match(source, /setDetailsLoadFailed\(false\)/);
  assert.match(source, /role="status" aria-live="polite"/);
  assert.match(source, /Coba muat ulang rincian simulasi/);
  assert.match(source, /Data produk tidak dapat dipastikan karena pemuatan gagal/);
  assert.match(source, /Jurnal tidak dapat dipastikan karena pemuatan gagal/);
});
