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


# ---------------------------------------------------------------- a bot that plays the game, reading each screen it is shown
import queue, random, threading, time
class Bot:
    """Starts the game and plays it by reading the last screen: walks to a random person or doorway on a map, presses Enter
    through talk, picks random choices, attacks in fights. Returns when the story ends (or after `limit` inputs)."""
    BLOCKED = {"/\\", "\u2592\u2592", "\u2593\u2593", "~~", "\u2592\u2591", "\u2591\u2592", "<>", "??", "[]"}
    def __init__(self, home, seed=1, size=(76, 25), env=None):
        e = dict(os.environ, WLT_HOME=home, WLT_TEST_SEED=str(12345 + seed), WLT_COLUMNS=str(size[0]), WLT_ROWS=str(size[1]))
        e.update(env or {})
        self.size, self.rng, self.log = size, random.Random(seed), []
        self.p = subprocess.Popen([build()], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, env=e)
        self.q = queue.Queue()
        threading.Thread(target=self._pump, daemon=True).start()
        self.buffer = ""; self.error = None
    def _pump(self):
        while True:
            b = self.p.stdout.read1(65536)
            if not b: self.q.put(None); return
            self.q.put(b)
    def read(self, settle=0.02):
        got = b""
        while True:
            try: b = self.q.get(timeout=settle if got else 2.0)
            except queue.Empty: break
            if b is None: break
            got += b
        text = ANSI.sub("", got.decode("utf-8", "replace"))
        self.buffer += text
        if "runtime error" in text: self.error = text
        return text
    def send(self, line):
        try:
            self.p.stdin.write((line + "\n").encode()); self.p.stdin.flush()
        except BrokenPipeError: pass
    def last_frame(self, text):
        lines = text.split("\n")
        return lines[-(self.size[1] + 1):]
    def path_to(self, rows, glyphs=("&!",), nearest=False):
        # rows: screen rows 1..; cells are two characters wide
        grid = [r.ljust(self.size[0]) for r in rows]
        hero = None; goals = []
        for y, r in enumerate(grid):
            for x in range(0, len(r) - 1, 2):
                t = r[x:x + 2]
                if t == "@@": hero = (x // 2, y)
                if t in glyphs: goals.append((x // 2, y))
        if not hero or not goals: return None
        from collections import deque
        prev = {hero: None}; dq = deque([hero]); goal_set = set(goals); reached = []
        while dq:
            c = dq.popleft()
            for dx, dy, ch in ((0, -1, "w"), (0, 1, "s"), (-1, 0, "a"), (1, 0, "d")):
                n = (c[0] + dx, c[1] + dy)
                if n in prev or not (0 <= n[1] < len(grid)) or not (0 <= n[0] < len(grid[0]) // 2): continue
                tile = grid[n[1]][n[0] * 2:n[0] * 2 + 2]
                if n in goal_set: prev[n] = (c, ch); reached.append(n); continue
                if tile in self.BLOCKED or tile.startswith("$") or tile == "&!": continue
                prev[n] = (c, ch); dq.append(n)
        if not reached: return None
        n = reached[0] if nearest else self.rng.choice(reached); steps = []
        while prev[n]: n, ch = prev[n][0], prev[n][1]; steps.append(ch)
        return "".join(reversed(steps))
    def play(self, limit=20000, stop=None):
        text = self.read(); sent = 0
        # colour? new story?
        while sent < limit:
            frame = self.last_frame(self.buffer)
            body = "\n".join(frame)
            if self.p.poll() is not None and self.q.empty(): break
            if "THE STORY SO FAR" in self.buffer[-3000:].upper(): return "ended"
            if stop and stop(body): return "stopped"
            if "WASD walk" in body:
                path = self.path_to(frame[1:self.size[1] - 3])
                keys = path if path else "".join(self.rng.choice("wasd") for _ in range(6))
            elif "[A] Swing" in body: keys = "a"
            elif "Type the number" in body: keys = str(self.rng.randint(1, 4))
            elif "Does your terminal show colour" in body: keys = "n"
            elif "Begin a new story" in body: keys = "n"
            else: keys = ""
            self.buffer = ""; self.send(keys); sent += 1
            self.read()
        return "limit"
    def close(self):
        try: self.p.kill()
        except Exception: pass

    # ---- helpers for scripted checks
    def screen(self): return "\n".join(self.last_frame(self.buffer))
    def press(self, keys):
        self.buffer = ""; self.send(keys); self.read(); return self.screen()
    def walk_to(self, glyph, tries=60):
        """walk (fighting whatever turns up) until the next screen after bumping `glyph` is no longer the plain map"""
        for _ in range(tries):
            body = self.screen()
            if "[A] Swing" in body: self.press("a"); continue
            if "You open the chest" in body or "DUNNOCK" in body or "LARDER" in body: return body
            if "WASD walk" not in body: self.press("\n"); continue
            rows = self.last_frame(self.buffer)[1:self.size[1] - 3]
            path = self.path_to(rows, (glyph,), nearest=True)
            if path is None: return None
            self.press(path)
        return None
