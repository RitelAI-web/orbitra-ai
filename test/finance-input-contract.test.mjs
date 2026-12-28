import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const source = readFileSync(new URL("../src/components/FinanceAnalytics.tsx", import.meta.url), "utf8");

test("rupiah entry preserves raw digits for strict shared parsing", () => {
  assert.match(source, /type="text" inputMode="numeric" pattern="\[0-9\]\*" maxLength=\{16\}/);
  assert.match(source, /parseRupiahAmount\(amount\)===null/);
});

test("expense submit remains scoped to a location in the selected organization", () => {
  assert.match(source, /locations\.some\(location=>location\.id===locationId\)/);
  assert.match(source, /organization_id:orgId,location_id:locationId/);
});
