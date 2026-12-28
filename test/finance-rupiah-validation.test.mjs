import test from "node:test";
import assert from "node:assert/strict";
import { parseRupiahAmount } from "../src/lib/finance-validation.ts";

test("accepts positive whole rupiah amounts", () => {
  assert.equal(parseRupiahAmount("1"), 1);
  assert.equal(parseRupiahAmount("250000"), 250000);
  assert.equal(parseRupiahAmount(" 9000 "), 9000);
});

test("rejects fractional, signed, exponent and malformed amounts", () => {
  for (const value of ["", "0", "-1", "+1", "1.5", "1,000", "1e3", "NaN", "Infinity"]) {
    assert.equal(parseRupiahAmount(value), null, value);
  }
});

test("rejects values outside JavaScript safe integer range", () => {
  assert.equal(parseRupiahAmount("9007199254740992"), null);
});
