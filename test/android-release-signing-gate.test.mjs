import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const workflow = readFileSync(
  new URL("../.github/workflows/android-release.yml", import.meta.url),
  "utf8"
);

test("Android release publication is gated on all four signing secrets", () => {
  for (const secret of [
    "ORBITRA_ANDROID_KEYSTORE_BASE64",
    "ORBITRA_ANDROID_KEYSTORE_PASSWORD",
    "ORBITRA_ANDROID_KEY_ALIAS",
    "ORBITRA_ANDROID_KEY_PASSWORD"
  ]) {
    assert.ok(workflow.includes(`secrets.${secret}`), `missing signing secret: ${secret}`);
  }
  assert.match(workflow, /release_signing=false/);
  assert.match(workflow, /Signing secrets not configured; emulator validation will use debug APK and no distributable release will be published/);
});

test("unsigned debug output cannot be published as a signed release", () => {
  const guardedStep = (label) => {
    const index = workflow.indexOf(label);
    assert.notEqual(index, -1, `missing workflow step: ${label}`);
    const prefix = workflow.slice(Math.max(0, index - 1800), index);
    assert.match(prefix, /if:\\s*steps\\.signing\\.outputs\\.release_signing\\s*==\\s*['"]true['"]/,
      `step is not gated on successful release signing: ${label}`);
  };

  guardedStep("Publish direct signed APK download");
  guardedStep("Verify signed APK");
  guardedStep("softprops/action-gh-release@v2");
});
