import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

test("mobile navigation drawer is keyboard dismissible and scroll safe", async () => {
  const app = await readFile(new URL("../src/App.tsx", import.meta.url), "utf8");
  assert.match(app, /if \(!mobileMenu\) return;/);
  assert.match(app, /document\.body\.style\.overflow = "hidden"/);
  assert.match(app, /if \(event\.key === "Escape"\) setMobileMenu\(false\)/);
  assert.match(app, /window\.removeEventListener\("keydown", handleKeyDown\)/);
  assert.match(app, /aria-expanded=\{mobileMenu\}/);
  assert.match(app, /aria-controls="orbitra-mobile-navigation"/);
  assert.match(app, /<aside id="orbitra-mobile-navigation"/);
});
