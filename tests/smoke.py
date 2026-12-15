"""Plays the whole game with random choices and checks it ends without a runtime error. Also checks the generated file is up to date."""
import os, random, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

r = subprocess.run([sys.executable, os.path.join(ROOT, "engine", "build.py"), "--check"], capture_output=True, text=True)
T.check("the generated game is up to date", r.returncode == 0, r.stdout)
seen_cards = set()
for seed in range(1, int(os.environ.get("SMOKE_RUNS", "6")) + 1):
    rng = random.Random(seed)
    stream = START + "".join("%d\na\n" % rng.randint(1, 4) for _ in range(5000))
    home = fresh_home()
    frames, raw, rc = run(home, stream)
    T.check("seed %d: no runtime error" % seed, "runtime error" not in raw and rc == 0, raw[-200:])
    T.check("seed %d: reaches the end of the story" % seed, any("THE STORY SO FAR IS ENDED" in f for f in frames))
    T.check("seed %d: the dialogue never overflows the box" % seed, all(all(len(l) <= 76 for l in f.split("\n")) for f in frames))
sys.exit(T.done())
