"""Reads world/*.world (items, shops) and world/*.map (the maps) and returns the Zoomy tables the engine needs.

Item file lines:     item ID "Name" KIND POWER PRICE      KIND: heal, breath, weapon, coat, curio
Shop file lines:     shop ID "NAME"   then indented   sell ITEM_ID
Map file:            see docs/WORLD_MAPS.md
"""
import glob, os, re, sys

KINDS = ["heal", "breath", "weapon", "coat", "curio"]
BAG_SLOTS = 16
SHOP_STOCK = 6
PORTALS = 10        # digits 0-9
EVENTS = 8          # letters a-h
SHOPS_PER_MAP = 6   # letters A-F
MOBS_PER_MAP = 4
CHEST_TILE = 63     # '?'

def fail(where, message):
    sys.exit("world error at %s: %s" % (where, message))

def load(root, piece, flags, enemy_order):
    items, item_order, shops, shop_order, maps, map_order = {}, [], {}, [], {}, []
    for path in sorted(glob.glob(os.path.join(root, "world", "*.world"))):
        current = None
        for number, raw in enumerate(open(path, encoding="utf-8").read().split("\n"), 1):
            line = raw.strip(); where = "%s:%d" % (os.path.basename(path), number)
            if not line or line.startswith("#"): continue
            m = re.match(r'item (\w+) "(.*)" (\w+) (\d+) (\d+)$', line)
            if m:
                if m.group(3) not in KINDS: fail(where, "kind must be one of %s" % KINDS)
                items[m.group(1)] = (m.group(2), KINDS.index(m.group(3)), int(m.group(4)), int(m.group(5))); item_order.append(m.group(1)); continue
            m = re.match(r'shop (\w+) "(.*)"$', line)
            if m:
                current = m.group(1); shops[current] = (m.group(2), []); shop_order.append(current); continue
            m = re.match(r'sell (\w+)$', line)
            if m and current:
                shops[current][1].append(m.group(1)); continue
            fail(where, "I do not understand %r" % line)
    if len(item_order) > BAG_SLOTS: sys.exit("world error: %d items; the bag holds %d kinds" % (len(item_order), BAG_SLOTS))
    if not item_order or item_order[0] != "cordial": sys.exit("world error: the first item must be 'cordial' (the story's pseudo-flag 'cordials' is bag slot 0)")
    for s in shop_order:
        if len(shops[s][1]) > SHOP_STOCK: sys.exit("world error: shop %s sells more than %d things" % (s, SHOP_STOCK))
        for it in shops[s][1]:
            if it not in items: sys.exit("world error: shop %s sells unknown item %s" % (s, it))
    # maps
    chests = 0
    for path in sorted(glob.glob(os.path.join(root, "world", "*.map"))):
        lines = open(path, encoding="utf-8").read().split("\n"); i = 0
        d = None
        while i < len(lines):
            raw = lines[i]; i += 1
            line = raw.strip(); where = "%s:%d" % (os.path.basename(path), i)
            if not line or line.startswith("#"): continue
            w = line.split(None, 1)
            if w[0] == "map":
                m = re.match(r'map (\w+) "(.*)"$', line)
                if not m: fail(where, 'map id "Name"')
                d = {"id": m.group(1), "name": m.group(2), "worldpos": (0, 0), "mobs": [], "mobrate": 0, "loot": 1, "portals": {}, "events": {}, "shops": {}, "rows": [], "where": where}
                maps[d["id"]] = d; map_order.append(d["id"])
            elif d is None: fail(where, "a map file starts with: map id \"Name\"")
            elif w[0] == "worldpos":
                a = line.split(); d["worldpos"] = (int(a[1]), int(a[2]))
            elif w[0] == "mobs":
                for e in line.split()[1:]:
                    if e not in enemy_order: fail(where, "no enemy %r" % e)
                    d["mobs"].append(e)
                if len(d["mobs"]) > MOBS_PER_MAP: fail(where, "at most %d mobs per map" % MOBS_PER_MAP)
            elif w[0] == "mobrate": d["mobrate"] = int(line.split()[1])
            elif w[0] == "loot": d["loot"] = int(line.split()[1])
            elif w[0] == "portal":
                a = line.split()
                if a[2] == "story": d["portals"][int(a[1])] = ("story", a[3], 0)
                else: d["portals"][int(a[1])] = (a[2], int(a[3]), int(a[4]))
            elif w[0] == "event":
                a = line.split(); d["events"][a[1]] = a[2]
            elif w[0] == "shop":
                a = line.split()
                if a[2] not in shops: fail(where, "no shop %r" % a[2])
                d["shops"][a[1]] = a[2]
            elif w[0] == "rows":
                while True:
                    if i >= len(lines): fail(where, "rows block has no end")
                    r = lines[i]; i += 1
                    if r.strip() == "end": break
                    d["rows"].append(r.rstrip("\n"))
                if not d["rows"]: fail(where, "no rows")
                width = len(d["rows"][0])
                for n, r in enumerate(d["rows"]):
                    if len(r) != width: fail(where, "row %d is %d wide; the first is %d" % (n + 1, len(r), width))
            else: fail(where, "I do not understand %r" % line)
    # tiles
    tiles, offsets, widths, heights, starts = [], [], [], [], []
    chest_map = []
    for mid in map_order:
        d = maps[mid]
        offsets.append(len(tiles)); widths.append(len(d["rows"][0])); heights.append(len(d["rows"])); start = None
        for y, r in enumerate(d["rows"]):
            for x, ch in enumerate(r):
                code = ord(ch)
                if ch == "@": start = (x, y); code = ord(".")
                elif ch == "?":
                    code = CHEST_TILE + 256 * (chests + 1); chests += 1; chest_map.append(mid)
                elif ch.isdigit() and int(ch) not in d["portals"]: fail(d["where"], "map %s: tile %s at %d,%d has no portal line" % (mid, ch, x, y))
                elif ch in "abcdefgh" and ch not in d["events"]: fail(d["where"], "map %s: tile %s has no event line" % (mid, ch))
                elif ch in "ABCDEF" and ch not in d["shops"]: fail(d["where"], "map %s: tile %s has no shop line" % (mid, ch))
                elif ch not in ".,#^~=\"H+%:" and not ch.isdigit() and ch not in "abcdefghABCDEF": fail(d["where"], "map %s: unknown tile %r at %d,%d" % (mid, ch, x, y))
                tiles.append(code)
        if start is None: fail(d["where"], "map %s has no @ start tile" % mid)
        starts.append(start)
    for mid in map_order:
        flags["seen_" + mid] = len(flags)
    chest_first = len(flags)
    for n in range(chests): flags["chest_%d" % (n + 1)] = len(flags)
    for it in item_order: piece(items[it][0], "item_name_" + it)
    for s in shop_order: piece(shops[s][0], "shop_name_" + s)
    for mid in map_order: piece(maps[mid]["name"], "map_name_" + mid)
    return dict(items=items, item_order=item_order, shops=shops, shop_order=shop_order, maps=maps, map_order=map_order,
                tiles=tiles, offsets=offsets, widths=widths, heights=heights, starts=starts, chests=chests, chest_first=chest_first)

def tables(w, piece_names, flags, resolve_label, enemy_order):
    out = []; maps, order = w["maps"], w["map_order"]
    def arr(name, values, size=None):
        out.append("Create an array named %s with %d slots" % (name, size or max(1, len(values))))
        out.append("set %s to %s" % (name, ", ".join(str(v) for v in values) if values else "0"))
    arr("map_tile_list", w["tiles"])
    arr("map_offset_list", w["offsets"]); arr("map_width_list", w["widths"]); arr("map_height_list", w["heights"])
    arr("map_start_x_list", [s[0] for s in w["starts"]]); arr("map_start_y_list", [s[1] for s in w["starts"]])
    arr("map_name_piece_list", [piece_names["map_name_" + m] for m in order])
    arr("map_world_x_list", [maps[m]["worldpos"][0] for m in order]); arr("map_world_y_list", [maps[m]["worldpos"][1] for m in order])
    arr("map_mob_rate_list", [maps[m]["mobrate"] for m in order]); arr("map_loot_list", [maps[m]["loot"] for m in order])
    arr("map_seen_flag_list", [flags["seen_" + m] for m in order])
    mob_ids = []
    for m in order:
        row = [enemy_order.index(e) for e in maps[m]["mobs"]]
        mob_ids += [len(row)] + row + [0] * (MOBS_PER_MAP - len(row))
    arr("map_mob_list", mob_ids)
    pm, px, py = [], [], []
    for m in order:
        for dgt in range(PORTALS):
            p = maps[m]["portals"].get(dgt)
            if p is None: pm.append(0); px.append(0); py.append(0)
            elif p[0] == "story": pm.append(99); px.append(resolve_label(p[1], "map %s portal %d" % (m, dgt))); py.append(0)
            else:
                if p[0] not in maps: sys.exit("world error: map %s portal %d goes to unknown map %s" % (m, dgt, p[0]))
                pm.append(order.index(p[0])); px.append(p[1]); py.append(p[2])
    arr("portal_map_list", pm); arr("portal_x_list", px); arr("portal_y_list", py)
    ev = []
    for m in order:
        for letter in "abcdefgh":
            lab = maps[m]["events"].get(letter)
            ev.append(resolve_label(lab, "map %s event %s" % (m, letter)) if lab else -1)
    arr("event_step_list", ev)
    sh = []
    for m in order:
        for letter in "ABCDEF":
            s = maps[m]["shops"].get(letter)
            sh.append(w["shop_order"].index(s) if s else -1)
    arr("map_shop_list", sh)
    # items
    ids = w["item_order"]; it = w["items"]
    arr("item_name_piece_list", [piece_names["item_name_" + i] for i in ids])
    arr("item_kind_list", [it[i][1] for i in ids]); arr("item_power_list", [it[i][2] for i in ids]); arr("item_price_list", [it[i][3] for i in ids])
    arr("shop_name_piece_list", [piece_names["shop_name_" + s] for s in w["shop_order"]])
    stock = []
    for s in w["shop_order"]:
        row = [ids.index(x) for x in w["shops"][s][1]]
        stock += row + [-1] * (SHOP_STOCK - len(row))
    arr("shop_stock_list", stock)
    consts = [("map_total", len(order)), ("item_total", len(ids)), ("chest_total", w["chests"]), ("chest_flag_first", w["chest_first"])]
    for i, m in enumerate(order): consts.append(("map_" + m, i))
    for i, n in enumerate(ids): consts.append(("item_" + n, i))
    return out, consts
