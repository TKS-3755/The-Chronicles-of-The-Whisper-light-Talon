#!/usr/bin/env python3
"""Builds game/whisper_light_talon.zmy from:
    engine/talon.template.zmy      the engine (Zoomy)
    engine/ascii_rpg_art.py        the pictures
    story/*.story                  the story scripts (see docs/STORY_SCRIPT.md)

Why a build script?  The engine keeps pictures, text and the story in arrays, and an array item has to be set one
row at a time with a numeric index.  The script numbers everything for you, turns the
story scripts into a table of steps, and writes the names (sprite_hero, scene_kitchen, flag_odren_bond, ...) the engine uses.

Run:  python3 engine/build.py            (writes the .zmy)
      python3 engine/build.py --check    (is the .zmy up to date?)
"""
import glob, os, re, sys, textwrap
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE); sys.path.insert(0, HERE)
from ascii_rpg_art import SPRITES
import world as worldlib

OUT = os.path.join(ROOT, "game", "whisper_light_talon.zmy")
OPS = ["stage", "say", "ask", "goto", "set", "add", "ifge", "iflt", "ifeq", "fight", "card", "heal", "ending", "setg", "addg", "name", "roam"]
SCENES = ["fen", "kitchen", "yard_day", "yard_dusk", "yard_night", "square", "hearth_house", "forge", "lane", "cellar", "dark", "bean_field", "market", "woods", "fair_dusk"]
GLOBAL_NAMES = {"cordials": 0, "coin": 1, "weapon": 2, "coat": 3, "grains": 4}
SAVE_FIXED = 56          # numbers in the save before the story flags (see save_the_game in the template)

def esc(text):
    return text.replace("\\", "\\\\").replace('"', '\\"').replace("{", "\\{").replace("}", "\\}")

def fail(where, message):
    sys.exit("story error at %s: %s" % (where, message))

# ------------------------------------------------------------------ pieces (lines of text the engine puts on the canvas)
pieces, piece_names = [], {}
def piece(text, name=None):
    pieces.append(text)
    if name: piece_names[name] = len(pieces) - 1
    return len(pieces) - 1

# ------------------------------------------------------------------ read the story scripts
speakers, flags, enemies, labels, ops, choices = {}, {}, {}, {}, [], []
speaker_order, enemy_order = [], []
sprite_names = list(SPRITES)
sprite_width = {n: max(len(r) for r in SPRITES[n][1]) for n in sprite_names}

def sprite_ref(token, where):
    token = "hero" if token == "col" else token
    if token not in SPRITES: fail(where, "no sprite called %r" % token)
    return sprite_names.index(token)

def flag_ref(name, where):
    if name not in flags: fail(where, "flag %r is not declared (add a 'flag %s' line)" % (name, name))
    return flags[name]

def emit(op, a=0, b=0, c=0, d=0, **fixups):
    ops.append({"op": OPS.index(op), "a": a, "b": b, "c": c, "d": d, "fix": fixups})
    return len(ops) - 1

story_files = sorted(glob.glob(os.path.join(ROOT, "story", "*.story")))
if not story_files: sys.exit("no story/*.story files found")

all_lines = []
for path in story_files:
    for number, raw in enumerate(open(path, encoding="utf-8").read().split("\n"), 1):
        all_lines.append((os.path.basename(path), number, raw))

# pass one: declarations (so a script can use a flag, speaker or enemy before the file that declares it)
for file, number, raw in all_lines:
    line = raw.strip(); where = "%s:%d" % (file, number)
    if line.startswith("flag "):
        for name in line[5:].split():
            if name in flags: fail(where, "flag %r declared twice" % name)
            flags[name] = len(flags)
    elif line.startswith("speaker "):
        m = re.match(r'speaker (\w+) "(.*)" (\w+)$', line)
        if not m: fail(where, "speaker line is: speaker id \"NAME\" portrait_sprite")
        speakers[m.group(1)] = (m.group(2), m.group(3)); speaker_order.append(m.group(1))
    elif line.startswith("enemy "):
        m = re.match(r'enemy (\w+) "(.*)" (.*)$', line)
        if not m: fail(where, 'enemy line is: enemy id "Name" sprite=... hp=... attack=... xp=... gold=... flee=0|1')
        values = dict(kv.split("=") for kv in m.group(3).split())
        enemies[m.group(1)] = (m.group(2), values); enemy_order.append(m.group(1))

# the speaker names and enemy names go first so they sit side by side in the piece list
for s in speaker_order:
    name, portrait = speakers[s]
    if portrait not in SPRITES: fail("speaker " + s, "no portrait sprite %r" % portrait)
    piece("[ %s ]" % name, "speaker_name_" + s)
for e in enemy_order: piece(enemies[e][0], "enemy_name_" + e)
W = worldlib.load(ROOT, piece, flags, enemy_order)

FIXED = {
 "star": "* ", "swings": "* You swing for ", "tolls": "* Your toll rattles it for ", "drinks": "* You drink cordial. Health is now ",
 "no_breath": "* You are too winded to toll.", "no_cordial": "* No cordial left.", "cannot_run": "* There is no running from this one.",
 "run_failed": "* You cannot get away!", "hits": " hits you for ", "is_beaten": " is beaten.", "blocks": " blocks the way.",
 "period": ".", "invalid": "* (Pick one of the choices below.)",
 "battle_menu": "[A] Swing    [E] Toll (4 breath)    [H] Cordial x", "hero_name": "$", "level_label": "  L", "hp_label": "HP ",
 "breath_label": "BR ", "slash": "/", "you_earn": "* You earn ", "experience_label": " experience and ", "coin_label": " coin.",
 "level_up": "* LEVEL UP! You are now level ", "sheet_title": "THE SHEET", "health_label": "Health   ", "breath_long": "Breath   ",
 "attack_label": "Attack   ", "defense_label": "Defense  ", "coin_long": "Coin     ", "exp_label": "Exp      ", "cordial_x": "Cordial x",
 "time_played": "Time played  ", "hours_label": " h ", "minutes_label": " min",
 "single_save_note_1": "There is one save on this device and it is written before every step.",
 "single_save_note_2": "There is no way to take a choice back. To start over, wipe the save from the title screen.",
 "key_prompt": "(Enter to go back)", "open_bracket": "[", "close_bracket": "] ",
 "choice_hint": "(Type the number, then Enter.   I: sheet.   Q: quit, the game is saved.)",
 "title_1": "T H E   C H R O N I C L E S   O F", "title_2": "T H E   S U N D E R E D   S K Y",
 "colour_prompt": "Does your terminal show colour?  Y for colour, N for plain.", "colour_menu": "[Y] Colour    [N] Plain",
 "name_hint": "(Up to eight letters, then Enter.   Enter alone: Colet.)",
 "menu_new_story": "There is no saved game on this device.", "menu_new": "[N] Begin a new story    [Q] Quit",
 "menu_found": "A saved story is on this device. It saves itself before every step.",
 "menu_found_2": "There is one slot only. To see another ending you must wipe it.", "menu_continue": "[C] Continue    [W] Wipe the save and begin again    [Q] Quit",
 "menu_bad_1": "The save on this device cannot be used: it is damaged, from another machine,",
 "menu_bad_2": "or an older copy has been put back over a newer one.", "menu_bad": "[W] Wipe it and begin again    [Q] Quit",
 "wipe_warning_1": "WIPE THE SAVE?  Your story, your choices and your ending will be gone for good.",
 "wipe_warning_2": "Type the word WIPE (capital letters) and press Enter to confirm.", "wipe_warning_3": "Anything else cancels.",
 "the_end_1": "The story so far is finished. Thank you for playing.", "the_end_2": "(To read it again, wipe the save from the title screen.)",
}
for k, v in FIXED.items(): piece(v, "piece_" + k)

# pass two: the steps
current_label_pending = []
i = 0
def parse_block(file, number, raw):
    pass

cursor = 0
while cursor < len(all_lines):
    file, number, raw = all_lines[cursor]; cursor += 1
    line = raw.strip(); where = "%s:%d" % (file, number)
    if not line or line.startswith("#") or line.startswith(("flag ", "speaker ", "enemy ")):
        continue
    if line.startswith("label "):
        name = line[6:].strip()
        if name in labels: fail(where, "label %r defined twice" % name)
        labels[name] = len(ops); continue
    word = line.split()[0]
    if word == "stage":
        parts = line.split()[1:]
        if not parts or parts[0] not in SCENES: fail(where, "stage needs a scene from %s" % SCENES)
        left = sprite_ref(parts[1], where) + 1 if len(parts) > 1 and parts[1] != "-" else 0
        right = sprite_ref(parts[2], where) + 1 if len(parts) > 2 and parts[2] != "-" else 0
        column = 70 - sprite_width[sprite_names[right - 1]] if right else 0
        emit("stage", SCENES.index(parts[0]), left, right, column)
    elif word == "say":
        m = re.match(r"say (\w+):\s*(.*)$", line)
        if not m or m.group(1) not in speakers: fail(where, "say needs a declared speaker: say speaker: text")
        emit("say", speaker_order.index(m.group(1)), piece(m.group(2).strip()))
    elif word == "ask":
        m = re.match(r'ask "(.*)"$', line)
        if not m: fail(where, 'ask "prompt"')
        if len(m.group(1)) > 68: fail(where, "prompt is %d characters; the box holds 68" % len(m.group(1)))
        prompt = piece(m.group(1)); first_choice = len(choices); count = 0
        while True:
            if cursor >= len(all_lines): fail(where, "ask block has no end")
            f2, n2, r2 = all_lines[cursor]; cursor += 1
            l2 = r2.strip()
            if l2 == "end": break
            if not l2 or l2.startswith("#"): continue
            mo = re.match(r'option "(.*)" -> (\w+)$', l2)
            if not mo: fail("%s:%d" % (f2, n2), 'option "label" -> label_name')
            if len(mo.group(1)) > 62: fail("%s:%d" % (f2, n2), "option is %d characters; the box holds 62" % len(mo.group(1)))
            choices.append((piece(mo.group(1)), mo.group(2), "%s:%d" % (f2, n2))); count += 1
        if not 1 <= count <= 4: fail(where, "an ask has 1 to 4 options")
        emit("ask", prompt, count, first_choice)
    elif word == "goto":
        emit("goto", 0, fix_a=line.split()[1])
    elif word in ("set", "add"):
        m = re.match(r"(set|add) (\w+) (-?\d+)$", line)
        if not m: fail(where, "%s NAME NUMBER" % word)
        name, value = m.group(2), int(m.group(3))
        if name in GLOBAL_NAMES: emit("setg" if word == "set" else "addg", GLOBAL_NAMES[name], value)
        else:
            if word == "add" and value < 0: fail(where, "flags are never negative: use set")
            emit(word, flag_ref(name, where), value)
    elif word == "if":
        m = re.match(r"if (\w+) (>=|<|==) (\d+) goto (\w+)$", line)
        if not m: fail(where, "if NAME >= N goto label   (also < and ==)")
        op = {">=": "ifge", "<": "iflt", "==": "ifeq"}[m.group(2)]
        emit(op, flag_ref(m.group(1), where), int(m.group(3)), 0, fix_c=m.group(4))
    elif word == "fight":
        m = re.match(r"fight (\w+)((?: (?:win|lose|flee)=\w+)+)$", line)
        if not m or m.group(1) not in enemies: fail(where, "fight ENEMY win=label lose=label [flee=label]")
        targets = dict(kv.split("=") for kv in m.group(2).split())
        index = emit("fight", enemy_order.index(m.group(1)), 0, 0, 0, fix_b=targets.get("win"), fix_c=targets.get("lose"), fix_d=targets.get("flee"))
        if "win" not in targets or "lose" not in targets: fail(where, "a fight needs win= and lose=")
        if "flee" not in targets: ops[index]["fix"]["fix_d"] = None; ops[index]["d"] = index   # no flee label: fight again
    elif word == "card":
        first = len(pieces); count = 0
        while True:
            if cursor >= len(all_lines): fail(where, "card block has no end")
            f2, n2, r2 = all_lines[cursor]; cursor += 1
            if r2.strip() == "end": break
            text = r2.strip()
            piece(text); count += 1
        if not 1 <= count <= 8: fail(where, "a card has 1 to 8 lines")
        emit("card", first, count)
    elif word == "heal":
        emit("heal")
    elif word == "name":
        emit("name", piece(line.split(None, 1)[1].strip().strip('"')))
    elif word == "roam":
        m = re.match(r"roam (\w+)(?: at (\d+) (\d+))?$", line)
        if not m or m.group(1) not in W["maps"]: fail(where, "roam MAP [at X Y]   (maps: %s)" % ", ".join(W["map_order"]))
        emit("roam", W["map_order"].index(m.group(1)), int(m.group(2)) if m.group(2) else -1, int(m.group(3)) if m.group(3) else -1)
    elif word == "ending":
        emit("ending", 0, fix_a=line.split()[1])
    else:
        fail(where, "I do not understand %r" % line)

# resolve the label targets
def resolve(name, where):
    if name not in labels: sys.exit("story error: no label called %r (used by %s)" % (name, where))
    return labels[name]
for index, op in enumerate(ops):
    for key, target in op["fix"].items():
        if target is None: continue
        op[key[-1]] = resolve(target, "step %d" % index)
world_lines, world_consts = worldlib.tables(W, piece_names, flags, resolve, enemy_order)
choice_targets = [resolve(t, w) for _, t, w in choices]
choice_labels = [p for p, _, _ in choices]
if not ops: sys.exit("the story is empty")
for op in ops:
    pass

# ------------------------------------------------------------------ glyphs (every non-ASCII character in a picture or a line of text)
NAMED_GLYPHS = {"light_shade": "░", "medium_shade": "▒", "dark_shade": "▓", "full_block": "█",
                "box_top_left": "╔", "box_across": "═", "box_top_right": "╗", "box_down": "║",
                "box_bottom_left": "╚", "box_bottom_right": "╝", "down_triangle": "▼", "dot": "·",
                "heart": "♥", "diamond": "◆", "tilde": "~", "equals": "=", "period": ".", "star": "*", "apostrophe": "'",
                "slash": "/", "backslash": "\\", "underscore": "_", "colon": ":", "v": "v"}
ascii_glyphs = [chr(c) for c in range(33, 127)]                      # ids 1..94
extras = []
for ch in list(NAMED_GLYPHS.values()) + [c for _, rows in SPRITES.values() for r in rows for c in r] + [c for p in pieces for c in p]:
    if ord(ch) > 126 and ch not in extras: extras.append(ch)
glyph_chars = [" "] + ascii_glyphs + extras
def gid(ch): return glyph_chars.index(ch)
EXTRA_FIRST, EXTRA_LAST = 95, len(glyph_chars) - 1

art_rows, first_row = [], {}
for name in sprite_names:
    first_row[name] = len(art_rows); art_rows.extend(SPRITES[name][1])

# ------------------------------------------------------------------ the generated sections
def one_line_list(items): return "[" + ", ".join('"%s"' % esc(i) for i in items) + "]"
decl, sets = [], []
def constants(prefix, names, values):
    for n, v in zip(names, values):
        decl.append("make %s%s a global number" % (prefix, n)); sets.append("set %s%s to %d" % (prefix, n, v))
constants("sprite_", sprite_names, range(len(sprite_names)))
constants("glyph_", list(NAMED_GLYPHS), [gid(c) for c in NAMED_GLYPHS.values()])
constants("op_", OPS, range(len(OPS)))
constants("scene_", SCENES, range(len(SCENES)))
constants("flag_", list(flags), list(flags.values()))
for name, idx in piece_names.items():
    decl.append("make %s a global number" % name); sets.append("set %s to %d" % (name, idx))
for nm, key in (("speaker_name_piece_first", "speaker_name_" + speaker_order[0]), ("enemy_name_piece_first", "enemy_name_" + enemy_order[0])):
    decl.append("make %s a global number" % nm); sets.append("set %s to %d" % (nm, piece_names[key]))
for nm, v in (("extra_glyph_first", EXTRA_FIRST), ("extra_glyph_last", EXTRA_LAST), ("flag_total", max(1, len(flags))), ("save_slot_total", SAVE_FIXED + max(1, len(flags)))):
    decl.append("make %s a global number" % nm); sets.append("set %s to %d" % (nm, v))
for nm, v in world_consts + [("bag_slots", worldlib.BAG_SLOTS)]:
    decl.append("make %s a global number" % nm); sets.append("set %s to %d" % (nm, v))
# portraits are looked up per speaker: speaker n uses the portrait list below
portrait_ids = [sprite_names.index(speakers[s][1]) for s in speaker_order]

overrides = [0] * len(glyph_chars); overrides[gid("~")] = 7; overrides[gid("*")] = 9; overrides[gid("♥")] = 6
sprite_section = ["(The sprite table: where each picture starts in art_row_list, how tall and wide it is, and its colour.)",
  "set sprite_first_row_list to " + ", ".join(str(first_row[n]) for n in sprite_names),
  "set sprite_height_list to " + ", ".join(str(len(SPRITES[n][1])) for n in sprite_names),
  "set sprite_width_list to " + ", ".join(str(sprite_width[n]) for n in sprite_names),
  "set sprite_colour_list to " + ", ".join(str(SPRITES[n][0]) for n in sprite_names)]
art_section = ["set art_row_list to " + one_line_list([""] * len(art_rows))]; index = 0
for name in sprite_names:
    art_section.append("(sprite: %s)" % name)
    for r in SPRITES[name][1]:
        art_section.append('set item %d of art_row_list to "%s"' % (index, esc(r))); index += 1
piece_section = ["set piece_list to " + one_line_list([""] * len(pieces))]
for i2, p in enumerate(pieces): piece_section.append('set item %d of piece_list to "%s"' % (i2, esc(p)))
glyph_section = ["set glyph_list to " + one_line_list(glyph_chars), "set glyph_override_list to " + ", ".join(map(str, overrides))]

story_section = []
for letter, key in (("op", "op"), ("a", "a"), ("b", "b"), ("c", "c"), ("d", "d")):
    story_section.append("set story_%s_list to %s" % (letter, ", ".join(str(o[key]) for o in ops)))
story_section.append("set choice_label_list to " + (", ".join(map(str, choice_labels)) if choice_labels else "0"))
story_section.append("set choice_target_list to " + (", ".join(map(str, choice_targets)) if choice_targets else "0"))
story_section.append("set speaker_portrait_list to " + ", ".join(map(str, portrait_ids)))
enemy_rows = {k: [] for k in ("hp", "attack", "xp", "gold", "flee")}
for e in enemy_order:
    v = enemies[e][1]
    for k in enemy_rows: enemy_rows[k].append(v.get(k, "0"))
story_section.append("set enemy_health_list to " + ", ".join(enemy_rows["hp"]))
story_section.append("set enemy_attack_list to " + ", ".join(enemy_rows["attack"]))
story_section.append("set enemy_experience_list to " + ", ".join(enemy_rows["xp"]))
story_section.append("set enemy_gold_list to " + ", ".join(enemy_rows["gold"]))
story_section.append("set enemy_can_flee_list to " + ", ".join(enemy_rows["flee"]))
story_section.append("set enemy_sprite_list to " + ", ".join(str(sprite_ref(enemies[e][1]["sprite"], "enemy " + e)) for e in enemy_order))

TEMPLATE = open(os.path.join(HERE, "talon.template.zmy"), encoding="utf-8").read()
result = TEMPLATE
result = result.replace("@@GLOBALS@@", "\n".join(decl))
result = result.replace("@@SPRITE_COUNT@@", str(len(sprite_names))).replace("@@GLYPH_COUNT@@", str(len(glyph_chars)))
result = result.replace("@@OP_COUNT@@", str(len(ops))).replace("@@CHOICE_COUNT@@", str(max(1, len(choices))))
result = result.replace("@@FLAG_COUNT@@", str(max(1, len(flags)))).replace("@@ENEMY_COUNT@@", str(len(enemy_order)))
result = result.replace("@@SPEAKER_COUNT@@", str(len(speaker_order)))
result = result.replace("@@SAVE_SLOTS@@", str(SAVE_FIXED + max(1, len(flags))))
result = result.replace("@@NAME_THE_THINGS@@", "\n".join(sets))
result = result.replace("@@SPRITE_TABLE@@", "\n".join(sprite_section))
result = result.replace("@@GLYPH_TABLE@@", "\n".join(glyph_section))
result = result.replace("@@ART_ROWS@@", "\n".join(art_section))
result = result.replace("@@PIECES@@", "\n".join(piece_section))
result = result.replace("@@STORY_TABLES@@", "\n".join(story_section))
result = result.replace("@@WORLD_TABLES@@", "\n".join(world_lines)).replace("@@BAG_SLOTS@@", str(worldlib.BAG_SLOTS))
result = result.replace("@@WORLD_ENGINE@@", open(os.path.join(HERE, "world.template.zmy"), encoding="utf-8").read())
if "--check" in sys.argv:
    same = os.path.exists(OUT) and open(OUT, encoding="utf-8").read() == result
    print("up to date" if same else "OUT OF DATE: run python3 engine/build.py"); sys.exit(0 if same else 1)
os.makedirs(os.path.dirname(OUT), exist_ok=True)
open(OUT, "w", encoding="utf-8").write(result)
print("wrote", OUT, "(%d steps, %d choices, %d flags, %d pieces, %d sprites, %d enemies)" % (len(ops), len(choices), len(flags), len(pieces), len(sprite_names), len(enemy_order)))
