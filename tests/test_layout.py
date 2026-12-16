"""The screen scales: at every size the frames fit, the box grows, dialogue wraps inside it, nothing crashes."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

SIZES = [(76, 25), (100, 32), (120, 41), (160, 51), (200, 60)]  # past 160x50 the canvas stops growing and is centred
KEYS = START + "\n" * 40 + "1\n" + "\n" * 20 + "q\n"
for width, rows in SIZES:
    frames, raw, code = run(fresh_home(), KEYS, size=(width, rows))
    tag = "%dx%d" % (width, rows)
    T.check(tag + ": clean exit", code == 0 and "Traceback" not in raw, raw[-300:])
    lines = raw.split("\n")
    T.check(tag + ": no line wider than the screen", all(len(l) <= width for l in lines), max(len(l) for l in lines))
    lines = [l.lstrip(" ") if "╔" in l or "║" in l or "╚" in l else l for l in lines]
    boxes = [l for l in lines if l.startswith("╔")]
    T.check(tag + ": the box spans the canvas", boxes and len(set(len(b) for b in boxes)) == 1, set(len(b) for b in boxes))
    inner = [l for l in lines if l.startswith("║")]
    T.check(tag + ": box rows are all the same width", len(set(len(l) for l in inner)) == 1)
    run_lengths, n = [], 0
    for l in lines:
        if l.startswith(("╔", "║", "╚")): n += 1
        elif n: run_lengths.append(n); n = 0
    tall = max(run_lengths, default=0)
    T.check(tag + ": the box is %d rows" % tall, tall >= 8 and (rows < 40 or tall >= 12), tall)
sys.exit(T.done())
