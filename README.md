# The Chronicles of The Whisper-light Talon
## The Sundered Sky

A big, story-driven role-playing game for the terminal, written in [Zoomy](https://github.com/TKS-3755/zoomy), with detailed ASCII art in the style of Stone Story RPG and Undertale-style dialogue boxes.

**Status: engine done, story in design.** The game in `game/` is the engine running a short placeholder demo. Start with [docs/STORY_BIBLE.md](docs/STORY_BIBLE.md) (the author's premise and decisions); the world, cast, outline, glossary and naming rules are in `docs/`, and everything marked *proposed* awaits the author's approval.

## Run it

You need the Zoomy compiler (version 8.5 or later):

```
git clone https://github.com/TKS-3755/zoomy
python3 zoomy/zoomy.py game/ascii_rpg_engine.zmy --run
```

Press `c` on the title screen for colour. Controls: the map takes a place's number (`i` for your sheet, `q` to quit), dialogue takes any key, battles take `a` swing, `e` toll, `h` cordial, `r` run.

## How it is made

`game/ascii_rpg_engine.zmy` is **generated**: edit `engine/ascii_rpg_art.py` (pictures), `engine/ascii_rpg_engine.template.zmy` (engine and story) and `engine/build.py` (numbering, word-wrapping), then run `python3 engine/build.py`. See [docs/ENGINE.md](docs/ENGINE.md).

Check everything: `python3 tests/smoke.py` (set `ZOOMY=/path/to/zoomy.py` if Zoomy is not in `../zoomy`).

## Layout

```
docs/STORY_BIBLE.md   the author's premise and decisions
docs/WORLD.md         how the world works (the Spillway, the districts, the institutions)
docs/CAST.md          characters and arcs
docs/PLOT_OUTLINE.md  prologue and seven acts, the endings, the tracking system
docs/GLOSSARY.md      every term
docs/NAMING.md        naming rules and the avoid-list
docs/ENGINE.md        how the picture engine works
engine/               art, engine template, build script
game/                 the generated game
tests/smoke.py        build and random-key test
```

Licensed under the LGPL 2.1 (see `LICENSE`). All art and text here are original. The engine is inspired by the look of Stone Story RPG and Undertale and uses nothing from either.
