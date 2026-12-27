import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const app = readFileSync(new URL("../src/App.tsx", import.meta.url), "utf8");

test("subscription lookup failures fail closed instead of granting paid features", () => {
  assert.match(app, /Paket organisasi belum dapat diverifikasi\. Fitur berbayar dikunci sementara\./);
  assert.match(app, /plan_code:\s*"unverified"[^\n]*status:\s*"inactive"[^\n]*features:\s*\{\}/);
  assert.match(app, /entitlement\?\.status !== "active" \|\| entitlement\.features\?\./);
});

test("unaffiliated accounts receive only the explicit free-tier feature set", () => {
  assert.match(app, /plan_code:\s*"free"[^\n]*plan_name:\s*"Free"[^\n]*features:\s*\{\s*academy:\s*true,\s*simulator_basic:\s*true\s*\}/);
});

test("feature navigation waits for entitlement verification before rendering a module", () => {
  assert.match(app, /entitlementLoading \? \(/);
  assert.match(app, /Memeriksa hak paket organisasi/);
});
