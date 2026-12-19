"""Plays the whole game with a bot that reads each screen (walks the maps to people and doorways, picks random choices, fights) and checks it
reaches the end of Act One without a runtime error. Also checks the generated file is up to date."""
import os, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

r = subprocess.run([sys.executable, os.path.join(ROOT, "engine", "build.py"), "--check"], capture_output=True, text=True)
T.check("the generated game is up to date", r.returncode == 0, r.stdout)
for seed in range(1, int(os.environ.get("SMOKE_RUNS", "6")) + 1):
    bot = Bot(fresh_home(), seed=seed)
    result = bot.play(limit=6000)
    T.check("seed %d: no runtime error" % seed, bot.error is None, bot.error or "")
    T.check("seed %d: reaches the end of the story" % seed, result == "ended", result)
    T.check("seed %d: the screen never overflows" % seed, all(len(l) <= 76 for l in bot.buffer.split("\n")))
    bot.close()
sys.exit(T.done())
