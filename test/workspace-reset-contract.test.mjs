import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");

test("POS resets payment selection when the active organization changes", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /setCart\(\[\]\);setReceipt\(""?\);setPaymentMethod\("cash"\)/);
});

test("simulator resets payment and expense drafts when switching simulations", async () => {
  const simulator = await read("src/components/BusinessSimulator.tsx");
  assert.match(simulator, /setChosen\("?"?\);setQty\("10"\);setTender\("0"\);setPaymentMethod\("cash"\);setExpense\("?"?\);setExpenseAmount\("?"?\)/);
});

test("POS ignores a history reload response after the active workspace changes", async () => {
  const pos = await read("src/components/RetailPOS.tsx");
  assert.match(pos, /historyRequest=useRef\(0\)/);
  assert.match(pos, /const requestId=\+\+historyRequest\.current;const requestedOrgId=orgId/);
  assert.match(pos, /if\(requestId!==historyRequest\.current\)return/);
});

test("Android emulator smoke test waits for package-manager readiness without restarting adb", async () => {
  const smoke = await read(".github/scripts/android-emulator-smoke.py");
  assert.match(smoke, /def wait_for_android_services/);
  assert.match(smoke, /cmd", "package", "list", "packages", "android"/);
  assert.doesNotMatch(smoke, /adb", "kill-server"/);
});
