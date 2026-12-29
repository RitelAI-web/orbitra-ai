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

def wait_for_android_services(attempts: int = 90) -> bool:
    """Wait until the booted emulator's package manager is responsive."""
    for _ in range(attempts):
        device = subprocess.run(
            ["adb", "get-state"],
            text=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            check=False,
        )
        if device.returncode == 0 and device.stdout.strip() == "device":
            package_service = run(
                "shell", "cmd", "package", "list", "packages", "android", check=False
            )
            if package_service.returncode == 0 and "package:android" in package_service.stdout:
                settings_service = run("shell", "settings", "get", "global", "device_provisioned", check=False)
                boot_animation = run("shell", "getprop", "init.svc.bootanim", check=False)
                if settings_service.returncode == 0 and settings_service.stdout.strip() in {"0", "1"} and boot_animation.returncode == 0 and boot_animation.stdout.strip() == "stopped":
                    return True
        time.sleep(2)
    return False


if not wait_for_android_services():
    run("logcat", "-d", "-t", "600", check=False)
    raise SystemExit("Emulator booted but Android package manager did not become responsive.")

installed = False
for attempt in range(1, 6):
    if not wait_for_android_services():
        print("Android services are temporarily unavailable; waiting before install retry.")
        continue
    print(f"APK install attempt {attempt}/5")
    result = run("install", "-r", str(apk), check=False)
    print(result.stdout)
    if result.returncode == 0 and "Success" in result.stdout:
        installed = True
        break
    # Do not restart adb while Android framework services are recovering.
    # Re-check device and package-manager readiness on the next attempt.

if not installed:
    run("logcat", "-d", "-t", "600", check=False)
    raise SystemExit("APK installation failed after five readiness-checked attempts.")

launched = False
for attempt in range(1, 6):
    if not wait_for_android_services():
        print("Android services are temporarily unavailable; waiting before launch retry.")
        continue
    print(f"App launch attempt {attempt}/5")
    launch = run("shell", "monkey", "-p", "com.orbitra.ai", "1", check=False)
    print(launch.stdout)
    if launch.returncode == 0:
        launched = True
        break
    time.sleep(3)

if not launched:
    run("logcat", "-d", "-t", "600", check=False)
    raise SystemExit("ORBITRA was installed but could not be launched after five readiness-checked attempts.")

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
