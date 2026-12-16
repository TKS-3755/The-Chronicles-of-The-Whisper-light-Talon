# The Relics: Fragments of the Dead God

*(The author set the premise, the stones, the powers of the first two, the black stone's hiding place, and the Stone of Creation. Claude proposed the Dole, the reconciliation with Odren's list, and the names, colours and places of the secret relics, for approval.)*

## What a relic is
Everything in the world is a **fragment of an individual god**, and the powers of the **Unnamed God**, the primordial one, run through every other god and so through every living thing. When **Elder Noon** was killed, pieces of its body **petrified** into hard, glassy stones, each keeping one divine power. Slower things (a living creature, over a long life) can also cultivate that power until it condenses. Those condensed stones are the rarest of all.

Relics come in two kinds:
- **The three Covenant relics** (the Dole, the Great Tally, the Knell-Pin). The main story needs them. The founders built the Spillway around them, and Odren names them.
- **The secret relics.** The game never mentions them. They have **no role in the main story**. They are found through side quests and hidden places, and they make fights and exploration much easier. Nobody tells the player they exist.

## The three Covenant relics
| Relic | The stone | Where it is | Power |
|---|---|---|---|
| **The Knell-Pin** (Blade) | A **red stone with a black heart**, centred. | Greyvin took it from the Knell-Pin and set it in the pommel of his claymore **Longwinter**. | **Nullifies immortality.** A wound from it cannot be undone, regenerated or ignored. Needed to fight the Hollow King and Greyvin. |
| **The Great Tally** (Crown) | A **black stone**, one of many. | A **necklace in the king's treasury** (Ninefold Exchequer, Cheapward), set with dozens of rare stones. Only **one** is the relic and it is **not marked**. The player must find it. | **Bends causality:** higher monster drop rates, better loot in chests. It does **not** affect the Grains of Creation. |
| **The Dole** (Hearth) | A **pale, warm, amber-white stone**. | Set in the floor of the Hearth's mother-oven, Hundred of Pannage (Act 1). | **Feeds and mends:** hunger and Arrears pressure ease and wounds close faster. Anything baked on it never stales. Inscription: *WHAT FEEDS YOU IS FED UPON*. It is fed from marrow. |

### Finding the black stone (Act 4)
Clues the player can piece together: the ledgers record the necklace by weight and colour, and one entry is **always entered twice**; the stone is the only one that is **cold**; and the player's luck changes near it. Picking the wrong stone gives a plain jewel (gold) and brings the guards.

### Odren's list
He says *"The Dole. The Tally. The Pin that waits at Shutwell."* This is the Covenant's old list, and it is stale. The Knell-Pin's **stone has been gone since Greyvin's time**. At the Tailgate (Act 6) the iron pin is there with an **empty socket**. The stone is in Longwinter, so completing the Pin means taking it back from Greyvin in Act 7.

## The secret relics
Each is unmarked and unlisted. The player finds it by following a rumour, reading a place, or doing something odd. Colours are the stone's own and show on the inventory screen.

| # | Name | Colour | Power | Where and how |
|---|---|---|---|---|
| 1 | **Tinker's Ounce** | silver | Enemies drop **extra gold**; shops sell to you for less | A pedlar's tin in Pannage. The pedlar's missing apprentice is a side quest. |
| 2 | **Widow's Mite** | white | Once per fight, a killing blow leaves you at **1 health** instead | Under a chapel step in Nether Shilling's old graveyard. The grave has no name. |
| 3 | **Weirstone** | sea-green | **Breath refills** quickly; you take less from water and from fire | At the bottom of a sluice in the Soke of Salterns. You need the tide to be out. |
| 4 | **Hollin Ember** | orange | Your attacks **set enemies burning** | Cold in the ashes of a collapsed forge in Slagmouth. A blacksmith's last order was never collected. |
| 5 | **Millstone Heart** | brown-grey | **Defence** rises sharply while you stand your ground (defending) | In a flooded mill, beneath the wheel. Needs the sluice gates opened in order. |
| 6 | **Lantern-Seed** | pale yellow | **Reveals hidden chests and doors**, and glows near other relics | Sold by a child in Cheapward for "a spoon of anything". It is a trade, not a fight. |
| 7 | **Fallow Stone** | green | **Companions heal** after every fight | A field that never grows anything. Plough it in the right order. |
| 8 | **Gleaner's Tear** | clear | A cordial is **not used up** half the time | A beggar at Shutwell gives it away if you never ask what it is. |
| 9 | **Hushstone** | deep violet | Your **first strike always lands**; **Greyvin's whispers** are quieter | Inside a bell in Quiet Holm that was never rung. Do not ring it. |
| 10 | **Quarrel Flint** | rust | **Critical hits** are much more common | A crossbow-bolt lodged in an old gatepost in the Hundred of Pannage. Takes a Gib quest. |
| 11 | **Bellwether** | bronze | You can **always flee**, and ambushes cannot surprise you | Around the neck of a ram that will not leave a particular hill. |
| 12 | **Tithe-Pearl** | pearl | Enemies drop **far more gold**, but you lose **1 health** per kill | Taken from the tithe-house in Pinchley Staithe. It is warm and it is stolen. |

(Places are provisional. Each depends on the act that builds that region.)

## The Stone of Creation (the hidden endgame item)
**Gray.** The most powerful item in the game.

- **Lore.** The Unnamed God's power flows through every god and every living thing. Some things slowly cultivate it until it **materialises**. A **Grain of Creation** is the tiniest part of such a stone.
- **How to get it.** A Grain can be found in **any living creature**, with a drop rate of **0.0000001%**. **Nothing** changes this rate, including the Great Tally.
- **Eight Grains** can be merged into the **Stone of Creation**.
- **Ability.** *Infinite* stats: infinite maximum health, infinite health, infinite damage, infinite defence, 99% critical chance, 100% critical damage, and so on.

**Implementation notes (proposed).**
- "Infinite" is a **flag**, not a number. With the Stone, the sheet shows the infinity sign, every hit the hero takes is ignored, and every hit the hero deals kills.
- The Grain roll uses its own dice outside the Tally's drop table, so no stone can bias it.
- Grain counts and the Stone are stored in the save, so a wipe loses them.
- At the stated rate a Grain is about a one-in-a-billion find, so a Grain from a kill is a legend nobody will earn. The only way to get one is the hidden place below, which is the author's decision (one Grain per 24 hours of play).

## The Hush Cellar (the only guaranteed source of Grains)
*(Proposed by Claude from the author's rule: "insanely hidden, one Grain per 24 hours of play, not counting time offline". For approval.)*

**Where.** Under **Odren's house in Nether Shilling**, the kitchen cellar where the first fight happens. The player can walk back at any point after the prologue. Nothing on the map or in any journal mentions it.

**Why there.** Odren spent his life quietly cultivating something. A living creature, over a long, patient life, can condense the Unnamed God's power. In nineteen years of keeping the hero hidden he grew **a Grain a day** and never knew what it was. The hero carries the same slow gift.

**How to open it** (no prompt tells you any of this):
1. **Count the cellar steps.** The stair has twelve. The game says so in a throwaway line in the prologue ("twelve, the way it always is"). Odren's unsent letter mentions "the cold step, which I count and you never do".
2. **Go down in his coat, or carry the fragment.** Both are prologue choices (`took_the_coat`, `kept_the_fragment`). Someone who took neither cannot find the way: the thirteenth step is only there for someone who carries something of his.
3. **Stand on the twelfth step and press "Wait"** (a hidden action, only offered there) **three times in a row**. The thirteenth step appears. Below it is a low stone basin, dry, in a room the size of a coffin.
4. A side hint for people who find hidden things the normal way: the **Lantern-Seed** shows the door at once.

**The rule.** A counter, `play_seconds`, is saved with the game. It is the total time the player has really played.
- **One Grain is owed for every 24 hours of play** (86,400 seconds). So the first is owed at hour 24, the eighth at hour 192.
- The basin shows how many Grains are waiting. Taking them is a free action.
- **Offline time never counts.** The counter only grows while the game is running and the player is giving input.
- **Idle time is capped:** any gap between two inputs counts for **at most 2 minutes**, so leaving the game open overnight does not earn a Grain.
- The save is bound to the device and cannot be rolled back, so the counter cannot be cheated by restoring an older save. A wipe resets it.

**Order of play.** At the 8-hour pace, the first Grain is owed after three full playthroughs' worth of time, and the Stone of Creation (eight Grains) after about **192 hours of play**. This is a long game, deliberately. The drop-rate route stays too, for the ones who want to gamble.

**Implementation.** Needs the world map (Act 1 onward), the inventory screen, a Grain counter in the save and a `grains` pseudo-flag in the story script. Scheduled with Act 1, because the first return to Nether Shilling is in that act.

