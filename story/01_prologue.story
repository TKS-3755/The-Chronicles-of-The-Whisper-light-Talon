# PROLOGUE: THREE NIGHTS  (Layer 1, planted)
# Odren is resolute, then softens, then walks out of the front door. See docs/PLOT_OUTLINE.md.

label start
stage dark
card
THE CHRONICLES OF
THE WHISPER-LIGHT TALON
THE SUNDERED SKY
end
card
PROLOGUE
THREE NIGHTS
Nether Shilling, in the Hundred of Pannage.
Eleven days before Quarter Day.
end

# ------------------------------------------------------------------ FIRST NIGHT
label night_one
stage kitchen col odren
say narrator: Supper at Odren's table is the same every night: barley, the heel of a loaf, and a silence the old man calls digestion.
say narrator: He is a long, grey man with a stoop he apologises for by never sitting down properly. He has raised you since before you could talk. In nineteen years he has not once raised his voice.
say odren: Before the tallymen come, you and I will settle one small thing. A name for the house. A hearth-name, spoken and never written.
say odren: They keep a Roll in this village, and you are not on it. I mean to keep it so. When a stranger asks what to call you, I would like to have an answer ready.
name "What will you have Odren call you?"
say odren: $. Good. A name you picked sits better than one handed down. Pask after it, if anyone wants a second half. There is a Pask in every hundred.
say odren: Now. Eat. The barley is not improved by being looked at.
say col: It's grey.
say odren: It is barley. Barley is grey, and honest, and cheap. Of the three you may pick two.
say narrator: Under the spoon-scrape and the stove-tick there is another sound: the scratch of a pen on the dresser, where a letter lies half written under an upturned bowl. He has covered it every night this week.

label supper_hub
ask "You have questions. Odren is eating, which means he is listening."
  option "Ask about the statue in the square" -> ask_statue
  option "Ask how old he is" -> ask_age
  option "Say the tallymen are early this year" -> ask_quarter
  option "Finish your supper and say nothing" -> supper_done
end

label ask_statue
if asked_statue >= 1 goto statue_again
set asked_statue 1
say col: The statue in the square. The one with my face. Everybody says it.
say odren: Everybody says a great many things in a place with one well.
say col: Gib says the mason must have known my father.
say narrator: Odren's spoon stops halfway to his mouth. It stays there for a count of four. It goes on.
say odren: The mason has been dead longer than this house has stood. Eat your barley.
ask "He did not look at you when he said it."
  option "Let it drop" -> statue_drop
  option "Press him" -> statue_press
end
label statue_drop
add odren_bond 1
say narrator: You let it drop. His shoulders come down a finger's width. He passes you the salt without being asked, which is how he says thank you.
goto supper_hub
label statue_press
say col: Who was it a statue of, then? It has a name on it.
say odren: It has a title on it. Titles are for statues. People have names, and the name you want is not in the Hundred.
say narrator: The door to that room closes quietly and from the inside.
goto supper_hub
label statue_again
say odren: The statue is a statue. Ask me about the barley.
goto supper_hub

label ask_age
if asked_age >= 1 goto age_again
set asked_age 1
say col: How old are you, anyway? Hobb at the mill says you were old when he was a boy.
say odren: Older than the barley and younger than the bread. Hobb at the mill says a great deal for a man who waters his flour.
say col: That's not a number.
say odren: It is the only one you are getting at table.
say narrator: He almost smiles. The almost lasts longer than the smile would have.
add odren_bond 1
goto supper_hub
label age_again
say odren: Still older than the barley.
goto supper_hub

label ask_quarter
if asked_quarter_day >= 1 goto quarter_again
set asked_quarter_day 1
say col: The tallymen were at Hinton Marrick before the pear-blossom was off. They're never early. Hobb says they're early.
say narrator: This time the spoon does not stop. It stops being a spoon at all: Odren puts it down very gently, like something that might go off.
say odren: Early.
say col: A fortnight, Hobb says.
say odren: Did Hobb say whether they were counting heads, or counting houses?
say col: ...Why?
say odren: No reason. Eat.
say narrator: He does not eat. You notice that he does not eat, and he notices that you notice, and neither of you says a word about it.
goto supper_hub
label quarter_again
say odren: Early or late, the tithe is the tithe. Eat.
goto supper_hub

label supper_done
say col: I'll wash up.
say odren: You will not. You will go to bed. The hens do not respect grief, and they will not respect a lie-in either.
say col: Grief? Who's died?
say odren: Nobody has died. It is a figure of speech. Bed.
say narrator: You climb to the loft. Below you a chair scrapes, a bowl is lifted from a page, and a pen begins to write. It writes for a quarter-hour. It stops. It begins again.
stage dark
say narrator: Somewhere past midnight the stove ticks as it cools, and you fall asleep to the sound of an old man trying to say something and not saying it.

# ------------------------------------------------------------------ THE SECOND DAY
label day_two
stage yard_day col
say narrator: Morning. Odren's list is on the table in his small square hand. One: eggs. Two: the loaf from the hearth-house. Three: the iron hook to Gib to be re-set. Four: turnips from the cellar. Five, struck out: something you cannot read.
say narrator: There is no hurry. There is, you notice, no hurry about anything this morning. He has done the washing-up himself.

label day_hub
if day_chores_done >= 3 goto day_evening
ask "Where first?"
  option "The hearth-house (the loaf)" -> go_hearth
  option "The forge (the hook)" -> go_forge
  option "The cellar (the turnips)" -> go_cellar
  option "The square" -> go_square
end

# ---- the hearth-house
label go_hearth
if visited_hearth >= 1 goto hearth_done_before
set visited_hearth 1
stage hearth_house col alys
say alys: Col! Your loaf's in the second rack, and it is not for eating on the way home. Odren hasn't the teeth for a crust you've pulled at.
say col: It's never lasted to the gate before.
say alys: Then I count that a good record.
say narrator: She is square and floury and fifty, and she keeps the Roll for Nether Shilling in a book bound in oilcloth on the end of the counter. She is writing in it now: a new name, a new birth, a child's mother waiting with her hands wrapped in her apron.
say alys: Enrolled and stamped, my duck. She'll be warm every winter of her life. Off you go.
say narrator: The mother thanks her three times. Alys writes the date, blots it, closes the book.
say col: What's the book, exactly? Everyone gets put in it.
say alys: Everyone gets Entered. It's the hearth's blessing on a child. A name, and the oven stays lit.
say col: I was Entered here, I suppose.
say narrator: Alys's hand is on the oilcloth. It does not leave the oilcloth.
say alys: Surely. Surely you were. Mind the loaf, it's hot.
ask "She answered a question you hadn't quite asked."
  option "Ask what she means" -> alys_press
  option "Take the loaf and thank her" -> alys_thanks
end
label alys_press
set pressed_alys 1
say col: Surely? Alys, either I was or I wasn't.
say alys: Odren walked into this hearth-house nineteen years ago with a squalling child under his coat and asked for a pennyworth of milk and nothing else. Nothing. He's not asked me for another thing since.
say alys: Whatever else I've done, and I have done a few things, I've never made that man sorry he asked for so little. Take your loaf.
say narrator: It is not an answer. It is a very kind person declining to give one.
goto alys_loaf
label alys_thanks
say col: Thank you, Alys.
say alys: Go on with you.
goto alys_loaf
label alys_loaf
say narrator: The loaf is warm and heavy. On the crust, pressed in before the bake, is a small round stamp: nine rays and a dot. You have seen it every day of your life and never once read it.
add day_chores_done 1
goto day_hub
label hearth_done_before
say alys: You've had your loaf, my duck. Go and be useful.
goto day_hub

# ---- the forge
label go_forge
if visited_forge >= 1 goto forge_done_before
set visited_forge 1
stage forge col gib
say gib: There he is! The Honourable Statue of Nether Shilling, come to see how real people work.
say col: I've brought the hook.
say gib: You've brought a hook that's been bent by a man who thinks tools are for hanging things on. Give it here.
say narrator: Gib is twenty-two and built like a door. He is the farrier's son, your cousin by some arrangement of aunts that has never been properly explained, and he has the loudest laugh in the Hundred.
ask "Gib is working the bellows one-handed. He is slower than he looks."
  option "Take the bellows for him" -> gib_help
  option "Lean on the doorpost and talk" -> gib_talk
end
label gib_help
set helped_gib 1

say narrator: You work the bellows. The coals swell from orange to white, and Gib, who has never accepted help in his life without making a joke of it, says nothing at all, and that is how you know he is grateful.
say gib: Same time tomorrow, then.
goto gib_forge_end
label gib_talk
say gib: Your old man came by yesterday. Stood there a full quarter-hour. Asked me to hold the mare's head while he looked at her feet.
say col: And?
say gib: He didn't look at her feet. He looked at my hands. Like a man pricing a cabbage. Then he nodded and said "Good," and went off.
say col: That's Odren.
say gib: That's Odren. I'm not saying it was odd. I'm saying it was odd.
goto gib_forge_end
label gib_forge_end
say gib: Hook's done. Tell him it's a decent hook, now. Tell him it's a hook a man could be proud of.
say narrator: The hook is straight and black and warm in your hand. For a moment, with the forge-light on it, it looks almost like something else.
add day_chores_done 1
goto day_hub
label forge_done_before
say gib: Go on. I've the hook done, and my father's looking.
goto day_hub

# ---- the cellar
label go_cellar
if cellar_won >= 1 goto cellar_done_before
stage cellar col
say narrator: The cellar steps are steep and wet, and the turnips are in the third bin from the foot. You count the bins aloud, because that is how you were taught not to be afraid.
say narrator: Something in the third bin is not a turnip. It rises with a rustle and a smell, and it has a great many opinions about the hour.
fight grain_rat win=cellar_win lose=cellar_lose flee=cellar_flee
label cellar_win
set cellar_won 1
say narrator: The grain-rat goes over in a heap of spoiled husks. You bag the turnips with a hand that shakes a little and is not ashamed.
add day_chores_done 1
stage yard_day col
goto day_hub
label cellar_lose
set cellar_won 1
heal
say narrator: You wake on the cellar steps with a stiff neck. A bag of turnips sits beside you, and a dead rat is on the top step. Odren has been down. He says nothing at all about it, then or later.
add day_chores_done 1
stage yard_day col
goto day_hub
label cellar_flee
say narrator: You back up the steps with the rat's complaints at your heels and shut the cellar door on it. The turnips can wait. They have been waiting longer than you.
stage yard_day col
goto day_hub
label cellar_done_before
say narrator: The turnips are already in the sack by the door.
goto day_hub

# ---- the square
label go_square
if visited_square >= 1 goto square_done_before
set visited_square 1
stage square col
say narrator: The square is nine cobbles and a well, and a statue on a plinth in the middle that someone has swept this morning.
say narrator: It is a figure in a long coat with a blade held point-down in front, both hands on the pommel. The stone face is worn at the nose and chin where children have touched it for luck. It is, you have been told since you could be told things, your face.
say col: Well, you do look surprised.
say narrator: Carved on the plinth, in the careful capitals of a craftsman paid by the letter: THE TALON HELD. THE TALON HOLDS.
say narrator: A girl of six comes up beside you and touches the stone nose and then, looking up at you, touches yours. She runs off giggling.
say narrator: You look at the stone for a long time. It looks back as it has always done, with an expression you could swear you have worn yourself.
goto day_hub
label square_done_before
say narrator: The stone face looks back. You decide you will not be doing this again today.
goto day_hub

# ------------------------------------------------------------------ SECOND NIGHT
label day_evening
stage kitchen col odren
say narrator: By the time the turnips are in the pot, the light in the window has gone the colour of old tea.
if visited_square >= 1 goto odren_knows_square
goto night_two
label odren_knows_square
say odren: You went to the square today.
say col: How did you know?
say odren: Because you are holding your chin. You do that when you are trying not to be somebody else.
goto night_two

label night_two
say narrator: He does not eat. For a while he does not do anything. The stove ticks.
say odren: I am going to tell you something tonight.
say narrator: He says it the way a man puts down a heavy parcel: carefully, at the first level surface.
say odren: It concerns the Covenant. What do they teach you at the hearth-house? Say it as Alys says it.
say col: That the Three keep the world sealed. The Crown, the Blade and the Hearth. That every child is Entered, every field is tithed, and the Blade stands ready.
say odren: Sealed.
say narrator: It is not quite a laugh. It is the shape a laugh leaves on a face when the laugh has gone out of it.
say odren: Sit. No: sit properly. Child, the word they use is not the word. The word is ... the word is a pipe, and you have been ... you are ...
say narrator: He stops. His mouth is still open on the next word. He closes it.
say odren: There is an oath. It is not a clever one. It is only the kind that holds because a man keeps it.
ask "He is gripping the edge of the table. It does not look like temper."
  option "Tell him he doesn't have to" -> night_two_release
  option "Say you're listening, as long as it takes" -> night_two_listen
end
label night_two_release
say col: You don't have to. Whatever it is. It can wait.
say narrator: Relief goes across his face and is gone so fast you might have imagined it, and behind it comes something that looks very like shame.
say odren: Yes. It can wait. You are a kind child.
goto night_two_end
label night_two_listen
add odren_bond 1
say col: I'm listening. I'll sit here until the stove goes out.
say odren: I know you will. That is the trouble with you: you always would.
say narrator: He tries again. The sound he makes is the sound of a man lifting a weight he has dropped nineteen years ago and finding it has become part of the floor.
say odren: Nearer two hundred and fifty, if you wanted to know. I have been counting. It has not helped.
say col: Two hundred and fifty what?
say odren: Yes. Quite. Go to bed, child.
goto night_two_end
label night_two_end
say odren: Go up. I will see to the stove.
stage dark
say narrator: In the loft you lie with your face to the rafters. Below, a chair scrapes, and a drawer opens, and a page crackles.
ask "The loft hatch is a hand's width open. Light comes up in a bar."
  option "Slip to the hatch and listen" -> listen_yes
  option "Turn over and shut your eyes" -> listen_no
end
label listen_yes
set listened 1
stage kitchen
say narrator: Odren is reading, aloud, to the stove, which is the only audience he has ever trusted.
say odren: "My dear child. If you are reading this then I am a coward twice over, once for writing it and once for not being here to say it. They told you the Covenant is a seal. It is not a seal. It was never ..."
say narrator: The page goes into the stove. You hear the paper curl and the small tick of ink taking light.
say odren: Forgive me, Alys. I made you lie for nineteen years, and you did it so well that I let myself believe it was only a kindness.
say narrator: Then he says your name. Only your name, once, as one says the name of a thing one is trying to remember by heart. You do not know what to do with that, so you do nothing, and are ashamed of it for a long time after.
stage dark
goto night_two_sleep
label listen_no
say narrator: You turn over and shut your eyes. You do not hear the stove take whatever he feeds it. You will wish, later, that you had.
goto night_two_sleep
label night_two_sleep
say narrator: Sleep comes late, and in the grey before dawn you wake once to a sound you cannot place: a very old man crying with his mouth closed.

# ------------------------------------------------------------------ THE THIRD DAY
label day_three
stage yard_dusk col odren
say narrator: The third day is the most ordinary day of your life. It rains for an hour and stops. The hens complain. Odren is cheerful, which should have frightened you more than anything else in the nineteen years.
say odren: Come out to the yard. I have something for you. I should have given it to you at fourteen, and I was afraid you'd cut yourself.
say narrator: It is a long bundle wrapped in oilcloth, tied with a farrier's knot. He does not give it to you. He sets it across your hands as if you were a small altar.
say odren: It is yours. It has always been yours. It was never mine to keep, only to hold until you could.
say narrator: The oilcloth falls away. The blade is long and plain, with a grey sheen like the inside of a shell. When your fingers close on the grip it is warm. It is warm the way a hand is warm.
set weapon 3
say col: It's ... humming.
say odren: It does that. Do not draw it in the Hundred. Do not tell Alys I gave it to you; she will cry, and then she will tell me what I did wrong, and she will be right.
say odren: Come. A little practice. I will not hurt you. I will be very disappointing, which is worse.
stage fen col odren

label spar
fight odren_spar win=spar_win lose=spar_lose
label spar_win
set spar_won 1
stage yard_dusk col odren
add odren_bond 1
say odren: Better than I did at your age. Better than I did last Tuesday.
say narrator: He leans on the pole and breathes like a bellows with a split in it. You have never seen him lose to anything before, and you cannot tell whether he has lost.
goto spar_after
label spar_lose
heal
stage yard_dusk col odren
say odren: Again. Weight on the back foot. The blade is not a stick, child; it is a sentence. Say it all the way to the end.
goto spar_after_retry
label spar_after_retry
stage fen col odren
goto spar
label spar_after
say odren: Tonight I will cook. You may sit there and look unsuspicious.
say narrator: The supper is good. It is better than good, and he must have been saving the onions since spring.

ask "Odren watches you eat as if the watching were a kind of meal."
  option "Tell him he's the only family you have" -> last_supper_family
  option "Say you know there's something he couldn't say" -> last_supper_know
  option "Say nothing; eat the onions" -> last_supper_silent
end
label last_supper_family
add odren_bond 2
say col: You know you're all I've got.
say odren: I know it. I've known it every day of the nineteen years. Thank you for saying it aloud. It is a hard thing to say. I have not managed it once.
goto last_supper_end
label last_supper_know
add odren_bond 2
set told_odren_know 1
say col: Whatever it was last night. The thing you couldn't say. I know there was one. It's all right.
say odren: It is not all right. But I thank you for wanting it to be.
goto last_supper_end
label last_supper_silent
say narrator: You eat the onions. He watches. Neither of you says a thing, and it is the loudest meal you have ever eaten.
goto last_supper_end
label last_supper_end
say odren: Whatever you hear tonight, you are to stay in the loft. Promise me.
ask "He has not asked you for a promise since you were nine."
  option "Promise" -> promise_yes
  option "Say you can't promise that" -> promise_no
end
label promise_yes
set door_choice 1
say col: I promise.
say odren: Good. You will not keep it. But I thank you for the promise, regardless.
goto night_three
label promise_no
set door_choice 2
say col: I can't promise that. Not unless you tell me why.
say odren: No. I thought you wouldn't. That is a thing I did right.
goto night_three

# ------------------------------------------------------------------ THIRD NIGHT
label night_three
stage dark
say narrator: You do not sleep. At some hour past the middle of the night the hens begin to complain, then stop, all at once, as hens do not.
say narrator: The back door opens. It is not a creak. Someone has oiled it. You know who, and you know when, and you lie in the dark with all of it.
stage yard_night col odren
say narrator: Through the loft's small round window you see the yard in blue light. The mare is saddled and tied at the back gate. The gate is open. The path behind it is white in the moon.
say narrator: At the front of the house, nine figures stand in the lane in a line. Eight are masked. One is not, and holds a lantern, and has a paper in her other hand.
if door_choice >= 2 goto night_three_down
say narrator: You promised. You stay where you are, for exactly as long as it takes you to hear what happens next.
goto night_three_down

label night_three_down
stage yard_night col dorcas
say narrator: You come down anyway. A gloved hand takes your collar at the foot of the stair and does not let go, though you have not yet decided to struggle.
say reckoner: Quiet, now. Quiet. Nobody will hurt you.
say dorcas: Mr Wace.
say narrator: Odren is standing in the middle of the yard in his good coat. It is the one you have seen him wear to funerals.
say odren: Pyle. I thought it would be the Bursar's boy. I'm glad it's someone who reads what she's carrying.
say dorcas: Reckoner Dorcas Pyle, of the Order's Quarter Office. I have a paper with your name on it, and I'm sorry for the hour.
say odren: Nine letters in nineteen years. All posted at Shepsey. All read. All filed.
say dorcas: That was tolerated. Filed. A tenth is something else. A man does not buy a quire and ask the price of a courier for no reason, and a man does not keep a stove burning in a warm week for no reason either. A Bursar has judged that you mean to tell.
say odren: I meant to. I did not. I could not. The oath held, God help me.
say dorcas: Intent is the whole of the Order's jurisdiction, Mr Wace. I am sorry.
say odren: You see the mare. You see the gate.
say dorcas: I see the mare. I see the gate. I am bound to say I counted on neither.
say odren: You may count on neither. If I ride, you will have to find the child to ask where I went. If I walk to the front, you will not.
say narrator: He says it as if it were arithmetic. In a way it is.
say col: Odren, ride. Go. Odren--
say odren: Be quiet, child. Be quiet and be warm. I will be done in a moment.
say narrator: He turns his back on the open gate and walks to the front of the yard with his hands held out in front of him, wrists together, like a man waiting to be tied.
say dorcas: Your hands, Mr Wace. There will be no need.
say narrator: She cannot meet his eye. Her mouth is a line. Behind her, one of the masked men moves, not fast, with the unhurried competence of a man who does this every quarter.
say narrator: It takes less time than it takes to say. There is no sound but the hens.
say narrator: The hand at your collar lets go. You do not remember crossing the yard.
say col: Odren. Odren, look at me.
say narrator: He is on his side in the dirt with his good coat under him. His eyes are open and are looking at something a long way off. When they find you they are very clear.
say odren: Find the three relics. The Dole. The Tally. The Pin that waits at Shutwell.
say odren: Reforge the seal.
say narrator: He says it with the care of a man reading a line he has rehearsed for years. His eyes are saying something else. You will spend a long time trying to read it.
say narrator: Then he is not looking at anything.
say dorcas: Child.
say col: Don't call me that.
say dorcas: The Order does not hold children to the sins of their guardians. You were never on my paper. You will be sent for on Quarter Day. Until then, mind the hearth, and do not do anything clever.
say narrator: She folds the paper. She puts it away. She walks out of the gate that was never his way out, and eight masked people go with her.
say narrator: For a long time nobody is in the yard but you, the hens, and the man who raised you.

# ------------------------------------------------------------------ MORNING
label morning
stage yard_day col
say narrator: Gib comes at first light with a spade and a face the colour of tallow. He does not ask what happened. The whole village heard the hens.
say gib: Where, then?
ask "Where does he lie?"
  option "Under the pear tree he planted" -> bury_pear
  option "By the well, where he sat in the evenings" -> bury_well
end
label bury_pear
set buried_him 1
say narrator: You dig under the pear tree. It has never ripened a pear in nineteen years. Odren said it was spite. You say nothing about the tree. Gib says nothing about the tree. It is, between you, a kind of vow.
goto burial_done
label bury_well
set buried_him 2
say narrator: You dig by the well, where he sat on the coping with a bowl in his lap and watched the light change. The ground is soft and wet and gives easily, as if it had been expecting him.
goto burial_done
label burial_done
say gib: He was a hard old stick. I'd have liked him better if he'd ever said a word to me that wasn't about a horse.
say col: He said things.
say gib: Did he?
say col: Not in words.
say narrator: Gib puts the spade down and puts an arm round your shoulders, which is the only thing a person can do at such a time, and he is not good at it, and it is the best thing anyone has done for you.
stage kitchen col
say narrator: Inside, the kitchen is cold. The stove has gone out. It is the first time in your life you have seen it dark.
say narrator: You rake the ash to light it, because the house must be warm, and your hand closes on a scrap at the back that the fire did not take: a curl of paper the size of a palm, brown at the edges.
say narrator: It is in his small square hand. The first half of every line is gone.
card
...ever let them tell you it is a seal.
It was never a seal. Ask who is paid, and in what coin.
You are not on the Roll. I made sure of that. It is the only kindness
I was ever able to do you, and it was the cruellest, because
end
ask "The paper is warm from the ash. Is it a thing to keep?"
  option "Keep it" -> keep_fragment
  option "Put it back in the fire" -> burn_fragment
end
label keep_fragment
set kept_the_fragment 1
say narrator: You fold it twice and put it inside your shirt, over the place where the breath catches.
goto coat_choice
label burn_fragment
set kept_the_fragment 2
say narrator: You put it back. It takes at once, as if it had been waiting. You will not be able to tell anyone what it said, and you will not be able to stop remembering.
goto coat_choice
label coat_choice
ask "His old oilskin coat hangs on the peg, heavy with the last rain."
  option "Take the coat" -> take_coat
  option "Leave it where he hung it" -> leave_coat
end
label take_coat
set took_the_coat 1
set coat 2
say narrator: It is too long in the sleeve and smells of onions and tar and pipe-smoke. You turn the cuffs back twice. Something stiff is sewn into the lining under the left arm. You do not look. Not yet.
goto prologue_end
label leave_coat
say narrator: You leave it where he hung it. The peg looks smaller without a coat on it, and so do you.
goto prologue_end

label prologue_end
stage lane col
say narrator: You stand in the lane with the Talon on your back and the loaf in your hands, and the three words on your tongue like a coin you cannot spend: the Dole, the Tally, the Pin.
say narrator: Eleven days. Quarter Day. A paper with someone else's name on it, and a life that was never quite yours.
say narrator: There is a harvest festival in Nether Shilling tomorrow. Alys will want you there. Gib will want to talk. Pickett has not yet been found in the beans.
card
END OF THE PROLOGUE
ACT ONE: THE HUNDRED OF PANNAGE
is not written yet.
Thank you for playing the first part.
end
label the_end
card
THE STORY SO FAR IS ENDED.
To read it again, wipe the save from the title screen.
end
ending the_end
