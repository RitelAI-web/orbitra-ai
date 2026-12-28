import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("retail tycoon clearly separates educational game balances from operational books", async () => {
  const source = await readFile(new URL("../src/components/RetailTycoonGame.tsx", import.meta.url), "utf8");
  assert.match(source, /Mode simulasi edukasi/);
  assert.match(source, /retail_tycoon_saves/);
  assert.match(source, /tidak mengubah POS, persediaan, kas, atau buku besar operasional organisasi/);
});
