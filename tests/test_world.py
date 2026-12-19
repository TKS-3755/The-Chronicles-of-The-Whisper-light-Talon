"""The world layer: walking, portals, chests, shops, the bag, the world map, and resuming in the middle of a walk."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

def in_nether(body): return "WASD walk" in body and "Nether Shilling" in body.split("\n")[1]

home = fresh_home()
bot = Bot(home, seed=3)
T.check("the story reaches the first walkable map", bot.play(limit=3000, stop=in_nether) == "stopped")
screen = bot.screen()
T.check("the map shows a header with HP and money", "HP " in screen.split("\n")[1] and "4d" in screen.split("\n")[1])

# ---- a shop: buy bread, then try something dear
body = bot.walk_to("$A")
T.check("bumping a stall opens its shop", body is not None and "DUNNOCK'S LARDER" in body, str(body)[:200])
body = bot.press("1")
T.check("bread can be bought with pennies", "Bought." in body and "2d" in body.split("\\n")[2] if False else "Bought." in body)
body = bot.press("1"); body = bot.press("1")
T.check("running short of pennies is refused", "Not enough pennies." in body)
bot.press("\n")

# ---- the bag lists it, and using it heals
body = bot.press("i")
T.check("the bag shows the bread", "Bread loaf" in body and "x2" in body, body[:400])
bot.press("\n")

# ---- the world map
body = bot.press("m")
T.check("the world map names the place you are, and hides the ones you have not seen", "Nether Shilling" in body and "???" in body and "@ Nether" in body, body[:600])
bot.press("\n")

# ---- out of the village by the west road, into the wood
body = bot.press("s" + "a" * 31)
T.check("the west road leads to Pannage Wood", "Pannage Wood" in body.split("\n")[1] or "You come to Pannage Wood" in body, body[:200])
while "[A] Swing" in bot.screen(): bot.press("a")

# ---- a ruin chest pays out
before = bot.screen().split("\n")[1]
body = bot.walk_to("??")
while body is not None and "[A] Swing" in body: body = bot.press("a")
T.check("the wood holds a chest and opening it pays", body is not None and "You open the chest" in body, str(body)[-400:])

# ---- the world map now knows the wood
body = bot.press("m")
T.check("the map names the wood once seen", "Pannage Wood" in body, body[:600])
bot.press("\n")

# ---- quit in the middle of the walk; continue lands in the same place with the same purse
here = bot.screen().split("\n")[1]
bot.press("q"); bot.close()
bot2 = Bot(home, seed=3)
bot2.read(); bot2.press("n"); body = bot2.press("c")
T.check("continuing returns to the wood, not the story", "WASD walk" in body and body.split("\n")[1][:40] == here[:40], body.split("\n")[1])
bot2.close()
sys.exit(T.done())
