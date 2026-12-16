"""The one-save rule: autosave, resume, no restoring older copies, no tampering, wipe needs the word."""
import os, shutil, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

SAVE, LEDGER = ".whisper_light_talon_save", ".whisper_light_talon_ledger"

# ---- a new story saves itself before the first step; quitting keeps it
home = fresh_home()
frames, raw, rc = run(home, START + "\n\n\nq\n")
T.check("a save file appears", os.path.exists(os.path.join(home, SAVE)))
T.check("a ledger file appears", os.path.exists(os.path.join(home, LEDGER)))
last_story = [f for f in frames if "╔══[" in f][-1] if any("╔══[" in f for f in frames) else frames[-2]

# ---- the hero is named in the story: a typed name sticks (and survives a resume), blank keeps Colet
def said_by_odren(raw, name): return ("%s. Good." % name) in raw
named_keys = START + "\n" * 6 + "Wren\n" + "\n" + "q\n"
h = fresh_home()
fr, raw, rc = run(h, named_keys)
T.check("a typed name is used by Odren", said_by_odren(raw, "Wren"))
fr, raw, rc = run(h, "n\nc\n\n\n\n\nq\n")
T.check("the typed name survives a resume", "Wren" in raw and "Colet" not in raw)
fr, raw, rc = run(fresh_home(), START + "\n" * 6 + "\n" * 4 + "q\n")
T.check("a blank name keeps Colet", said_by_odren(raw, "Colet"))

# ---- continuing lands on the same page
frames2, raw2, rc2 = run(home, "n\nc\nq\n")
shown = [f for f in frames2 if "[C] Continue" in f]
T.check("the title offers Continue and Wipe, not New", bool(shown) and "[N] Begin" not in shown[0] and "[W] Wipe" in shown[0])
story2 = [f for f in frames2 if "▼" in f]
T.check("resume shows a story page", len(story2) >= 1)

# ---- an older copy put back over a newer save is refused
home = fresh_home()
run(home, START + "\n\n\nq\n")
old_save = open(os.path.join(home, SAVE)).read()
run(home, "n\nc\n\n\n\n\n\nq\n")                      # play on: the serial number rises
newer = open(os.path.join(home, SAVE)).read()
T.check("the save changed as the story moved", old_save != newer)
open(os.path.join(home, SAVE), "w").write(old_save)    # put the old copy back
frames, raw, rc = run(home, "n\nc\nq\n")
T.check("restoring an older save is refused", any("cannot be used" in f for f in frames))
T.check("the refused save offers only wipe or quit", not any("[C] Continue" in f for f in frames))

# ---- a hand-edited save is refused
home = fresh_home()
run(home, START + "\n\n\nq\n")
path = os.path.join(home, SAVE)
text = open(path).read().split(",")
text[10] = str(int(text[10]) + 1)                     # raise the level by hand
open(path, "w").write(",".join(text))
frames, raw, rc = run(home, "n\nq\n")
T.check("an edited save is refused", any("cannot be used" in f for f in frames))

# ---- wipe needs the word WIPE
home = fresh_home()
run(home, START + "\n\n\nq\n")
frames, raw, rc = run(home, "n\nw\nwipe\nq\n")
T.check("a lower-case wipe is refused", os.path.exists(os.path.join(home, SAVE)))
frames, raw, rc = run(home, "n\nw\nWIPE\nq\n")
T.check("typing WIPE deletes the save", not os.path.exists(os.path.join(home, SAVE)) and not os.path.exists(os.path.join(home, LEDGER)))
T.check("after a wipe the title offers a new story", any("[N] Begin" in f for f in frames))

# ---- a fight resumes where it was, with the same dice
home = fresh_home()
# play (random choices, fixed seed) until the first battle screen is on the stream
import random
rng = random.Random(7)
stream = START + "".join("%d\na\n" % rng.randint(1, 4) for _ in range(400))
frames, raw, rc = run(home, stream)
T.check("the opening plays to its end without an error", "runtime error" not in raw and rc == 0, raw[-300:])
T.check("the finished story keeps its save", os.path.exists(os.path.join(home, SAVE)))
frames, raw, rc = run(home, "n\nc\n\nq\n")
T.check("continuing a finished story shows the ending card", any("THE STORY SO FAR IS ENDED" in f for f in frames))

# ---- quitting in the middle of a fight changes nothing: same screen, same dice
rng = random.Random(7)
lines = (START + "".join("%d\na\n" % rng.randint(1, 4) for _ in range(400))).split("\n")
home = fresh_home()
frames, raw, rc = run(home, "\n".join(lines))
fight_at = [i for i, f in enumerate(frames) if "[A] Swing" in f]
T.check("the sample run meets a fight", bool(fight_at))
if fight_at:
    k = [i for i in fight_at if lines[i] == "a" and i > fight_at[0]][0]   # a battle screen where the next key is a swing
    home2 = fresh_home()
    cut = "\n".join(lines[:k]) + "\nq\n"
    frames_a, raw_a, rc_a = run(home2, cut)
    frames_b, raw_b, rc_b = run(home2, "n\nc\na\nq\n")
    battle_b = [f for f in frames_b if "[A] Swing" in f]
    T.check("continuing lands on a battle screen", len(battle_b) >= 2, str(len(battle_b)))
    if len(battle_b) >= 2:
        T.check("the resumed fight shows the same round", battle_b[0].split("\n")[:17] == frames[k].split("\n")[:17], "picture differs")
        T.check("the next blow lands exactly as it did the first time", battle_b[1] == frames[k + 1], "dice differ")
sys.exit(T.done())
