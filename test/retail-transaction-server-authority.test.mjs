import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const pos = readFileSync(new URL("../src/components/RetailPOS.tsx", import.meta.url), "utf8");
const simulator = readFileSync(new URL("../src/components/BusinessSimulator.tsx", import.meta.url), "utf8");

test("POS checkout delegates authoritative pricing and stock checks to the database RPC", () => {
  assert.match(pos, /client\.rpc\("complete_retail_sale"/);
  assert.match(pos, /p_organization_id:\s*orgId/);
  assert.match(pos, /p_location_id:\s*locationId/);
  assert.match(pos, /p_items:\s*cart\.map\(x=>\(\{product_id:x\.product\.id,quantity:x\.quantity\}\)\)/);
  assert.match(pos, /p_payment_method:\s*paymentMethod/);
});

test("retail simulator writes transactions through its atomic database RPC", () => {
  assert.match(simulator, /client\.rpc\("apply_simulation_transaction"/);
  assert.match(simulator, /p_simulation_id:\s*active\.id/);
  assert.match(simulator, /p_transaction_type:\s*kind/);
  assert.match(simulator, /p_amount:\s*amount/);
});
