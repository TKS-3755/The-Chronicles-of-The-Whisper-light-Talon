# The engine

`engine/talon.template.zmy` is the engine of *The Whisper-light Talon*: detailed multi-line ASCII scenes on top (the *look* of Stone Story RPG: shaded figures, layered scenery, no `#` walls or `@` heroes), and an Undertale-style dialogue box at the bottom (speaker tab, portrait, a page of text, a ▼ prompt). It is **turn-driven**, one key then Enter, not side-scrolling. The story is not in the engine: it is a script in `story/*.story` ([STORY_SCRIPT.md](STORY_SCRIPT.md)) that the engine plays step by step.

Run it: `python3 zoomy.py game/whisper_light_talon.zmy --native -o talon && ./talon` (or `--wasm`, see README). Since Zoomy 8.6 the native and WebAssembly backends read and write files, read environment variables and ask for the terminal size, so no Python is needed. The tests build the native binary .

> The `.zmy` is **generated**. Edit `engine/ascii_rpg_art.py` (pictures), `engine/talon.template.zmy` (the engine), `story/*.story` (the story) and `engine/build.py`, then run `python3 engine/build.py`. Why: pictures and text live in arrays, an array slot needs a number, and the script does the counting. `tests/smoke.py` fails if the generated file is stale.

## The story player and the save

`story_op_list` and four operand arrays hold the story as numbered steps. `play_the_story` loops: **save, read the step, move on, run it**. So the save is "the step you were about to run, plus your numbers", and resuming runs that step fresh. Steps: stage, say, ask, goto, set, add, if, fight, card, heal, ending.

**One slot.** `save_the_game` writes `~/.whisper_light_talon_save` (home folder, or `$WLT_HOME`): a checksum, then the numbers (serial, step, random state, the hero's stats, fight state, stage, name, then every story flag), comma-separated. The checksum includes a number that stands for the machine, so a copy from another computer does not check out. A second file, the ledger, holds the serial of the latest save; if a save with a lower serial turns up (an older copy put back), it is refused. `read_the_save` gives 0 none, 1 good, 2 damaged or foreign, 3 stale. The title screen then offers Continue (good), a new story (none) or only Wipe (otherwise). Wiping needs the typed word `WIPE`.

**Fights** save every round with the step *not yet moved on*, the enemy's health and the random-number state, so quitting mid-fight and coming back gives the same screen and the same dice (`tests/test_save.py` checks this). `WLT_TEST_SEED` fixes the opening dice for tests.

## The one idea: everything draws into a canvas

The screen **fits the terminal**. `choose_the_layout` reads the terminal size (or `WLT_COLUMNS` / `WLT_ROWS`, which force one) and picks a canvas from 76x24 up to 160x50 (larger terminals centre a 160x50 canvas). Two arrays, `canvas_glyph` and `canvas_colour`, hold up to 8000 cells each. The bottom `box_rows` rows are the dialogue box (8 on a small screen, up to 12, and 14 on a very large one); the rest is the scene, painted relative to `scene_rows` and `canvas_width` so pictures keep their proportions. At 150x46 or more `view_scale` becomes 2 and every sprite is drawn twice as big. Taller screens also show more lines per dialogue page (`text_lines`, up to 6) and wider ones longer lines (`text_width`, up to 80). Every routine only *plots cells*; one routine, `show_the_canvas`, prints the whole thing at the end of each turn. Because everything (pictures, words, numbers, bars) is plotted the same way, layering, clipping and colour are solved once.

### Glyphs are numbers
Zoomy's native compiler can't change a character inside a string, so a cell holds a **glyph number**, an index into `glyph_list`: 0 is the space, 1 to 94 are the ASCII characters `!` to `~`, and 95 onwards are the block and box characters (`░ ▒ ▓ █ ╔ ═ ║ …`). The build script collects every non-ASCII character used in the art, so adding a character to a picture just works.

### Sprites
A picture is a few rows of text in `art_row_list`. A table says where each one starts (`sprite_first_row_list`), how tall it is, and its colour. `stamp sprite at column, row` copies it onto the canvas:
* a **space is see-through** outside a row's first and last mark, and **solid inside**, so a figure in front hides what is behind it;
* `~` and `*` have their own colours (waves and light), the rest take the sprite's colour;
* `stand` puts a figure's feet on the ground line (row 14); `stand_far_away` puts it on the horizon (row 11), which is how scenes get depth: far things first, near things last.

### Text
Every line of words is a **piece** in `piece_list`. `put_piece n` writes piece *n* at the text cursor (`text_at column, row, colour`); `put_number v` writes a number digit by digit. A battle line like "Hound hits you for 7." is four calls: the enemy's name piece, the "hits you for" piece, the number, the full stop. Boxes never need padding, since the frame is just cells around the text.

### Dialogue
`speak speaker, first_piece, line_count` draws the box, the speaker's name on the top edge, their portrait, as many lines as the box holds, and waits for a key. In a story script you just write `say odren: text`; `wrap_the_text` word-wraps it at run time to the current box width and splits long speeches into pages. A `$` in text prints the hero's name.

### Scenes
`paint_scene n` builds a background from `fill_rows`, `scatter` (stars, dust, using a fixed scenery seed so a scene never changes between turns) and sprites. `stage scene left right` in a script paints it and stands the two figures. To add a scene: a name in `SCENES` in `engine/build.py` and a branch in `paint_scene`.

### Fights, choices, cards, the sheet
* `fight_with enemy` is one function with enemy stats in parallel arrays (declared in the story), a log of "what just happened" and bars from `draw_bar`. It is saved every round.
* `ask_choice` shows a prompt and up to four numbered options; `i` opens the sheet.
* `show_a_card` is a full-screen card for titles, chapters and endings.

## Adding your own
1. Draw a sprite in `engine/ascii_rpg_art.py` (`sprite("name", colour, r'''...''')`). Name it `portrait_...` to use it as a speaker's face. Everyone except the hero faces left.
2. Use it in a script (`stage kitchen col odren`), or as a speaker's portrait in the declarations.
3. Run `python3 engine/build.py`.

## Limits and honest notes
* Output is plain text: no animation, so "frames" are redrawn screens.
* Colour uses ANSI codes written only when the colour changes; plain mode (answer N to the colour question) prints none.
* Text goes through the piece list and numbers through `put_number`, so the same code would also build natively if the save were removed.
* The pictures are a first pass; the engine is built so you can redraw them without touching any code.


## The world layer

See [WORLD_MAPS.md](WORLD_MAPS.md): tile maps, `roam`, wild encounters, chests, shops, the bag, pennies and shillings, and the world map. The save grew to 56 fixed fields (map, position, grains, steps, a 16-slot bag, a reserved Hush-Cellar clock, whether the hero is mid-roam).
