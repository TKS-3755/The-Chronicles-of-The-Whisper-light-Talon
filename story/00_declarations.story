# Declarations: who speaks, what can be fought, and every number the story remembers.
# (Format: docs/STORY_SCRIPT.md.  A flag is a whole number, 0 or more, that is saved with the game.)

speaker narrator "..." portrait_narrator
speaker col "$" portrait_hero
speaker odren "ODREN" portrait_odren
speaker alys "ALYS" portrait_alys
speaker gib "GIB" portrait_gib
speaker dorcas "DORCAS PYLE" portrait_dorcas
speaker reckoner "MASKED MAN" portrait_reckoner

enemy odren_spar "Odren" sprite=odren hp=22 attack=3 xp=8 gold=0 flee=0
enemy grain_rat "Grain-rat" sprite=rat hp=10 attack=4 xp=6 gold=0 flee=1

# ---- the prologue: Three Nights
# odren_bond:     how close the traveller and Odren are by the end (0 to 8). Everything later reads this.
# asked_*:        which questions were put to Odren at supper.
# listened:       1 if the traveller listened at the door on the second night.
flag odren_bond asked_statue asked_age asked_quarter_day asked_letter
flag visited_hearth visited_forge visited_square day_chores_done
flag cellar_won helped_odren_mend listened door_choice
flag took_the_coat buried_him kept_the_fragment pressed_alys helped_gib spar_won told_odren_know
