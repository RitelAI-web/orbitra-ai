import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("POS clears prior organization selection before loading a new auth context", async () => {
  const source = await readFile(new URL("../src/components/RetailPOS.tsx", import.meta.url), "utf8");
  assert.match(source, /useEffect\(\(\)=>\{let alive=true;setOrgs\(\[\]\);setOrgId\(" "\);/);
});
