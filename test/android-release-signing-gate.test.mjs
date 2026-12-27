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
    const stepStart = workflow.lastIndexOf("      - name:", index);
    const nextStep = workflow.indexOf("\n      - name:", index);
    const step = workflow.slice(stepStart, nextStep === -1 ? workflow.length : nextStep);
    assert.match(step, /\n        if:\s*steps\.signing\.outputs\.release_signing\s*==\s*['"]true['"]/,
      `step is not gated on successful release signing: ${label}`);
  };

  guardedStep("Publish direct signed APK download");
  guardedStep("Verify signed APK when release signing is configured");
  guardedStep("softprops/action-gh-release@v2");
});

test("Android readiness summary does not read APK outputs before the APK build step", () => {
  const start = workflow.indexOf("      - name: Summarize Android signing readiness");
  assert.notEqual(start, -1, "missing signing readiness summary");
  const end = workflow.indexOf("\n      - name:", start + 1);
  const summary = workflow.slice(start, end === -1 ? workflow.length : end);
  assert.doesNotMatch(summary, /steps\\.apk\\.outputs/);
  assert.match(summary, /Signing configuration: complete/);
  assert.match(summary, /Build mode: debug validation only/);
  assert.ok(workflow.indexOf("      - name: Build installable Android APK") > start,
    "APK build must remain downstream of the signing configuration summary");
});
