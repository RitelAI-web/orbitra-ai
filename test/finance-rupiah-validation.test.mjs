import test from "node:test";
import assert from "node:assert/strict";
import { parseRupiahAmount } from "../src/lib/finance-validation.ts";

test("accepts positive whole rupiah amounts and surrounding whitespace", () => {
  assert.equal(parseRupiahAmount("1"), 1);
  assert.equal(parseRupiahAmount("250000"), 250000);
  assert.equal(parseRupiahAmount(" 9000 "), 9000);
  assert.equal(parseRupiahAmount("9007199254740991"), Number.MAX_SAFE_INTEGER);
});

test("rejects zero, negative, fractional and formatted amounts", () => {
  for (const value of ["", " ", "0", "00", "-1", "+1", "1.5", "1,000", "1.000", "1e3", "NaN", "Infinity"]) {
    assert.equal(parseRupiahAmount(value), null, JSON.stringify(value));
  }
});

test("rejects unsafe integers and non-ASCII numeric lookalikes", () => {
  for (const value of ["9007199254740992", "999999999999999999999", "１２３", "١٢٣"]) {
    assert.equal(parseRupiahAmount(value), null, JSON.stringify(value));
  }
});
