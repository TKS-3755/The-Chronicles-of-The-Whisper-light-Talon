"""Helpers for the tests: build the game once with the native compiler, run it on a scripted stream of keys."""
import os, re, shutil, subprocess, sys, tempfile
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ZOOMY = os.environ.get("ZOOMY") or os.path.join(os.path.dirname(ROOT), "zoomy", "zoomy.py")
GAME = os.path.join(ROOT, "game", "whisper_light_talon.zmy")
ANSI = re.compile(r"\x1b\[[0-9;]*m")
_exe = None

def build():
    global _exe
    if _exe: return _exe
    d = tempfile.mkdtemp(prefix="wlt_test_")
    _exe = os.path.join(d, "game")
    r = subprocess.run([sys.executable, ZOOMY, GAME, os.environ.get("WLT_BACKEND", "--native"), "-o", _exe], capture_output=True, text=True)
    if r.returncode: sys.exit("build failed:\n" + r.stdout + r.stderr)
    return _exe

def run(home, keys, timeout=120, size=None):
    """Run the game with `keys` on stdin (one string). Returns (list of 25-line frames, raw text, return code)."""
    size = size or (76, 25)
    env = dict(os.environ, WLT_HOME=home, WLT_TEST_SEED="12345", WLT_COLUMNS=str(size[0]), WLT_ROWS=str(size[1]))
    p = subprocess.run([build()], input=keys, capture_output=True, text=True, env=env, timeout=timeout)
    raw = ANSI.sub("", p.stdout)
    lines = raw.split("\n")
    step = size[1] if size else 25
    frames = ["\n".join(lines[i:i + step]) for i in range(0, len(lines), step)]
    return frames, raw + p.stderr, p.returncode

def fresh_home():
    return tempfile.mkdtemp(prefix="wlt_home_")

START = "n\nn\n"            # no colour, new story (the name is asked in the story; Enter keeps Colet)
def box_text(frame):
    return "\n".join(l for l in frame.split("\n") if l.startswith("║"))

class T:
    ok = bad = 0
    @staticmethod
    def check(name, cond, detail=""):
        if cond: T.ok += 1
        else:
            T.bad += 1; print("FAIL", name, detail)
    @staticmethod
    def done():
        print("%d passed, %d failed" % (T.ok, T.bad)); return 1 if T.bad else 0
