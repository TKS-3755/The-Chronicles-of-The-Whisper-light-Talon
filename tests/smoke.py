#!/usr/bin/env python3
"""Smoke test: the generated game is up to date, builds to a native program with the Zoomy compiler, and survives random key presses.
Zoomy is found through the ZOOMY environment variable (path to zoomy.py) or at ../zoomy/zoomy.py."""
import os, random, subprocess, sys, tempfile
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ZOOMY = os.environ.get("ZOOMY") or os.path.join(ROOT, "..", "zoomy", "zoomy.py")
GAME = os.path.join(ROOT, "game", "ascii_rpg_engine.zmy")
if not os.path.exists(ZOOMY): sys.exit("Zoomy not found: set ZOOMY=/path/to/zoomy.py (https://github.com/TKS-3755/zoomy)")
r = subprocess.run([sys.executable, os.path.join(ROOT, "engine", "build.py"), "--check"], capture_output=True, text=True)
if r.returncode: sys.exit("FAIL: " + r.stdout + r.stderr)
with tempfile.TemporaryDirectory() as t:
    exe = os.path.join(t, "game")
    b = subprocess.run([sys.executable, ZOOMY, GAME, "-o", exe, "--native"], capture_output=True, text=True)
    if b.returncode or "ELF" not in b.stdout: sys.exit("FAIL: did not build natively: " + (b.stdout + b.stderr)[-300:])
    rnd = random.Random(7)
    for _ in range(10):
        keys = "".join(rnd.choice("xxclltbipwheasr1234") for _ in range(300))
        out = subprocess.run([exe], input=keys.encode(), capture_output=True, timeout=120).stdout.decode(errors="replace")
        if "runtime error" in out: sys.exit("FAIL: runtime error\n" + out[-300:])
print("ok")
