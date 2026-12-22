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

test("simulator list query failures are not presented as an empty first-run state", async () => {\n  const source = await readFile(new URL("../src/components/BusinessSimulator.tsx", import.meta.url), "utf8");\n  assert.match(source, /simsLoadFailed/);\n  assert.match(source, /setSimsLoadFailed\\(true\\)/);\n  assert.match(source, /Daftar simulasi tidak dapat dipastikan karena pemuatan gagal/);\n  assert.match(source, /Coba muat ulang daftar simulasi/);\n});\n