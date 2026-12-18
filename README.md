# The Chronicles of The Whisper-light Talon
## The Sundered Sky

A big, story-driven role-playing game for the terminal, written in [Zoomy](https://github.com/TKS-3755/zoomy), with detailed ASCII art in the style of Stone Story RPG and Undertale-style dialogue boxes. Planned length: about eight hours.

**Status: the engine and the Prologue ("Three Nights") are playable.** Acts One to Seven are still to be written. The design is in [docs/STORY_BIBLE.md](docs/STORY_BIBLE.md) (the author's premise and decisions) and the other docs; anything marked *proposed* awaits the author's approval.

## Run it

You need the Zoomy compiler (version 8.6 or later). The game is built with Zoomy's **native** (x86-64 machine code) or **WebAssembly** backend. No Python runs when you play:

```
git clone https://github.com/TKS-3755/zoomy
python3 zoomy/zoomy.py game/whisper_light_talon.zmy --native -o talon
./talon
```

WebAssembly: `--wasm -o talon.wasm`, then run it from the folder where the save should live (`WLT_HOME=. node zoomy/zoomy_wasm_host.js talon.wasm`; WASI only reaches relative paths, and the device lock is 0 there). It does not run in a browser page, since the game needs a terminal.

```
```

Controls: type a key and press Enter. Enter alone turns a dialogue page. A choice takes its number. In a fight: `a` swing, `e` toll, `h` cordial, `r` run. `i` shows your sheet when a choice is on screen. `q` quits.

## One save per device

The game saves itself **before every step** of the story and every round of a fight, in one file in your home folder (`.whisper_light_talon_save`, with a small `.whisper_light_talon_ledger` beside it). There are no manual saves and no second slot, so a choice cannot be taken back, and quitting in a fight does not change the next blow (the random numbers are saved too).

To see another ending you must wipe the save from the title screen, by typing the word `WIPE`.

The save is checked: a hand-edited save, a save copied from another machine, or an older copy put back over a newer one is refused (only a wipe clears it). This stops casual save-scumming. It cannot stop someone who keeps copies of both files and restores both together; the game is single-player and this is a design choice, not copy protection.

## How it is made

`game/whisper_light_talon.zmy` is **generated**. Edit the pieces and run `python3 engine/build.py`:

- `engine/talon.template.zmy`: the engine (picture canvas, dialogue box, fights, save, story player)
- `engine/ascii_rpg_art.py`: the pictures
- `story/*.story`: the story as scripts ([docs/STORY_SCRIPT.md](docs/STORY_SCRIPT.md))
- `engine/build.py`: numbers everything, numbers the story pieces, checks the scripts

How the engine works: [docs/ENGINE.md](docs/ENGINE.md).

Check everything: `python3 tests/smoke.py` (random playthroughs) and `python3 tests/test_save.py` (the save rules). Set `ZOOMY=/path/to/zoomy.py` if Zoomy is not in `../zoomy`.

## Layout

```
docs/STORY_BIBLE.md   the author's premise and decisions
docs/WORLD.md         how the world works (the Spillway, the districts, the institutions)
docs/CAST.md          characters and arcs
docs/PLOT_OUTLINE.md  prologue and seven acts, the endings, the tracking system
docs/GLOSSARY.md      every term
docs/NAMING.md        naming rules and the avoid-list
docs/ENGINE.md        how the engine works
docs/STORY_SCRIPT.md  the story script format
engine/               engine template, art, build script
story/                the story scripts
game/                 the generated game
tests/                smoke and save tests
```

Licensed under the LGPL 2.1 (see `LICENSE`). All art and text here are original. The engine is inspired by the look of Stone Story RPG and Undertale and uses nothing from either.

## Screen size

The game uses the whole terminal: a bigger window gives a bigger dialogue box, more lines per page, and (at about 150x46 and up) pictures drawn twice as large. The minimum is 76x24. `WLT_COLUMNS` and `WLT_ROWS` force a size. Tests: `tests/test_layout.py` checks five sizes.
