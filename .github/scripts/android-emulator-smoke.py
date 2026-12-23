#!/usr/bin/env python3
"""Install, launch, and exercise the ORBITRA Android deep link on CI emulator."""
from __future__ import annotations

import subprocess
import sys
import time
from pathlib import Path

if len(sys.argv) != 2:
    raise SystemExit("usage: android-emulator-smoke.py <apk-path>")

apk = Path(sys.argv[1])
if not apk.is_file() or apk.stat().st_size == 0:
    raise SystemExit(f"APK missing or empty: {apk}")

SERIAL = "emulator-5554"

def run(*args: str, check: bool = True) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        ["adb", "-s", SERIAL, *args],
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        check=check,
    )

subprocess.run(["adb", "wait-for-device"], check=True)
for attempt in range(180):
    boot = run("shell", "getprop", "sys.boot_completed", check=False)
    if boot.returncode == 0 and boot.stdout.strip() == "1":
        break
    time.sleep(5)
else:
    run("logcat", "-d", "-t", "400", check=False)
    raise SystemExit("Emulator did not finish booting within 15 minutes.")

installed = False
for attempt in range(1, 4):
    print(f"APK install attempt {attempt}/3")
    result = run("install", "-r", str(apk), check=False)
    print(result.stdout)
    if result.returncode == 0 and "Success" in result.stdout:
        installed = True
        break
    subprocess.run(["adb", "kill-server"], check=False)
    time.sleep(2)
    subprocess.run(["adb", "start-server"], check=True)
    subprocess.run(["adb", "wait-for-device"], check=True)
    time.sleep(5)

if not installed:
    run("logcat", "-d", "-t", "600", check=False)
    raise SystemExit("APK installation failed after three attempts.")

run("shell", "monkey", "-p", "com.orbitra.ai", "1")
time.sleep(3)
deep_link = run(
    "shell", "am", "start", "-W", "-a", "android.intent.action.VIEW",
    "-d", "com.orbitra.ai://login-callback?code=smoke-test",
    "com.orbitra.ai",
)
print(deep_link.stdout)
time.sleep(5)
pid = run("shell", "pidof", "com.orbitra.ai", check=False)
if pid.returncode != 0 or not pid.stdout.strip():
    run("logcat", "-d", "-t", "600", check=False)
    raise SystemExit("ORBITRA process is not running after app and OAuth callback launch.")

print(f"ORBITRA Android install/launch/deep-link smoke test passed; PID {pid.stdout.strip()}.")
