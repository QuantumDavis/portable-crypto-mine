#!/usr/bin/env python3
"""Device search: determine which installer/launcher this machine needs.
Runs at download/first-run. Prints OS, arch, CPU, and the exact miner slot + launcher.
Owner-authorized machines only."""
import platform, os, sys
os_name = platform.system()  # Windows / Darwin / Linux
arch = platform.machine().lower()
cpu = platform.processor() or "unknown"
cores = os.cpu_count()
is_termux = "com.termux" in os.environ.get("PREFIX","") or os.path.exists("/data/data/com.termux")
if is_termux: slot, launcher, binary = "android", "start-mine-termux.sh", "miner/android/xmrig"
elif os_name == "Windows": slot, launcher, binary = "windows", "start-mine.bat", r"miner\windows\xmrig.exe"
elif os_name == "Darwin": slot, launcher, binary = "macos", "start-mine.sh", "miner/macos/xmrig"
elif os_name == "Linux": slot, launcher, binary = "linux", "start-mine.sh", "miner/linux/xmrig"
else: slot, launcher, binary = "unknown", "none", "none"
arm = arch in ("arm64","aarch64","armv7l")
print(f"OS: {os_name} | Arch: {arch} | CPU: {cpu} | Cores: {cores}")
print(f"Installer slot: miner/{slot}/  (official XMRig {'ARM64' if arm else 'x64'} build for {slot})")
print(f"Launcher: {launcher}")
print(f"Binary present: {os.path.exists(binary)} ({binary})")
print(f"Config present: {os.path.exists('config.json')}")
if slot=="unknown": sys.exit(1)
