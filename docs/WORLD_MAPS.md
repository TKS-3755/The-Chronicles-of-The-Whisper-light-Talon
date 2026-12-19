# Maps, shops, chests and wild things

The walkable world lives in `world/`. `engine/world.py` reads it and `engine/build.py` turns it into tables in the generated game. Story files reach it with one op: `roam MAP [at X Y]`.

## Playing

Type `W`, `A`, `S`, `D` and press Enter to walk. A whole line is run in order, so `wwdd` is four steps. Walking stops at anything that does something (a chest, a stall, a person, a way out). `I` bag, `C` sheet, `M` world map, `Q` save and quit. The game autosaves every turn, including the hero's map and square, so a resumed game lands on the same tile.

## Tiles (in the rows of a `.map`)

| Tile | Meaning |
|---|---|
| `.` | grass |
| `,` | tall grass: wild things are likely |
| `"` | crop field |
| `=` `:` | road, cobbles (wild things never come here) |
| `^` `#` `~` `H` `%` | tree, rock, water, house wall, ruin wall: blocked |
| `+` | a doorway (decoration, can be walked on) |
| `?` | a chest (a "ruin"): bump it to open; opens once, remembered in the save |
| `0`-`9` | a way out, defined by a `portal` line |
| `a`-`h` | a person or place that starts a story label (bump it), defined by an `event` line |
| `A`-`F` | a shop counter (bump it), defined by a `shop` line |
| `@` | where the hero starts when a map is entered without a position |

## A map file

```
map pannage_wood "Pannage Wood"
worldpos 6 4                  # where it sits on the world map
mobs hedge_wolf wild_boar     # up to 4 enemies from story/00_declarations.story
mobrate 7                     # 1 in 7 steps through tall grass; 4 times rarer elsewhere; 0 = safe
loot 2                        # chest tier 1 to 3
portal 1 nether_shilling 2 11 # step on tile 1: go to that map at x y   (or: portal 1 story LABEL)
event a a1_go_beans           # bump tile a: leave the map and run the story label
shop A dole_larder            # bump tile A: open that shop
rows
...tiles, every row the same width...
end
```

A map the hero has stood on is "seen" and appears on the world map (with links to other seen maps). Opened chests and seen maps are story flags, so they are already in the save.

## Items and shops (`world/*.world`)

`item ID "Name" KIND POWER PRICE` with KIND heal, breath, weapon, coat or curio. The first item must be `cordial` (the story's `cordials` pseudo-flag). At most 16 items. Curios cannot be bought; every shop buys them at their price (`S` in a shop). Weapons and coats put on the better of what you have and what you buy.

`shop ID "NAME"` then indented `sell ITEM` lines (up to 6).

## Money

Everything is counted in pennies; twelve make a shilling (`2s 4d`). Story gold values are pennies.

## Wild things and chests

A random encounter picks one of the map's `mobs` and fights it like any other fight, but you may flee and, if you fall, you wake at the map's start, healed, with half your pennies gone. Chests give pennies plus a roll: food, a cordial, a curio or gear. With `has_great_tally` set the roll is taken twice and the better one used, and the pennies are larger.

## Grains and the Stone of Creation

Every creature that falls (wild or scripted) has one chance in a thousand million to leave a Grain of Creation. The draw is exact (draws of two thousand million and up are re-thrown) and nothing, not even the Great Tally, changes it. Eight Grains fuse into the Stone of Creation: in wild fights you strike for 999999, take no damage, and the bag shows it. The two scripted story fights (Greyvin and the Hollow King) ignore the Stone; that is a design proposal still waiting for confirmation.

## Memory note for authors

The native heap only collects garbage in top-level loops, so the whole game is a top-level `while` calling `take_one_story_step`, and roaming is one turn per step. Do not add long `while` loops that wait for input inside routines without a way out to that loop.
