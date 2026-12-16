# The story script format

The story lives in `story/*.story`, read in file-name order as one script. `python3 engine/build.py` turns it into a table of **steps**; the game plays one step at a time and saves before each. Lines starting with `#` are comments. Blank lines and indentation do not matter.

## Declarations (once, in `00_declarations.story`)

```
speaker odren "ODREN" portrait_odren        who can speak: id, name shown on the tab, portrait picture
enemy grain_rat "Grain-rat" sprite=rat hp=10 attack=4 xp=6 gold=0 flee=1
flag odren_bond asked_statue                numbers the story remembers (whole numbers, 0 or more)
```

`speaker col "$"` is the hero: a `$` anywhere in a line of text is replaced by the name the player chose (up to eight letters, default Colet).

## Steps

| Line | What it does |
|---|---|
| `label name` | a place to jump to |
| `stage SCENE [left [right]]` | draw a scene; `left` and `right` are sprite names (`col` is the hero, `-` for nobody) |
| `name "prompt"` | asks the player to type the hero's name (8 letters; Enter keeps Colet) |
| `say speaker: text` | a dialogue page. Long text is word-wrapped at run time to the player's screen and split into pages |
| `ask "prompt"` ... `option "text" -> label` ... `end` | a choice of one to four options |
| `goto label` | jump |
| `set flag N` / `add flag N` | set or add to a flag (flags are never negative) |
| `if flag >= N goto label` | also `<` and `==` |
| `fight enemy win=label lose=label [flee=label]` | a battle. With no `flee=` label, running means the fight starts again |
| `card` ... `end` | a full-screen card of centred lines (a title, a chapter heading, an ending) |
| `heal` | restore health and breath |
| `set cordials N` / `add coin N` | `cordials`, `coin`, `weapon` and `coat` are the hero's own numbers, not flags |
| `ending label` | finish the story; the save then holds the ending card, so Continue shows it |

Scenes: fen, kitchen, yard_day, yard_dusk, yard_night, square, hearth_house, forge, lane, cellar, dark. Add a new one in `engine/build.py` (`SCENES`) and in `paint_scene` in the template.

## Limits the builder checks

A prompt is 68 characters at most, an option 62. Every label used must exist, every flag must be declared, every sprite must exist. Dialogue lines have no length limit: the game wraps them to the screen.

## Why a step table

Because the whole story is data, the save is only "which step you are on, plus your numbers". That makes autosave cheap and makes resume exact. Each step is saved before it runs, so quitting never repeats or skips anything, and a fight stores its enemy's health and the random-number state each round.
