# ACT ONE: THE HUNDRED OF PANNAGE  (warm, heroic: earn the warm feeling so Act 2 can hurt)
# Eve of the Fair in Nether Shilling: Pickett in the beans, Gib at the forge, Alys and the Dole.
# Then the Harvest Fair at Hinton Marrick, and the Order.  See docs/PLOT_OUTLINE.md and docs/RELICS.md.

label a1_start
card
ACT ONE
THE HUNDRED OF PANNAGE
The eve of the Harvest Fair.
end
stage lane col
say narrator: The Hundred of Pannage keeps pigs in its woods and apples in its lanes, and on the eve of the Harvest Fair every gatepost in Nether Shilling wears a ribbon.
say narrator: The bunting is up. It is last year's bunting, mended. Somebody has hung it with great care and no spare thread.
say narrator: The bees in the Cobbolds' hedge ought to be quiet by now. They are loud. They are the wrong sort of loud, a late loud, as if the summer had not been told it was over.
say narrator: And the pears on Harl's tree are still green and hard as door-knobs. In a good year they would be ripe a week ago.
say narrator: Nobody mentions either. It is the sort of village where you do not remark on things going wrong, in case they hear you.
say narrator: You are free to walk about now. Type W, A, S or D and press Enter to take a step (WWDD takes four). Walk into a person or a doorway to talk to them. I opens your bag, M shows the map.
say narrator: Three people want you today: Hew in the bean-field to the north-east, Gib at the forge, and Alys at the hearth-house. The wood to the west is not on anyone's list. That is the use of it.

label a1_hub
if a1_visits >= 3 goto a1_dusk_done
roam nether_shilling

# ------------------------------------------------------------ the bean-field: Pickett
label a1_go_beans
if a1_beans >= 1 goto a1_beans_again
set a1_beans 1
add a1_visits 1
stage bean_field col villager
say cobbold: There you are. Odren's lad. Odren's, er. I was sorry to hear. Truly.
say col: Thank you, Hew. You wanted something moved?
say cobbold: The scarecrow. Come and look at it. I put it up at planting time, same as every year, and it has not moved. It has not moved at all, that's the trouble. It was a good deal further down the row in spring.
say narrator: He leads you between the bean-rows. At the end of the last row a figure stands on a post: sack-cloth head, a hat with a split brim, arms out along a crosspole. The wind is blowing. The arms are not moving with it.
say cobbold: It's looking at me. I'll not say how I know. I have asked it to stop and it said, very politely, that it would.
stage bean_field col mawkin
say pickett: Good morning. Mind the step.
say narrator: The voice comes from the sack. It is dry and soft, like someone speaking from the far end of a barn. Nobody near you moves.
ask "A scarecrow said good morning."
  option "Answer it politely" -> a1_pickett_polite
  option "Take Hew's side. It has to go" -> a1_pickett_burn
  option "Say nothing and back away slowly" -> a1_pickett_back
end
label a1_pickett_polite
say col: Good morning.
say pickett: Thank you. It is a lovely day for it.
say narrator: You find that you are smiling, which is not the reaction anyone else in the field is having.
goto a1_pickett_talk
label a1_pickett_back
say narrator: You back away one step. The sack-cloth head turns to follow you, slowly, the way a sunflower does.
say pickett: Please do not be frightened. I was told to stand still. I have been standing still. It is very long.
say col: ...Good morning.
say pickett: Good morning. Thank you.
goto a1_pickett_talk
label a1_pickett_burn
say col: Hew's right. It talks. It has to be dealt with.
say pickett: Please. I would rather not. I have not done anything. I have stood.
say cobbold: There. Hear that? That's no scarecrow.
say narrator: He is holding a billhook and he is not holding it well. He is a man who has been frightened for a week and wishes to have been right about it.
ask "Pickett has not moved. It sounds very tired."
  option "Stand between Hew and the post" -> a1_pickett_defend
  option "Let Hew do it" -> a1_pickett_let
end
label a1_pickett_let
say narrator: You step aside. Hew lifts the hook. The scarecrow does not flinch; it does not have the knack.
say pickett: Thank you for the loaf you were carrying. I could smell it from here.
say narrator: Hew lowers the hook. His hands are shaking. He is a good man, in the way of a man who has never been asked to be anything else, and he cannot do it.
say cobbold: Take it. Take the thing away, Odren's lad. I'll not have it burned and I'll not have it stay.
goto a1_pickett_talk
label a1_pickett_defend
add bond_pickett 2
say col: Put it down, Hew. It has been polite to you the whole time.
say cobbold: It's not a person!
say col: It said good morning. Nobody else said good morning to you today.
say narrator: He looks at the hook. He looks at the post. He puts the hook down in the dirt, slowly, as if it might go off.
say cobbold: Take it, then. Take it away from my beans. I'll not have it burned and I'll not have it stay.
goto a1_pickett_talk
label a1_pickett_talk
say pickett: I do not know what I am. I woke up in the spring. Something fell out of the sky onto the post. It was very warm. Then I knew words.
say col: What words do you know?
say pickett: Good morning. Mind the step. Lovely weather. Is that your dog. I am sorry for your loss. People say them going past. I keep them.
say narrator: It says it as one tells a list of treasures.
say pickett: Hew called me a picket. It is the pole. I have decided that is my name. Pickett. It has two of the letters. I asked someone to spell it for me.
ask "It has a name and nowhere to go."
  option "Give it the heel of your loaf" -> a1_pickett_bread
  option "Ask if it would like to come with you" -> a1_pickett_come
  option "Tell it you cannot take it anywhere" -> a1_pickett_no
end
label a1_pickett_bread
set gave_pickett_bread 1
add bond_pickett 1
say narrator: You break the heel off Alys's loaf and hold it up. A hand of rag and straw comes down off the pole, very slowly, and takes it. The straw fingers are warm.
say pickett: Thank you for the loaf. I am keeping the crumb.
say narrator: It does not eat. It puts the crust inside its coat, against the sacking where a heart would be, and pats it.
goto a1_pickett_come
label a1_pickett_no
say col: I am sorry. I cannot take a scarecrow on the road.
say pickett: That is quite all right. Thank you. I will stand.
say narrator: It puts its arms back along the crosspole. It does it so carefully that you feel it, a long way down, like a stair that is not there.
say narrator: You walk four steps away. You stop. You turn around.
say col: Pickett. Do you know any stories?
say pickett: No. Not one. I would very much like to hear one.
say narrator: You come back.
goto a1_pickett_come
label a1_pickett_come
say col: I am going to Hinton Marrick tomorrow, for the Fair. I would like it if you came.
say pickett: I would like it. I have never been further than the end of the row.
say narrator: It climbs down off the crosspole one limb at a time, like a person getting out of a long bath. It is taller than you expected. It stands in the bean-row with its split hat and looks at everything.
say cobbold: Mind. It'll not eat the beans.
say pickett: I would not.
set pickett_joined 1
add bond_pickett 2
say narrator: Hew Cobbold watches you leave with his billhook hanging. He shouts after you that he would be obliged if you would not mention where you got it.
goto a1_hub
label a1_beans_again
say narrator: Pickett is waiting at the gate where you left it. It is watching a bee go past, with the attention of a man reading a letter.
goto a1_hub

# ------------------------------------------------------------ the forge: Gib
label a1_go_forge
if a1_forge >= 1 goto a1_forge_again
set a1_forge 1
add a1_visits 1
stage forge col gib
say narrator: You hear the forge from the lane: a hammer, a shout, the long sizzle of iron going into water, and somebody singing to a horse.
say gib: There he is! Well. There you are. Hang on, Daisy, I'm talking. You've heard, then. Everyone's heard.
say narrator: Gib Tarrant is twenty-two, a head taller than his father and built like a barn door that has learned to grin. He has soot on one cheek and a horseshoe in each hand. The horse he is singing to is not impressed by the song.
say gib: Odren. I'm sorry. He was a good one. He gave me a penny every Candlemas for nineteen years and never once told my father.
say col: I did not know that.
say gib: Course not. It was a secret. That was the point of the penny.
say narrator: He puts the shoes down. He wipes his hands on his apron with great care, a man buying time.
say gib: What are you going to do?
ask "Gib asks it flatly, without the grin."
  option "Tell him the truth: Odren sent me away" -> a1_gib_truth
  option "Say you don't know yet" -> a1_gib_unsure
  option "Deflect. Ask about Daisy's shoes" -> a1_gib_deflect
end
label a1_gib_truth
add bond_gib 2
say col: He told me to find three things and put something right. I do not know what. I will not be coming back to the village for a good while.
say gib: Three things. Not a very helpful number.
say col: It is the number I have.
say gib: Mm.
say narrator: He looks at the horse, the anvil, the bunting through the door. He looks at all of it as if for the last time.
goto a1_gib_decide
label a1_gib_unsure
add bond_gib 1
say col: I do not know yet. Something is expected of me and I have not been told what.
say gib: That's a worse place to be than knowing.
say col: It is.
goto a1_gib_decide
label a1_gib_deflect
say col: Is Daisy's off-fore loose?
say gib: Don't. I'll tell you if she's got a loose shoe. I'm asking if you're all right.
say narrator: There is nowhere to put the next sentence. You look at the horse for a time. Gib lets you.
goto a1_gib_decide
label a1_gib_decide
say gib: I've never been further than Hinton Marrick.
say col: I know.
say gib: I've been to Hinton Marrick eleven times. It has a bridge. That is all I can tell you about the world.
say col: Gib.
say gib: I'm not scared. I'm just standing very close to the door.
ask "He has already decided. He wants to be told he can."
  option "Tell him to stay. It will be dangerous" -> a1_gib_stay
  option "Tell him he can come, if he wants" -> a1_gib_welcome
  option "Say nothing, and just wait" -> a1_gib_wait
end
label a1_gib_stay
say col: Stay. It is dangerous, and I do not know the half of it. Your father needs you.
say gib: My father needs a second pair of hands and has a third in the shed, which is mine, and I'm not what he needs. I wasn't asking, you know.
say col: I know.
say gib: Good. We understand each other.
goto a1_gib_joins
label a1_gib_welcome
add bond_gib 1
say col: Come, then. If you want to.
say gib: I thought you'd never ask. I have asked myself eleven times and had it in the neck every time.
goto a1_gib_joins
label a1_gib_wait
add bond_gib 1
say narrator: You say nothing. He holds your look for a count of three, then four, and then the grin comes back, slowly, like a tide.
say gib: Right. Right! I'll get my bag. I'll be at the gate at dawn.
goto a1_gib_joins
label a1_gib_joins
set gib_joined 1
add bond_gib 1
say narrator: He is already looking for his good boots. Daisy puts her head over the half-door and watches him go with a long, pale look. He kisses her on the nose. She tolerates it.
say gib: Gate. Dawn. Don't be late, and don't be early either, I'll not be dressed.
goto a1_hub
label a1_forge_again
say narrator: Gib is packing and unpacking the same bag. He holds up two shirts and asks which is more heroic. They are the same shirt.
goto a1_hub

# ------------------------------------------------------------ the hearth-house: the Dole
label a1_go_hearth
if a1_visits < 2 goto a1_hearth_wait
set a1_hearth 1
add a1_visits 1
goto a1_dusk

label a1_hearth_wait
stage hearth_house col alys
say alys: Not yet, my duck. Come at dusk, once you've seen to your own people. Go on, see Gib and Hew about whatever they want, and then come back and be quiet.
goto a1_hub

label a1_dusk_done
goto a1_dusk
label a1_dusk
stage hearth_house col alys
say narrator: It is dusk on the eve of the Fair. The hearth-house is closed and the lamps are lit, and the whole village smells of baking: bread, plum, nutmeg, a sweet burnt thing in a pan.
say alys: Shut the door. Not the latch, the bolt. Now sit, and do not touch anything hot, and listen.
say narrator: She has a cloth over her arm, and under it something that she is carrying like a sleeping child. Her face has a look you have never seen on it: the look of a woman who has been working up to a sentence for nineteen years.
say alys: Odren did not come to me for much. I told you that. But he came once more, eleven days ago. He asked me to take something out of the oven for you when the time came, and not to ask him why.
say col: The oven.
say alys: The mother-oven. Forty years I have baked on that floor. Nothing ever goes stale on it, and no loaf ever burned, and none of my hens ever went off lay in a hard winter. I thought it was my good hands.
say narrator: She turns back the cloth.
say narrator: It is a flat stone, a little bigger than your hand, the colour of a lit window. It is warm. It is not warm as a stone warmed by an oven is warm. It is warm from the inside, like a loaf, like a held hand. On its face is a stamp: nine rays and a dot. You have eaten its print every day of your life.
say alys: The stamp on the crust. It's not mine. I only copy it.
ask "You are looking at a piece of something very old."
  option "Take it" -> a1_dole_take
  option "Turn it over first" -> a1_dole_turn
  option "Ask Alys what it is" -> a1_dole_ask
end
label a1_dole_ask
say col: Alys. What is it?
say alys: I do not know, my duck. I know that it is warm and that I have been afraid of it for forty years and I have kept the best bread in the Hundred.
say alys: I know that it is the sort of thing that people come for.
goto a1_dole_turn
label a1_dole_turn
say narrator: You turn it over. On the back, cut small and very old into the stone, there is a line of letters. They run the wrong way. You have to hold it to the lamp and read it as you would read a word in a window.
say narrator: WHAT FEEDS YOU IS FED UPON.
say alys: I never had the letters for that. I only had the thought that it was a warning.
say col: Of what?
say alys: I'd tell you, if I knew, and I'd tell you a good deal else.
goto a1_dole_take
label a1_dole_take
set has_dole 1
say narrator: The stone is in your hands. For the first time in your life, you are not hungry. The thing that has always sat just under your ribs, the little cold hunger you thought was a part of being awake, has gone quiet, like a dog that has been fed.
say narrator: You do not know that this is a piece of a dead god. You know only that it is warm, and that you would not let it go for anything.
say alys: There. It's off my floor, and I'll tell the village the oven wants a new brick, and nobody will believe me and nobody will ask. Wrap it. It does not like the cold.
say narrator: She hands you a square of oilcloth. You wrap the stone like a bun and put it inside your shirt, where it stays warm against you for the rest of the night.
ask "Alys has one more thing. She is holding it out."
  option "Take the folded paper" -> a1_receipt_take
  option "Ask what it is first" -> a1_receipt_ask
end
label a1_receipt_ask
say alys: An enrolment receipt. The Cobbolds' baby, born at the Michaelmas, entered and stamped. It goes to the Hearth Office in Hinton Marrick for the Fair. I'd give it to the carter, but he'd lose it.
say col: Is it important?
say alys: It is a child's name on a piece of paper that says she'll be warm. That is as important as paper gets.
goto a1_receipt_take
label a1_receipt_take
set carry_receipt 1
say narrator: You put it in your coat. It is very light.
say alys: Eat something. Sleep. Don't let that stone out of your sight, and don't let anyone ask what you've got in your shirt.
add bond_alys 2
say narrator: She hugs you, quickly and hard, once, as though she did it only because she had run out of other ways. Her apron smells of flour and woodsmoke. It is the smell of every home you have ever had.
say alys: Go to your Fair. And, my duck. If anyone ever asks me, I never saw a stone.
heal
say narrator: You sleep in the loft above the hearth-house, with the oven ticking below you and the stone warm against your ribs. You dream of nothing, for the first time in a week.
goto a1_morning

# ------------------------------------------------------------ the road to the Fair
label a1_morning
stage lane col gib
say narrator: Dawn. The gate. Gib is there before you, in a clean shirt, with a bag the size of a calf and an expression that says he has been there since midnight.
say gib: I'm early. Don't say anything. I couldn't sleep.
if pickett_joined >= 1 goto a1_morning_pickett
say narrator: The lane is empty of scarecrows. You hear the road wake up, and nothing speaks to you from the hedge.
goto a1_road
label a1_morning_pickett
stage lane mawkin gib
say pickett: Good morning. Mind the step.
say gib: ...Is that Hew's scarecrow.
say col: It is Pickett. He is coming.
say gib: Right. Right. And it talks.
say pickett: I am sorry for your loss. I am keeping the crumb. Lovely weather for it.
say gib: Oh, that is lovely. That is dreadful. I like it. Does it do the whole of the road?
add bond_pickett 1
add bond_gib 1
goto a1_road
label a1_road
say narrator: Hinton Marrick is eleven miles by the old drove road, through apple-orchards and beech-wood and past a great many places where pigs have been.
say gib: Tell us a story, then. Go on. It's eleven miles.
say col: What kind of story?
say gib: Any kind. Pickett wants one. Don't you, Pickett.
say pickett: Very much. Thank you.
ask "Gib wants a story. Pickett wants one very much."
  option "Tell the one about the cat who owned a mill" -> a1_story_cat
  option "Tell them about Odren, the real Odren" -> a1_story_odren
  option "Tell the one about the hungry stone" -> a1_story_stone
end
label a1_story_cat
add bond_pickett 1
add bond_gib 1
say narrator: It is a silly story. A cat inherits a mill from a miller who did not know the cat could read. The cat grinds nothing but is paid in butter. It is a poor story and you tell it badly, and Gib laughs until he has to hold the gate.
say pickett: Thank you. I will remember it. Mill. Cat. Butter.
goto a1_arrive
label a1_story_odren
add bond_pickett 1
add bond_gib 1
say narrator: You tell them the true thing: that he ate the heel of every loaf, that he covered his letters with a bowl, that he could not tell a joke and never stopped trying.
say narrator: You do not tell them how he died. They are quiet. It is a good quiet. Gib gives you the last of his bread without looking at you, which is what one does.
say pickett: Thank you. I will keep him. Not his name. The heel.
goto a1_arrive
label a1_story_stone
add bond_pickett 1
add bond_gib 1
say narrator: You invent it as you go: a stone in a village oven that is hungry for something it cannot name. The stone is warm against your ribs. You do not say that it is there. Nobody asks how you knew the ending.
say gib: What happens to the stone?
say col: I haven't decided.
say pickett: I hope it is fed.
say narrator: Nobody says anything for a while.
goto a1_arrive
label a1_arrive
say narrator: By noon you can smell Hinton Marrick before you can see it: frying, horses, cider, wet wool, sixty kinds of cheese.

# ------------------------------------------------------------ Hinton Marrick: the Harvest Fair
label a1_fair
stage market col gib
say narrator: The Harvest Fair fills the whole of the market-square and spills into the lanes: stalls under striped awnings, horses in the shafts of carts, a bear on a chain that is not a bear but a man in a skin and quite unhappy about it.
say gib: It has a bridge! I told you. It's right there, look.
say narrator: Banners of the Hundred hang from every window. Over the market cross a great banner of the Crown hangs, nine rays and a dot, in a gold that has faded to custard.
say gib: Right. Eat first. Then everything.
say narrator: The Fair is yours to walk. The board stands by the cross, the cheese-roll is south-east, the old soldiers' wagon is south-west, and the stalls along the street will sell you things. Walk into the lamplighter by the cross when you are ready for evening.

label a1_fair_hub
if fair_visits >= 3 goto a1_fair_end_ready
roam hinton_marrick
label a1_fair_wait
if fair_visits >= 2 goto a1_fair_end_ready
say gib: Not yet. I haven't had the pie. You don't leave a fair before the pie.
goto a1_fair_hub

# ---- the quest board
label a1_fair_board
if fair_board >= 1 goto a1_fair_board_again
set fair_board 1
add fair_visits 1
say narrator: The quest board by the cross is a plank on two posts, with a number of notices pinned to it in layers, like a shed of old paint. Most are for strayed pigs.
say narrator: Three are in the clerk's careful hand and have a coin-mark at the bottom.
label a1_fair_board_hub
ask "Three notices still have a coin-mark. Take one?"
  option "RATS in Marrick Mill. A bounty on every tail" -> a1_board_rats
  option "A RAM that won't leave Tallow Hill. Please fetch" -> a1_board_ram
  option "PEARS. Harl's pears are not ripe. Is this natural?" -> a1_board_pears
  option "That is enough. Back to the Fair" -> a1_fair_hub
end
label a1_board_rats
if fair_rats >= 1 goto a1_board_done_before
set fair_rats 1
stage cellar col
say narrator: Marrick Mill is a tall, tired building at the edge of the town with the wheel stopped and the pond gone green. The miller, a thin man named Aldous, meets you at the door with a broom and an apology.
say narrator: "They're big," he says. "Bigger than they were. I don't like it. They look at you."
say narrator: In the dim of the grain-floor something stirs, and keeps stirring, and comes up out of the sacks the size of a terrier.
fight mill_rat win=a1_rats_won lose=a1_rats_lost flee=a1_rats_fled
label a1_rats_won
say narrator: The rat lies still. The miller counts the tail twice, pays you out of a tin, and says very quietly that this is the third that size this month.
add coin 4
stage market col gib
goto a1_board_back
label a1_rats_lost
say narrator: The rat drives you out of the mill door in a flurry of flour. Gib hauls you up by the collar, cheerful and appalled. The miller sighs and says it was a good try.
heal
stage market col gib
goto a1_board_back
label a1_rats_fled
say narrator: You leave the mill at a speed you do not intend to describe. The miller is not surprised.
stage market col gib
goto a1_board_back
label a1_board_ram
if fair_ram >= 1 goto a1_board_done_before
set fair_ram 1
stage woods col
say narrator: Tallow Hill is a green lump outside the town with a stone wall round it and a single ram standing on top. It is a good ram, thick-fleeced, with a bronze bell on a leather collar. It does not graze. It stands, looking south.
say narrator: The shepherd, a girl of twelve, says it has stood there for six weeks. "He won't go home. I've asked him. I've carried him down and he walks back up."
say narrator: When you walk up the hill, the ram turns and looks at you. It has the kind of look a dog gives you when it hears a car coming a long way off.
say narrator: You try to coax it. It does not move. The bell does not ring. You have the strange feeling that if you were to take hold of the bell, something would be taken from the world as well as the ram.
say narrator: You leave it alone. The girl is disappointed. You give her a coin for her trouble. It is a very small coin.
add coin -1
stage market col gib
goto a1_board_back
label a1_board_pears
if fair_pears >= 1 goto a1_board_done_before
set fair_pears 1
say narrator: Harl's orchard is outside the town. He takes you down the rows himself, a worried, whiskery old man with a wheelbarrow of windfalls, all of them green.
say narrator: "Every year of my life they're ripe by Michaelmas. Every year. I've put a sprig of rue on the trunk. Nothing."
say narrator: You taste one. It is as hard and sour as a stone, and then, as you chew, as it goes down, you feel the whole orchard hold its breath.
say narrator: Harl says nobody has been to look. He says the Hundred's Reeve says the pear tax has been paid and there can be no complaint. You say you will tell someone. You do not know whom.
goto a1_board_back
label a1_board_done_before
say narrator: Someone has already taken that notice. There is a pin in the board, and a clean square.
goto a1_fair_board_hub
label a1_board_back
say narrator: When you come back to the cross, Gib is on his third pie and the board is shorter by one notice.
goto a1_fair_board_hub
label a1_fair_board_again
say narrator: The board is picked clean of anything you want. A new notice has already been pinned over the pears: DEAR SIR, THE CROWN THANKS YOU FOR YOUR PATIENCE.
goto a1_fair_hub

# ---- the cheese-roll
label a1_fair_cheese
if fair_cheese >= 1 goto a1_cheese_again
set fair_cheese 1
add fair_visits 1
stage market col villager
say fenner: ROLL, ROLL, ROLL! Eight pounds of Hinton Marrick's best, down the Cheeseward at noon, and the first man or woman to catch it keeps it! A prize of six coin and a pie! Who'll roll?
say narrator: The Cheeseward is a green hill behind the town, steep enough to be rude. A great cartwheel of cheese sits at the top in a sling. A long line of the foolish and the hopeful is jostling for a place.
say fenner: You! Odren's, er. You with the sword. Will you roll for Nether Shilling?
say gib: Oh, we will, we will. Put me down. I'm quick. I'm very fast. I'm a farrier's son.
ask "Who should run after the cheese?"
  option "You run it yourself" -> a1_cheese_me
  option "Let Gib. He is dying to" -> a1_cheese_gib
  option "Ask Pickett. It's very patient" -> a1_cheese_pickett
end
label a1_cheese_me
set cheese_who 1
say narrator: You run. Of course you run. The cheese goes, and for a moment it is beautiful: eight pounds of rolling rind, a golden wheel taking the hill in great, bouncing, thoughtless leaps.
say narrator: You put on speed. You go head over heels twice, take a boy's knee in the ribs, and arrive at the bottom face down in a patch of nettles, a full second behind a woman in a skirt who has the cheese and a look of pure serenity.
say fenner: Bad luck, lad. Next year! Here's a pie for your trouble.
add coin 1
add bond_gib 1
goto a1_cheese_after
label a1_cheese_gib
set cheese_who 2
add bond_gib 2
say narrator: Gib goes down that hill like a landslide with a song on. He loses his boots at the second bounce, his hat at the third and his dignity at the fourth. He ends up under the cheese, on his back, whooping, with his arms around it like a man who has caught a wife.
say fenner: First! Six coin and a pie to the young fool from Nether Shilling!
add coin 6
say gib: I'M A HERO. Tell my father. Tell everybody. I'm a hero of the Hundred of Pannage and I have a cheese.
goto a1_cheese_after
label a1_cheese_pickett
set cheese_who 3
add bond_pickett 2
say narrator: Pickett stands at the top of the hill, very upright, with its hat on straight, and listens to the shouting with great interest. The bell rings.
say narrator: It does not run. It walks. It walks all the way down the Cheeseward, not fast, saying good morning to everybody it passes, and the cheese, which has had a bad day, stops against its shin.
say fenner: ...Well. It's caught. I'll not say it's not caught. That's the rule. Six coin and a pie, and I'd like to hear no complaints.
add coin 6
say pickett: Thank you. Is it a prize? I would like to share it.
say narrator: It gives the cheese to a small boy at the foot of the hill, who is overcome. The boy's mother is not sure whether to thank it or to take him home.
goto a1_cheese_after
label a1_cheese_after
say narrator: The whole market is laughing and the sun is out. For a quarter of an hour you forget what you are carrying. Nobody knows what you are carrying. You are three people eating pie in a field.
goto a1_fair_hub
label a1_cheese_again
say fenner: Next year, lad. Come back next year!
goto a1_fair_hub

# ---- the soldiers of the Ninepenny Foot
label a1_fair_foot
if fair_foot >= 1 goto a1_foot_again
set fair_foot 1
add fair_visits 1
stage market col tench
say narrator: In the shade at the corner of the square stands a carrier's wagon with the tilt up and six men sitting on the tailboard, eating bread without hurrying. They have a faded uniform in common, red once, and a way of sitting that says they have done this for a very long time.
say tench: Mind the step. Corporal Tench, of the Ninepenny Foot. Sit down if you've a mind. We don't bite. We can't afford to.
say narrator: He is fifty or so, lean as a rake, with the old soldier's habit of looking at your boots first and your face second.
say tench: You'll have the look of someone who can write. Or someone with a sword, which is as good. We're on our way home on a furlough nobody has paid for.
ask "Corporal Tench has a long face and a short ration."
  option "Ask about the Foot" -> a1_foot_ask
  option "Ask what he wants" -> a1_foot_want
  option "Offer him your pie" -> a1_foot_pie
end
label a1_foot_pie
add coin -1
say col: Have my pie. I have had enough.
say tench: That is the best offer I have had this week, and I've had the colonel's. Thank you.
say narrator: He splits it six ways with a knife and a respect for exactness that no cook ever managed.
goto a1_foot_want
label a1_foot_ask
say tench: We're the Ninepenny Foot. The Crown's infantry. Ninepence a day and a share of the marrow-warm bread, which is to say bread that's warm, which is the sort of bread that costs us ninepence a day.
say tench: We've been in Slagmouth four winters. Do you know what it is to be cold in a barracks and be told the stoves are throttled? For the good of the pipe?
say col: What pipe?
say tench: That's what I said. Nobody will tell me what pipe.
goto a1_foot_want
label a1_foot_want
say tench: The truth of it is, we're owed. Eleven months, the six of us. A sergeant wrote it down once, and it went to the Paymaster, and he lost it, and the Paymaster's clerk, a bloodless man, said it was in the Tally. I'd like to know what that means.
say tench: You've the look of a lad who'll go where we can't. If you're ever in Slagmouth, in the Liberty, ask for the paymaster's hut, and have a word. About the pay. Just a word. A word from someone who hasn't got a number.
ask "He is not asking for charity. He is asking for a word."
  option "Promise to have a word" -> a1_foot_promise
  option "Say you cannot promise what you cannot keep" -> a1_foot_honest
end
label a1_foot_promise
set tench_petition 1
say narrator: He writes your name in the margin of a little greasy book, with the date, and then crosses it out and writes it again, as if to be sure.
say tench: Good lad. That's one honest promise in this Fair. I'll hold you to it.
say narrator: You feel the promise settle on your shoulders like a coat, a small, plain, entirely real weight. You are not sure it will be easy to carry.
goto a1_foot_end
label a1_foot_honest
say col: I cannot promise that. I do not know where I will be.
say tench: No. Fair's fair. I'd rather a man said so.
say narrator: He gives you a grim sort of nod, one that has an apology in it, for having asked.
goto a1_foot_end
label a1_foot_end
say narrator: The men in the wagon watch you go. One of them lifts a hand, and then puts it down, as if lifting it were too expensive.
goto a1_fair_hub
label a1_foot_again
say tench: Mind the step. Remember me to someone with a bigger voice.
goto a1_fair_hub

# ---- evening: the Hushhound
label a1_fair_end_ready
stage fair_dusk col gib
say narrator: The sun goes down on the Harvest Fair. The stalls light their lanterns, one by one, until the whole square is a bowl of small gold flames. Somewhere a fiddler starts up. Somebody begins a dance.
say gib: Do you know I've not thought about anything in three hours? Isn't that a wonderful thing?
say narrator: It is the best evening of your life. You are fully aware of it, and aware of how the awareness feels, the way one is aware of a tooth that has stopped aching.
say narrator: And then the music stops. It does not stop as music stops, with a bar and a pause. It stops as if someone had put a hand over every instrument at once.
say narrator: There is no sound. The fiddler is still sawing. His mouth is open. You can see the bow moving. Nothing comes out.
say gib: ...I've gone deaf.
say narrator: A silence is moving through the square, from the north, and it has a shape. It comes between the stalls at the height of a child's chest, white-eyed, long in the muzzle, soundless as a snowfall.
say narrator: A dog. It is not a dog. Its paws leave no print. Where it passes, the lantern flames shiver and go out, one after another, like a held breath.
if pickett_joined >= 1 goto a1_hush_pickett
goto a1_hush_fight
label a1_hush_pickett
stage fair_dusk col mawkin
say pickett: Hello. I am sorry. You are very quiet.
say narrator: It says this to the hound with total kindness. The hound turns its pale eyes to the scarecrow and stands very still, and for a moment you think nothing will happen.
goto a1_hush_fight
label a1_hush_fight
say narrator: The hound lowers its head. It has no sound to make, so it makes the shape of one: a snarl with no air in it. And it comes.
fight hushhound win=a1_hush_won lose=a1_hush_lost
label a1_hush_won
set hound_won 1
say narrator: The hound falls. It does not howl. It lies in the dust of the square, and its pale eyes go dark, and the silence lifts all at once, with a roar of noise like surf breaking: people screaming, glasses dropping, the fiddler's bow on the string.
say narrator: Where it lay, there is only a smear of something like ash, and a single rime of frost on the cobbles that goes at once. Nothing else. A good dog would have left a body.
say gib: What. WHAT was that.
say col: I do not know.
say gib: You do. You have the face. The face of a person who is going to tell me later.
say narrator: He is right. You do. You will. You do not tell him now.
goto a1_masks
label a1_hush_lost
say narrator: The silence closes in. The hound has you down, and for a long moment there is nothing, a roaring in the blood and no sound, and the white eyes over you, patient.
say narrator: And then Gib hits it with a ham. A whole ham, off a stall, with both hands. The hound falls over. It gets up. Pickett, or Gib, or the whole of the fair, drives it into the dark.
heal
say narrator: When it is over you cannot say who did what. People are shouting, and one man is on his knees thanking the saints for his hearing. You sit in the dust and laugh until it hurts.
goto a1_masks

# ---- the Order
label a1_masks
stage fair_dusk col reckoner
say narrator: It is when the crowd has begun to breathe again that you notice the men at the edge of the square.
say narrator: Eight of them. They wear grey coats, and the grey is not the grey of the town but a dead flat grey like fog on a window. Their faces are covered, each by a plain mask of pale cloth with the eyes cut out.
say narrator: They are not shouting. They are not hurrying. They are walking into the market in a line, and the people are making room for them without knowing why.
say reckoner: Bring the one with the sword. There's no name to ask for. There is no name on the Roll. Bring the one who has been carrying a hearth-stone in their shirt.
say gib: ...Run.
say col: Gib.
say gib: Run. Now. Run, and I'll come after.
say narrator: He has put himself between you and the line of grey coats, with a poker he took from nowhere. He looks very young. He is not scared, he said. He is only standing very close to the door.
ask "The Reckoners have not drawn a weapon. They don't need to."
  option "Stand and fight beside Gib" -> a1_mask_fight
  option "Take Gib by the arm and run" -> a1_mask_run
end
label a1_mask_run
add bond_gib 1
say narrator: You take Gib by the collar and you run. For a moment he resists, and then he doesn't. You go through the crowd at the back of the square like a pair of boys with a stolen cake.
say narrator: Behind you the line of grey coats is still walking. They do not hurry. They never hurry. It is the most frightening thing you have ever seen.
goto a1_woods
label a1_mask_fight
add bond_gib 1
say narrator: You draw the Talon. It does not feel like a blade, or not like any blade you have held. It feels like something lent.
say reckoner: A pity. It would have been cleaner.
fight reckoner_man win=a1_mask_won lose=a1_mask_lost flee=a1_mask_fled
label a1_mask_won
say narrator: The first of the grey coats goes down on his knees. The others do not stop. The one on his knees looks up at you through the eye-holes, and says quite kindly:
say reckoner: That's one. There are seven.
say narrator: You do not wait to be told twice. Gib has you by the sleeve. You run.
goto a1_woods
label a1_mask_lost
say narrator: You are on your back, and the sky is a very long way up. A grey hand takes the Talon from you, looks at it, and hands it back, as one returns a coin to a child.
say reckoner: Not yet. The Quarter Day, they said. We only came for the stone. That is not for us to ask of you.
say narrator: And then Gib hits him with a stool. And then there is a great deal of running.
heal
goto a1_woods
label a1_mask_fled
say narrator: You do not remember choosing to run. You remember the sound of your own boots. You remember Gib's face.
goto a1_woods

# ---- into the woods
label a1_woods
stage woods col gib
say narrator: You run until the town is only a glow behind the trees and the music is gone. The Pannage woods are old, wide-trunked beech and oak, with pig-tracks between them. You stop in a hollow beside a fallen tree and your lungs hang out of you like a dog's tongue.
say gib: I told you I wasn't scared. I'd like to retract that.
if pickett_joined >= 1 goto a1_woods_pickett
say narrator: It is only the two of you. You listen for a long time, and nobody follows.
goto a1_woods_stone
label a1_woods_pickett
stage woods mawkin gib
say pickett: Good evening. I have found you. I walked. It was a very long way.
say gib: You WALKED. Through all of that.
say pickett: Nobody stopped me. I do not think they could see me. I was holding very still.
say narrator: It sits down by the fallen tree. It takes the crust of bread out of its coat and checks that it is there. It is.
add bond_pickett 1
goto a1_woods_stone
label a1_woods_stone
say narrator: You take the Dole out of your shirt. It is warm in your hands, and in the dark it gives off the faintest light, like the last of an oven. All three of you look at it.
say gib: That's what they wanted.
say col: Yes.
say gib: Odren's three things.
say col: The first of them.
say gib: Then there are two more, and they'll be after us for both. Well. At least I know what I'm standing next to.
if took_the_coat >= 1 goto a1_coat_letter
goto a1_act_end
label a1_coat_letter
say narrator: In the coat's lining, under your left arm, the stiff thing you did not look at is still there. You touch it again. It crackles. You are not ready. It can wait one more night.
goto a1_act_end

label a1_act_end
say narrator: The Hundred of Pannage lies behind you. In front is the long way south and east, to a place where the sea is a field and the field is a debt.
card
END OF ACT ONE
THE HUNDRED OF PANNAGE
ACT TWO: THE SOKE OF SALTERNS
is not written yet.
Thank you for playing.
end
goto the_end
