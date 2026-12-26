import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const source = readFileSync(new URL("../src/components/RetailPOS.tsx", import.meta.url), "utf8");
const match = source.match(/function hasSafeCartTotal\(items:Cart\[\]\)\{([\s\S]*?)\n\}/);
assert.ok(match, "RetailPOS must expose the pure safe-cart validation contract");

const hasSafeCartTotal = new Function("items", match[1]);

const item = (selling_price, quantity) => ({
  product: { selling_price },
  quantity
});

test("POS accepts only positive safe integer line items and totals", () => {
  assert.equal(hasSafeCartTotal([]), true);
  assert.equal(hasSafeCartTotal([item(12500, 2)]), true);
  assert.equal(hasSafeCartTotal([item(12500, 2), item(5000, 1)]), true);
});

test("POS rejects zero, negative, fractional and non-numeric values", () => {
  for (const invalid of [0, -1, 1.5, NaN, Infinity, "not-a-price"]) {
    assert.equal(hasSafeCartTotal([item(invalid, 1)]), false);
  }
  for (const invalid of [0, -1, 1.5, NaN, Infinity]) {
    assert.equal(hasSafeCartTotal([item(1000, invalid)]), false);
  }
});

test("POS rejects unsafe multiplication and accumulated total overflow", () => {
  assert.equal(hasSafeCartTotal([item(Number.MAX_SAFE_INTEGER, 2)]), false);
  assert.equal(hasSafeCartTotal([item(Number.MAX_SAFE_INTEGER - 2, 1), item(10, 1)]), false);
});
