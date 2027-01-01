class TextEn /*implements mt.Protect*/ {//}

	  /////////////////
	 /// INTERFACE ///
	////////////////

	public static var FUEL_TITLE = "EMPTY TANK!!";
	public static var FUEL_TEXT = "<p><b>You are out of hydrogen capsules!</b></p><p>The ESCorp will give you three new liquid hydrogen capsules <font color='#00FF00'>for free</font> at midnight (server time, GMT+1).</p><p>However, you could continue playing now thanks to the interstellar bank.</p>";
	public static var FUEL_BANK = "INTERSTELLAR BANK";

	public static var PAUSE_TEXT = [ "SELECT A CAPSULE OR PRESS \"P\" TO RESUME THE GAME","PRESS \"P\" TO RESUME THE GAME"];

	public static var WARNING_ZONE = "POINTER OUT OF GAME ZONE!";
	public static var START_CLIC_GREEN = "CLICK THE GREEN ZONE TO START";

	public static var WARNING_FAR = "That position cannot be reached in a single journey!\nMove square by square to reach that position.";

	public static var WARNING_CARDS = "Be careful! You are about to leave the authorized zone.\nYour standard ball is not powerful enough for that area.\n You must obtain the accreditations:";
	public static var ERROR_CRC = "Data reception error. This error can happen if two simultaneous sessions are open in different tabs or browsers.";

	public static var WARNING_CNX = "Server connection lost!\nGame status has not been saved.";

	public static var CONNECTION_SERVER = "CONNECTING TO SERVER...";

	public static var PREF_FLAGS = ["KEYBOARD CONTROL","VISIBLE MOVEMENTS","ZONE WARNING","SUPER CONTRAST BALL"];
	public static var PREF_TITLE = "PREFERENCES";
	public static var PREF_MOUSE = "MOUSE SENSITIVITY";
	public static var PREF_QUALITY = "GRAPHICS QUALITY";

	public static var CAPS_NAME = ["VOID","ICE","FIRE","LIGHTNING"];

	  ////////////
	 /// GAME ///
	////////////

	public static var ITEM_NAMES =		[
		"First Level",
		"Alpha Accreditation",
		"Beta Accreditation",
		"Ceta Accreditation",
		"Drilling Ball",
		"Distress Call",
		"Douglas",
		"Central debris",
		"Sharp debris",
		"Odd debris",
		"Smoking debris",
		"Strange debris",
		"Small debris",
		"Harmless debris",
		"Envelope extension",
		"Strange symbols",
		"Salmeen",
		"---",
		"Missile",

		"Merchants' Map",
		"Blue Missile",
		"Black Missile",
		"Lycans Stone",
		"Spignysos Stone",
		"Red Star",
		"Orange Star",
		"Yellow Star",
		"Green Star",
		"Turquoise Star",
		"Blue Star",
		"Purple Star",
		"Mining Editor",
		"Medallion - round part",
		"Medallion - crescent part",
		"Medallion - hollow part",
		"Zonkerian Medallion",
		"OX-Soldat ball",
		"OX-Delta ball",
		"Asphalt ball",
		"Red Missile",
		"Ambro-X",
		"Radar ok",
		"Generator",

		"Antimatter nuclei",
		"Antimatter nuclei",
		"Antimatter nuclei",
		"Antimatter nuclei",

		"Escape charge sheet",
		"Atmospheric Shield",
		"External armor",
		"Hydraulic Stabilisator",
		"Engine wreck",
		"Surface Reactor",
		"Space suit",
		"Salmeen's cousin",
		"FURI Badge",
		"Karbonis-Belt Pass",

		"Envelope extension 2",
		"Pink Crystal A",
		"Pink Crystal B",
		"Pink Crystal C",
		"Pink Crystal D",
		"Pink Crystal E",
		"Parchment A",
		"Parchment B",
		"Parchment C",
		"Parchment D",
		"Parchment E",
		"Parchment F",
		"Parchment G",
		"Parchment H",
		"Syntrogenic Acc.",
		"Envelope extension 3",
		"Saumir's duplicator",
		"Dr Sactus's Retrofusor",

		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",
		"Karbonite tablet",

		"Karbonite Engineer",
		"Fora 7R-Z Mine",

		"PID map element 1",
		"PID map element 2",
		"PID map element 3",
		"PID map element 4",
		"PID map element 5",
		"PID map element 6",
		"PID map element 7",
		"PID map element 8",
		"PID map element 9",
		"PID map element 10",
		"PID map element 11",
		"PID map element 12",
		"PID map element 13",
		"PID map element 14",
		"PID map element 15",
		"PID map element 16",
		"PID map element 17",
		"PID map element 18",
		"PID map element 19",
		"PID map element 20",
		"PID map element 21",
		"PID map element 22",
		"PID map element 23",
		"PID map element 24",
		"PID map element 25",
		"PID map element 26",
		"PID map element 27",
		"PID map element 28",
		"PID map element 29",
		"PID map element 30",
		"PID map element 31",
		"PID map element 32",
		"PID map element 33",
		"PID map element 34",
		"PID map element 35",
		"PID map element 36",
		"PID map element 37",
		"PID map element 38",
		"PID map element 39",
		"PID map element 40",
		"PID map element 41",
		"PID map element 42",

		"Earthling passport",
		"Difficult mode",
	];

	public static var SHOP_ITEM_NAMES = [
		"Engine v1",
		"Engine v2",
		"Engine v3",
		"Engine v4",
		"Engine v5",
		"Engine v6",
		"Missiles map",
		"Sunglasses",
		"Extra Missile no1",
		"Extra Missile no2",
		"Extra Missile no3",
		"Ice Capsule",
		"Fire Capsule",
		"Blackhole Capsule",
		"Solid Hydrogen Capsule",
		"Side reactors",
		"Liquid cooler",
		"Ammo reload",
		"Safety Envelope",
		"Supporting drone",
		"Drone > Perforation Tools",
		"Drone > Reactor Support",
		"Drone > Converter",
		"Drone > Collector",
		"Emergency Radar",
		"Lightning Capsule",
		"Perpetual synthesis motor",
		"KI-WI Antenna",

		"Landing Pod",
		"Standard Pod extension",
		"Special Pod extension",
		"Ultimate Pod extension",
		"Surface engine turbo",
		"Surface engine turbo-X2",
		"Surface engine turbo-X3",

		"Extra mine no1",
		"Extra mine no2",
		"Extra mine no3",
	];

	public static var OPTION_NAMES = [
		"ATTRACTION",
		"BOOST",
		"CONTROL",
		"DIMINUTION",
		"EXTENSION",
		"FLAME",
		"GLACIAL",
		"HALO",
		"INDIGESTION",
		"JAVELIN",
		"KAMIKAZE",
		"LASER",
		"MULTIBALL",
		"NEW BALL",
		"OPENING",
		"PROVISION",
		"QUASAR",
		"REGENERATION",
		"SAFETY",
		"TRANSFORMATION",
		"ULTRAVIOLET",
		"VOLT",
		"WHISKY",
		"XANAX",
		"YOYO",
		"ZEAL",
		"MISSILE",
	];

	  //////////////
	 /// ENDING ///
	//////////////

	public static var OUTRO_0 = "After a few months of travelling through the universe, you are back on Earth.\n\nYour return has pushed the media to force the ESCorp to fulfill its promess towards you.\n\nYou are now free to live as you wish...\n\n\n\n What are you going to do?";

	public static var OUTRO_1 = "After a few months of travelling through the universe, you are back on Earth.\n\nYour revelations about the ESCorp's way of doing things have provoked a scandal throughout the media.\n\nYou are now free to live as you wish...\n\n\n\n What are you going to do?";

	public static var OUTRO_2 = [
		[ 	"Have a peaceful life",
			"The ESCorp will take back your envelope and all your upgrades.\nYour current progression will be lost.",
			"This option allows you to unlock AlphaBounce's <font color='#ff0000'>difficult mode</font>."
		],
		[ 	"Go back in outer space",
			"You will be immediately transferred to your envelope's origin point with all your current upgrades.",
			"Your radar and engine strength will be permanently upgraded by one unit."
		],
	];

	  //////////////
	 /// EDITOR ///
	//////////////

	public static var EDITOR_CLIC_SUPPR = "click + suppr; delete brick.";

	public static var EDITOR_BUTS = [
		"BACK",
		"CLEAR BRICKS",
		"SAVE",
		"MODERATION",
		"RESET LEVEL",
		"ACCEPT",
		"DENY ALL"
	];

	  ////////////////
	 /// TRAVELER ///
	////////////////

	public static var TRAVELER_NAMES = [ "Walter", "Ben", "Jokarix", "Goshmael", "Mirmonide", "Korkan", "Gifu","Birman","Falgus","Moktin","Bifouak","Lacune","Gibarde","Blafaro","Kimper","Sochmo","Nicolu","Mangerin","Difidus","Stridan","Glochar","Mikou","Kilian","Daston","Possei","Spido","Corneli","Brifuk","Colcanis","Frederak","Coustini","Darnold","Fruncky","Jimic","Sachude","Bramhan","Nucrcela"];

	public static var TRAVELER_JOBS = [
		"plumber",
		"IT technician",
		"megacrobat",
		"serial killer",
		"::user:: from ::stuff0::",
		"::user:: d'::stuff1::",
		"ESCorp's secret agent",
		"::singer::'s fan",

	];

	public static var TRAVELER_USER = [	"seller",
		"swallower",
		"tester",
		"thrower",
		"taster",
		"hunter",
	];

	public static var TRAVELER_STUFF_0 = [
		"whipped cream",
		"sentiments",
		"yogurt",
		"boarox",
		"hydrogen capsule",
		"conglomerates",
		"gems",
		"energetic plasma",
		"electric cables",
		"liquid shoes",
		"meat cream",
		"envelope wrecks",
		"kebab",
		"flashlight",
		"SNES cartridge",
		"sushi",
		"croissants",
	];

	public static var TRAVELER_STUFF_1 = [
		"lobsters",
		"ladders",
		"asparagus",
		"giant extra-terrestrial spiders",
		"giant screen",
		"experimental envelopes",
		"collectible envelopes",
		"used ears",
		"oranges",
		"collectible images",
	];

	public static var TRAVELER_MISS = [
		"self-confidence",
		"coins",
		"brain cells",
		"time for leisure",
		"girlfriends",
		"way to put throw myself forward",
		"people I know",
	];


	public static var TRAVELER_SINGER = [
		"Mike Youpala",
		"Brant Burko",
		"Luke Mirno",
		"Costelox",
		"Kirt Siffer",
		"Jess Mystic",
	];

	public static var TRAVELER_INTRO = [
		"Hello human prisoner,\n",
		"Hello,\n",
		"Hello stranger,\n",
		"Welcome stranger,\n",
		"I have been waiting for your visit for so long...\n",
		"Finally, a visitor!\n",
		"Grumph!\n",
		"Hola! Is someone there?\n",
		"Who's there?\n",
		"Hello!\n",
	];

	public static var TRAVELER_WHO = [
		"My name's ::name::, I am ::profession:: on this planet.",
		"My name's ::name::, we can be friends if you want.",
		"I'm a humble ::profession::.",
		"They call me ::name:: the ::profession::.",
		"My name's ::name::, do you want to be my friend?",
		"My name's ::name::, I don't have a lot of ::miss:: since I am ::profession::.",
		"Who are you? I am ::name:: the ::profession::.",
	];

	public static var TRAVELER_LEAVE = [
		"I've been wanting to leave ::start:: for years now...",
		"I don't like ::start:: as much as I used to,",
		"::start::, it's really a bad place to live in,",
		"There is nothing interesting to do on ::start::,",
		"Do you think you could live on ::start::? Because personally I'm done here...",
		"There aren't many people around here... If this goes on I'll lose my job."
	];


	public static var TRAVELER_DEST = [
		"I know it from deep inside, a better life awaits me on ::end::.",
		"Maybe I could start everything over on ::end::.",
		"I've always dreamt of going to ::end::",
		"My dream is to go on ::end::",
	];

	public static var TRAVELER_DEST_COORD = [
		"I need to find my keychain... I've lost it while travelling around ::pos::.",
		"My project is to build a new space colony on ::pos::.",
		"I'd like to open a new space shop on ::pos::.",
		"If you could bring me to ::pos::, I could find my uncle there, he owns a satellite-burger around.",
		"I've heard of a great astro-night-club on ::pos::.",
		"Boxes of ::stuff0:: have been abandoned at ::pos::, I'd like to get there as fast as possible!",
		"I know from a certain source that ::singer:: will give a surprise show on ::pos:: this week.",
	];

	public static var TRAVELER_ASK_0 = [
		"Can you bring me there?",
		"Will you help me travel all the way there?",
		"May I travel with you until we get there?",
		"May I go with you?",
	];

	public static var TRAVELER_ASK_1 = [
		"I will have to use one of your envelopes to travel with you.",
		"I need one of your emergency envelopes to follow you, I'm too big to fit in with you.",
	];

	public static var TRAVELER_REWARD_MIN_0 = [
		"If you take me I can give you ::rmin:: minerals.",
		"I can pay the fare ::rmin:: minerals.",
	];

	public static var TRAVELER_REWARD_MIN_1 = [
		"That's all my savings!",
		"I have nothing else.",
		"You don't have to take everything...",
		"I hope it's enough.",
	];

	public static var TRAVELER_REWARD_KEUD = [
		"",
		"I don't have money to pay the fare, but I'm sure you'll do it heartfully...",
	];

	public static var TRAVELER_REWARD_CAPS = [
		"I also have some extra minerals to help you along: ::rcap:: minerals!",
		"For the trip I also have ::rcap:: extra minerals, that should help us travel a bit.",
	];

	public static var TRAVELER_NO_SLOT = "\nBut you can't do anything for me...\nThanks for visiting anyway. It feels good to speak to someone.";

	public static var TRAVELER_LEAVE_PLANET = [
		[	// 0 - MOLTEAR
			"Space molecules make our lives impossible... Yesterday they walled my living room.",
			"Molecules are multiplying very quickly around here, I think it's time to leave.",
			"It's so annoying! The molecules destroyed my ::stuff0:: again this morning. I have no reason to stay here.",
		],
		[	// 1 - SOUPALINE
			"Soupaline's marine air never did any good to me, and I also think the salt started to erode my brain.",

		],
		[	// 2 - LYCANS
			"::start:: is really too unstable for me, yesterday the ::stuff0:: delivery boy was sent on orbit after a surface explosion!",
			"Do you think you could live on ::start::? There's 20 explosions each night here!",
			"I've lost 13 Shmolgs since the beginning of the year... All this because of ::start::'s sulfur explosions.",
		],
		[""],	// 3 - SAMOSA
		[	// 4 - TIBOON
			"Sand, sand, sand... There's nothing else here...",
			"I've explored all of ::start::'s dunes, I think it's time for me to move on to something else.",
		],
		[	// 5 - BALIXT
			"Balixteans are oppressing and vindicative, the situation here is horrible!",
			"Yesterday Franxis was directly hit by one of their nasty reducines, and I haven't found him back!",
			"Balixt's new governor makes life conditions inacceptable to strangers.",
		],
		[""],	// 6 - KARBONIS
		[	// 7 - SPIGNYSOS
			"::start::, it's kind of dead during winter, if you know what I mean...",
			"Have you seen this ugly weather? No way I'm staying on ::start:: any longer!",
			"Last night the temperature fell down to -50Â°C, I've lost a toe...",
			"My ::stuff0:: froze last night!",
		],
		[	// 8 - POFIAK
			"::start:: is way too humid for me, I think I'll end up sick if I stay here.",
			"The psionic insects' ongoing attacks persuaded me to leave ::start::.",

		],
		[""],	// 9 - SENEGARDE
		[	// 10 - DOURIV
			"There are way too many miners coming here, soon ::start:: will be covered in autonomous mining complexes!",

		],
		[""],	// 11 - GRIMORN
		[	// 12 - DTRITUS
			"The planet's olfactive quality is degrading, which removes eating kids as one of my pleasures...",
		],
		[ 	// 13 - ASTEROBELT
			"The life of a hermit lost on an asteroid is getting boring.",
		],
		[	// 14 - NALIKORS
			"Every day, there are more ESCorp RAIDs, I think my life is in danger here.",
			"I came here to join the F.U.R.I. but Kefrid's megalomaniac attitude makes me hesitate...",
		],
		[	// 15 - HOLOVAN
			"I started my transcendental meditation internship with the Kemilians over 37 years ago.",
			"Since I finished my studies, nothing holds me back on Holovan.",
		],
		[	// 16 - Khorlan
			"I want to travel through the universe, just like Salmeen!",
			"Orbital-nut falls have completely destroyed my village, only my house still stands up! I don't want to stay here!",
		],
		[	// 17 - CILORILE
			"Because of the guardian conglomerates, we have to stay put every day between 9:00 and 9:20 in the morning and between 6:30 and 6:50 in the evening. This isn't living, I want to leave Cilorile!"
		],
		[""],	// 18 - TARCITURNE
		[""],	// 19 - CHAGARINA
	];

	public static var TRAVELER_DEST_PLANET = [
		[	// 0 - MOLTEAR
			"Space molecules look very interesting, I think I'll be able to study them once I get there."
		],
		[	// 1 - SOUPALINE
			"Having ocean in sight leaves me dreaming..."
		],
		[	// 2 - LYCANS
			"Open spaces... There's nothing better!"
		],
		[""],	// 3 - SAMOSA
		[	// 4 - TIBOON
			"It will be more quiet here than on that tiny planet."
		],
		[	// 5 - BALIXT
			"Balixteans need workforce to build their empire. Surely they'll need some ::profession:: there.",
			"The reducine installations need a lot of workforce. Surely I'll find a job there."
		],
		[""],	// 6 - KARBONIS
		[	// 7 - SPIGNYSOS
			"We're suffocating here, I need some fresh air.",
			"They say the surface is so bright that you can barely open your eyes!"
		],
		[	// 8 - POFIAK
			"I need a little vegetation."

		],
		[""],	// 9 - SENEGARDE
		[	// 10 - DOURIV
			"They say that over there, all you have to do is bend over to pick up crystals! Doesn't that excite you?",
			"I could easily be rich over there, it seems like the surface is covered in crystals!"
		],
		[""],	// 11 - GRIMORN
		[	// 12 - DTRITUS
			"I heard you could start a career just by scaring children over there!"
		],
		[ 	// 13 - ASTEROBELT
			""
		],
		[	// 14 - NALIKORS
			"Joining F.U.R.I. members for adventure, that's quite an experience!"
		],
		[	// 15 - HOLOVAN
			"My dream is to find and live with the Kemilians."
		],
		[	// 16 - KHORLAN
			"I need a little vegetation."
		],
		[	// 17 - CILORILE
			"Marine air: it's good for what I have!"
		],
		[""],	// 18 - TARCITURNE
		[""],	// 19 - CHAGARINA
	];


	  //////////////////
	 /// ITEM GIVER ///
	//////////////////

	public static var ITEM_GIVER_SALMEEN_COUSIN = "Hello Salmeen!\nIt's been a while since we last saw each other! Do you need something? I see you've brought a friend, I'll see if I can find what you're looking for.\n*Gregune opens a big chest at the back of the room*\nHere, its a Suptirnean suit, which means there is an extra pair of sleeves in the back that won't be very useful to you, but it should be functional. It is equipped with a jetpack which will allow you to move around easier. Good luck to both of you and see you soon!";

	public static var ITEM_GIVER_BADGE_FURI = "Welcome companion!\nThe RCEH needs all available souls to fight human expansion. We have no discriminatory policies and your human origins are not an obstacle to you joining our cause. You can now participate in prisoner rescue and ESCorp equipment sabotage operations in this system.\nThank you for your help!";

	public static var ITEM_GIVER_SAUMIR = "Noyaguld stranger! I am Saumir.\nThe Kemilians are happy to welcome you among them. Our people came to Holovan thousands of years ago, we do not wish to participate in your ethnic tatelbs. Young civilizations like yours have to progress step by step up the ladder of history to understand the great Koshmerate's goal.\nMay Kluc be with you stranger, take this ball duplicator, it will be of great help.";

	public static var ITEM_GIVER_SACTUS = "Hello prisoner.\nI am doctor Sactus, but you can call me Doc. This is my laboratory, where I build everything using Grimorn's metallic resources. The Retrofusor is here, you can have it. When you use it, be sure not to click using your middle finger, or else you will end up teleported to the center of Zambreze's supernova, which is very likely to have a bad influence on your molecular structure.\nI hope you've paid attention to my instructions! See you!";
	public static var ITEM_GIVER_SAFORI_0 = "My name is Safori. I came to Nalikors after my home planet Karbonis exploded.\nI am now stuck on this planet. I'd like to work again: I'm an expert Archenior. I can rebuild any old machine if I have the blueprints and the needed material... Unfortunately, there is no project I can work on around here.\nThanks for your visit, see you soon!";

	public static var ITEM_GIVER_SAFORI_1 = "Fantastic!!! Thanks to these tablets I'll finally have some work! Let's see... hmmmm this looks interesting indeed, like an ancient guidance system. I've got all I need here to build that. Don't move!\n............\n............\n............\n............\n............\n\nThere!\nIt's for you! Using this new guidance system, your envelope's radar range has been improved.\nThanks for the tablets, I'll keep them!!!\nMay the doors of Shamu open for you, my friend!";

	public static var ITEM_GIVER_COMBINAISON = "Hello prisoner, we have prepared your suit. Please fill in the DZ-578 form and leave your prints in this paper's A, B and C areas.\n...\nThank you\n...\nHere is your suit.\nGood luck.";

	public static var ITEM_GIVER_TABLET_KARBONIS_0 = "Karbonis' memories ";
	public static var ITEM_GIVER_TABLET_KARBONIS_1 = [
		"runs in your veins",
		"is within each of us",
		"can't disappear",
		"shine in your eyes",
		"is a treasure",
		"will be saved",
		"is Zonker's most precious good",
		"is written on Shamu's heart",
		"must not fall into the wrong hands",
		"is preserved in this place",
		"is hidden in each of these asteroids",
		"journey through space and time",
	];
	public static var ITEM_GIVER_TABLET_KARBONIS_2 = "...\nTake this tablet and protect it.";
	public static var ITEM_GIVER_TABLET_KARBONIS_3 = "You are not welcome here.";

	public static var ITEM_GIVER_EMAP_0 = "Welcome human. I think this old artefact belongs to your civilization. It may have the power to guide you... You can have it for ::price:: minerals. What do you think ?";

	public static var SPY_SIGNAL_TITLE = "UNDERCOVER SIGNAL";
	public static var SPY_SIGNAL_DESC = "Give the signal now and begin your undercover mission?";
	public static var SPY_SIGNAL_CONFIRM = "SIGNAL";
	public static var SPY_SIGNAL_CANCEL = "CANCEL";

	public static var SPY_RETURN_NPC_52 = "Hello. So you're the one, huh... Let's make this quick. Just put your finger on this device so I can access your envelope through your fingerprint, no override code needed, and we'll get this data flowing straight to Durand.";
	public static var SPY_RETURN_NPC_53 = "That's one crazy story, my friend. But I trust you, and I believe you. We should talk to Kefrid Shelfis right away. Let's go together: I'll vouch for you and make sure you can stay with us.";
	public static var SPY_RETURN_NPC_54 = "The hero of the FURI! Come quick, my friend. Just plug this cable in here and we'll run a data extractor on the ESCorp network remotely. Hopefully we'll get something good!";
	public static var SPY_RETURN_NPC_55 = "Yeah, we already knew about your ties to the FURI. But officially, you hadn't done anything suspicious, so we couldn't really act. You coming clean saves us a headache. If your intel is good enough, we can clean up your record and give you a nice bonus. Does that work for you?";
	public static var SPY_RETURN_NO_ANTENNA_52 = "No KI-WI Antenna? I can't reach the network without one. Come back once your envelope is equipped.";
	public static var SPY_RETURN_NO_ANTENNA_54 = "No KI-WI Antenna? I can't reach the network without one. Come back once your envelope is equipped.";

	public static var BUTTON_PEOPLE = [
		"ACCEPT",
		"REFUSE",
		"LEAVE",
		"DENOUNCE",
	];


	  ///////////////////
	 /// FURI MEMBER ///
	///////////////////

	public static var FURI_HELLO = [
		"Hello my friend!\n",
		"Hi companion!\n",
		"Hello!\n",
		"Welcome in my home!\n",
	];

	public static var FURI_ARGUE = [
		"Do you know how many planets are occupied or mined by humans in the universe? Over 35 million. 30% of these planets are operated by the ESCorp, which is now coming over to our system.\n",
		"Since the ESCorp started to send its prisoners to our system, some planets like Tiboon or Lycans have been torn apart. Their dangerous experiments have even provoked Karbonis's explosion, a planet which was flourishing.\n",
		"Ever since their arrival, their disregard for the natural laws provoked huge disasters. Karbonis's explosion, lower birthrate for Moltear's Glurts, pollution of Soupaline's ocean, all those tragedies are an abomination.\n",
		"The ESCorp started its mining and carceral operations in this system over 30 years ago. Ever since their arrival, their disregard for the natural laws provoked huge disasters. Solar winds getting warmer, lower birthrate for Moltear's Glurts, all those tragedies are due to human expansion.\n"
	];

	public static var FURI_REWARD_MIN = "I can help you, companion! Take these ::rmin:: minerals and use them wisely.\nIt's all I have left.";
	public static var FURI_REWARD_CAPS = "I have something to help you in your quest, my friend! Take these ::rcaps:: minerals.\nThanks to you, our fight goes on!";

	public static var FURI_END_0 = "The Foundation for the Unification in a Rational way of the Infinite (F.U.R.I), ";
	public static var FURI_END_1 = [
				"suggests alternatives to allow all the universe's peoples to use space resources without damaging our universe's stellar biodiversity.",
				"acts against uncontrolled human expansion by organizing sabotage missions in order to reduce big human corporations such as the ESCorp",
			];

	public static var FURI_BETRAY = [
		"Help!",
		"You've made quite a sad choice, my friend.",
		"Why so much hatred?",
		"I suppose the ESCorp pays you well for this job...",
	];

	public static var FURI_LUCK = [
		"Good luck to you!",
		"Fulfill your destiny, human, save our universe!",
		"May the doors of Shamu open for you!",
	];

	//////////////
	/// GOSSIP ///
	//////////////

	public static var GOSSIP_CRYSTAL = "On a routine hyperspace flight, I've seen strange pink glimmers at ::coord::, it's quite unusual at that speed, there must be something interesting over there.";


	public static var GOSSIP_NOYAUX_0 = [
		"An entire iron-cricket team",
		"My uncle's space capsule",
		"A complete Balixtean fleet",
		"A squadron of 4 ESCorp prisoners' envelopes",
		"A stellar whale weighing over 650 tons",
	];

	public static var GOSSIP_NOYAUX_1 = " has mysteriously been swallowed by a dark spot in space. My town's rescue team spent over a week looking around area ::coord::, but they found nothing.";

	public static var GOSSIP_TABLET = "I survived Karbonis's explosion, but my entire family perished there. The remains of our civilization now float in space... *sob*. While exploring the asteroid belt I found a Karbonite tablet at ::coord::. I couldn't take it with me because it was way too heavy.";

	public static var GOSSIP_ASPHALT = "They say the ESCorp is working on an extremely powerful drilling ball in the Stuklie system, far to the south-east of ours.\nThey should be sending their results soon.";

	public static var GOSSIP_DEFAULT = [
		"A few space riots have been organized by the FURI. Last year, a delegation of over 350 representatives managed to get an audience with the human confederation's president on Earth.",
		"I will never see my Karbonis friends again. Leave me alone. You humans are unable to understand what really is valuable.",
		"Nebulae are so bright that they often bother some pilots' navigation. However, us pilots never move without using sunglasses.",
		"I hate compote.",
		"In the universe, there are some conglomerates that are so powerful that they can invert your senses.",
		"Last year, my vacation on Samosa was horrible, in a week we haven't seen a single sunny day!",
		"The bunny-robots never managed to enter our system. I think people should complain less about the ESCorp, since humans got here there hasn't been a single war!",
		"A bunny-robot patrol took my grandmother 28 years ago, we never saw her again... It's quite difficult to say, but I must admit that the ESCorp's presence contributed to our system's security.",
	];

	public static var GOSSIP_MISSILE_0 = "While I was wandering around area ::coord::, I saw a shredded missile wreck.\n";
	public static var GOSSIP_MISSILE_1 = [
		"Space has really become a dump.",
		"Young people really have no respect for anything...",
		"I hope the waste collectors were able to pick it up.",
		"I didn't get close by fear of an explosion.",
		"It was in a very bad shape.",
	];
	public static var WEB_TEXTS:Map<String, String> = [

	//<!-- LANGAGE -->

	 "date_fmt" => "%a, %B %d at %I:%M %p",
	 "date_short" => "%A, %B %d",
	 "locale1" => "en_US.UTF-8",
	 "locale2" => "EN",

	//<!-- GENERAL -->

	 "err_unknown_action" => "Unknown Action (::act::)",
	 "err_already_logged" => "You are already identified.",
	 "err_must_login" => "This action requires to be identified.",
	 "err_user_deleted" => "This user has been blocked by an administrator, please read the game rules.",
	 "err_not_enough_mineral" => "You don't have enough minerals!",
	 "mineral_tooltip" => "<strong>Minerals</strong> collected<em>Spend them at the merchants</em>",
	 "page_title" => "AlphaBounce - HTML5 - The web game: infinite space and maybe more!",
	 "menu_missions" => "Missions",
	 "menu_my_page" => "My page",
	 "menu_ranking" => "Ranking",
	 "btn_history" => "History",
	 "btn_current_missions" => "Current missions",
	 "popup_validate" => "OK",
	 "help_use_option" => "Use an option in game",
	 "help_missile" => "Missile",
	 "help_pause" => "Pause<em>(+ Options)</em>",
	 "help_link" => "Help",
	 "footer_player_id" => "Logged in player ID:",
	 "footer_player_nick" => "Nickname:",
	 "logout" => "Log out",
	 "ranking_loading" => "Loading ranking...",
	 "ranking_error" => "Error while loading the ranking",
	 "ranking_title" => "Miners ranking",
	 "ranking_update" => "Updated every 3 minutes",
	 "user_position" => "Position:",
	 "user_exploration" => "Exploration:",
	 "rank_tooltip_escorp" => "<strong>Mission ESCorp</strong> ::count::<em>This ESCorp rank is determined by the number of zone cleanup missions completed</em>",
	 "rank_tooltip_furi" => "<strong>Mission FURI</strong> ::count::<em>This FURI rank is determined by the number of prisoners freed</em>",
	 "rank_tooltip_fugitive" => "<strong>Fugitive</strong><em>You left ESCorp territory without authorization</em>",
	 "fuel_tooltip" => "2403 <strong>hydrogen</strong> capsules (games)<em><img src='/img/icons/small_fuel_free.gif' alt=''/>x3 (daily) <img src='/img/icons/small_fuel.gif' alt=''/>x2400 (permanent)</em>",

	//<!-- USER/ACCOUNT -->

	 "account_reseted" => "You account has been reset.",
	 "email_changed" => "Your email has been updated.",
	 "password_changed" => "Your password has been updated.",
	 "err_user_not_found" => "This user was not found.",
	 "err_cant_send_email" => "This user did not specify any email adress or deactivated the password reminder option.",
	 "password_sent" => "Your password has been sent to the following email address: ::email::.",
	 "err_pass_sent_today" => "This account's password has already been sent today. If you did not receive it, please wait and check you mail box (maybe in the spam box?).",

	//<!-- FORUM -->

	 "marked_as_readed" => "All forum threads were marked as read.",
	 "err_forum_title_empty" => "The title can't be empty.",
	 "err_content_too_short" => "Your message is too short.",
	 "err_thread_locked" => "This thread is closed.",
	 "forum_move_confirm" => "The thread has been moved.",
	 "err_forum_ban" => "A moderator or administrator banned you from the forum, please read the game rules concerning rules to follow on the forum.",
	 "threadBookmarked" => "Thread added to your forum bookmarks.",
	 "threadUnbookmarked" => "Thread removed from your forum bookmarks.",

	//<!-- ADMIN -->

	 "admin_cleanup_done" => "Files cleaned up.",

	 "mission_name_999" => "Bad luck",
	 "mission_end_999" => "Today is not your lucky day... the ESCorp offers you an extra hydrogen capsule to overcome the curse.",

	 "mission_name_1000" => "Zone cleanup",
	 "mission_desc_1000" => "Prisoner, the ESCorp will reward you with <em>::reward:: Minerals</em> if you clean up the zones between <em>[::xmin::][::ymin::]</em> and <em>[::xmax::][::ymax::]</em>",
	 "mission_end_1000" => "
	Thank you prisoner, the zone has been cleaned up and the ESCorp has sent <em>::reward:: Minerals</em> to your envelope.
	",

	 "mission_name_1001" => "Free a prisoner",
	 "mission_desc_1001" => "The FURI will give you <em>::reward:: Minerals</em> if you free the prisoner at <em>[::xmin::][::ymin::]</em>.",
	 "mission_end_1001" => "Congratulations, the prisoner chose to join our organisation, <em>::reward:: Minerals</em> were sent to your envelope.",

	 "mission_name_1002" => "Passenger transportation",
	 "mission_desc_1002" => "
		<p>Bring <strong>::tname::</strong> to <em>[::x::][::y::]</em>.</p>
		<p>Payment for this transportation has already been made. An emergency envelope will be used by <strong>::tname::</strong> during his entire journey.</p>
	",
	 "mission_end_1002" => "::tname:: finally reached his destination! He thanks you warmly and leaves your emergency envelope.",

	//<!-- MISSIONS -->

	 "mission_name_0" => "ESCorp entry test ",
	 "mission_desc_0" => "
		<p>Hello, prisoner ::name::,</p>
		<p>Welcome to the ESCorp, the leader corporation in terms of <strong>prison mining extraction</strong>. We have just transferred your envelope into a non-exploited spatial zone. Your arrival <em>position</em> will be shown as <em>[0][0]</em>.</p>
		<p>Remember that you will have to entirely clear this area in order to receive further instructions. We have also transferred <strong>three emergency envelopes</strong>, to help you train. Good luck, prisoner. Keep some hope and maybe one day you will be back amongst your kindred.</p>
	",
	 "mission_end_0" => "
		Well done, you seem to have perfectly mastered the envelope. <strong>You may now travel through the universe</strong>.
	",

	 "mission_name_1" => "Drilling license",
	 "mission_desc_1" => "
		<p>In order to obtain your mining license and win your first drilling ball, you will have to collect all <strong>3 license levels</strong> located around your position.</p>
		<p>Be sure <strong>not to leave the mission zone</strong>, the presence of ferrous conglomerates will prevent any attempt of escaping.</p>
	",
	 "mission_end_1" => "
	Well done, you now possess a classic RCD-20 drilling ball. From now on, ferrous conglomerates can be destroyed.
	",

	 "mission_name_2" => "A new colony",
	 "mission_desc_2" => "
		<p>According to our scientists an inhabitable planet is located not far from your actual position. They call it '<em>Soupaline</em>'.</p>
		<p><strong>Visit all territories on this planet</strong> to create a new colony on Soupaline.
		Because the atmosphere is highly saturated with nitrogen, <strong>purple conglomerates</strong> appear. They can re-synthesize a few seconds after being drilled.</p>
	",

	 "mission_end_2" => "
		<p>Well done, Soupaline is now under our control. We have transferred 440 Minerals to your account.</p>
		<p>Don't hesitate to discover other planets, ESCorp will be grateful if you provide some useful information about planets from this system...</p>
	",

	 "mission_name_3" => "Distress call",
	 "mission_desc_3" => "The envelope has detected a <strong>distress call coming from area <em>[4][-4]</em></strong>. It seems the signal has been sent from a standard prison envelope.",
	 "mission_end_3" => "
		<p>Thank you my friend, I owe you one. My name is <strong>Douglas</strong>. It's been nearly a century since I've been transferred by ESCorp to a planet named <strong>Samosa</strong>, located a few eons from here.</p>
		<p>I am now too old to have any hope of finding my way to Earth, let me follow you, I have <strong>100 Minerals</strong>, you can have them.</p>
	",

	 "mission_name_4" => "Red Lycans",
	 "mission_desc_4" => "
		<p>We have detected an explosion in <em>Lycans</em>' atmosphere. It looks like a non-human ship has recently crashed on the planet's surface. ESCorp's laboratories are very interested in retrieving the debris of the vessel.</p>
		<p>Luckily, you are very close to <em>Lycans</em>. The mission is simple, but be careful because the planet has a high level of volcanic activity. Help us <strong>collect the 7 debris parts</strong> marked on your map, and we will upload a permanent extension program to your envelope.</p>
	",
	 "mission_end_4" => "
	Well done, prisoner ::name::. Thanks to your help, ESCorp laboratories will be able to find important information. <strong>The extension program</strong> has just been transferred, as promised, near your origin area <em>[-1][0]</em>.
	",

	 "mission_name_5" => "In his last breath...",
	 "mission_desc_5" => "",
	 "mission_end_5" => "
	Douglas' cardiac signals are weakening: \"I don't think I'll be able to hold on for much longer, kid. I leave you <strong>my envelope</strong>, which points to [-399][-76]. I've been traveling for so long... Thanks for your help, and thank you for having brought me some human warmth in this spatial emptiness. Everything here is too wide and cold for me. Farewell.\"
	",

	 "mission_name_6" => "Strange symbols.",
	 "mission_desc_6" => "",
	 "mission_end_6" => "Right before leaving <em>Tiboon</em>'s surface, you see rock accumulations forming strange symbols on the dunes, they appear to have been made by an intelligent life form.",

	 "mission_name_7" => "Life on Tiboon?",
	 "mission_desc_7" => "Find the author of the strange drawings located on <em>Tiboon</em>'s dunes. Maybe he could help you learn more about the zone which you are in.",
	 "mission_end_7" => "You have found a strange living being, he does not understand your language but seems to want to be part of your envelope. It is possible that you'll learn more about him on your journey...
	",

	 "mission_name_8" => "Salmeen",
	 "mission_desc_8" => "",
	 "mission_end_8" => "After several weeks, you manage to understand the language spoken by Tiboon's inhabitant. He tells you his name is Salmeen, and even if you can't understand what reason he was on Tiboon for, he seems very interested in your journey. His presence will be useful to find your way through the universe. To help you go on your trip, he offers you <strong>200 Minerals</strong>.
	",

	 "mission_name_9" => "Danger : Balixt",
	 "mission_desc_9" => "",
	 "mission_end_9" => "
	As you progress, Salmeen seems more and more nervous. He uses your holographic card to indicate a planet he considers dangerous. Its name is <em>Balixt [-9][-39]</em> and it is controlled by and extra-terrestrial race. According to Salmeen, it is a combative race, but they must have informations or stellar artifacts that could ease your progression.
	",

	 "mission_name_10" => "On the way to Balixt",
	 "mission_desc_10" => "Traces of extra-terrestrial civilization have been detected near area <em>[-9][-44]</em>. This is a priceless chance for you to know where you are in the universe, and to find your way towards the Earth.",
	 "mission_end_10" => "You are approaching Balixt. The planet's surroundings appear to be stuffed with <strong>reducines</strong>, which are small sentinels located on some conglomerates. Be careful and avoid their beams or your envelope will be reduced until the end of the mission.",

	 "mission_name_11" => "Invasion",
	 "mission_desc_11" => "
		<p>The <strong>reducines</strong> are slowing our progress in this sector. The Balixteans' open aggression leaves us no other option, we must hit them hard to subject the people of Balixt to the ESCorp.</p>
		<p>We are counting on you for this mission. If you succeed, the ESCorp will officially ask for the payment of your term. Your imprisonment will then end and you will be put on photo-transit towards the Earth.</p>
	",
	 "mission_end_11" => "
		<p>Well done. You have beaten all your enemies, the ESCorp's manager himself congratulates you for your bravery. However, even after multiple tries, our lawyers were not able to obtain the necessary authorization for your photo-transit towards the Earth.</p>
		<p>This means you still have to go through your prison term. As a compensation, we have offered you a <strong>new emergency envelope</strong> which can help you in your hardest drilling sites.</p>
	",

	 "mission_name_12" => "Abandoned missile",
	 "mission_desc_12" => "
		We have detected the remains of a missile in the <em>[-1][-2]</em> sector. If you gather it we will be able to copy its molecular structure diagram into your envelope. This could highly increase your drilling capacity. 
	",
	 "mission_end_12" => "
Well done. The missile contains enough information to be used by your envelope's synthetic engine. From now on, <em>you can send a missile by pressing the SPACE bar on your keyboard</em>. Find merchants or special conglomerates to recharge your missiles. If you collect other debris, your maximum missile number will be increased.
	",

	 "mission_name_13" => "A new generator",
	 "mission_desc_13" => "The generator delivered with your envelope only allows you to travel a single sector at a time. We know a Zonkerian merchant is currently in area <em>[-2][3]</em>. He does not speak our language, but you should still try to bargain with him, maybe you'll get a more powerful generator.",
	 "mission_end_13" => "Well done. From now on, you can go twice as far using only one hydrogen capsule. Don't hesitate to visit other merchants, their positions will now appear on your map.",

	 "mission_name_14" => "Nothing stops the AR-57",
	 "mission_desc_14" => "
	The CHMK study unit wishes to take a look at rock samples from the planets <em>Lycans[3][16]</em> and <em>Spignysos[-39][-9]</em>. Bring back a sample of each of these grounds and the ESCorp will allow you to test, as a preview, the synthesis of its <strong>explosive AR-57 missile</strong>.
	",
	 "mission_end_14" => "Well done. The data obtained from studies on the AR-57 has been transferred to your envelope and the rocks collected from Lycans and Spignysos will allow you to synthesize more destructive missiles from now on.",

	 "mission_name_15" => "The Genemill",
	 "mission_desc_15" => "
	An important generator prototype has been lost by the army over 50 years ago in area <em>[11][-1]</em>. The Genemill can provide enough energy to cover the needs of an entire planet, we would like to find it in order to study how it works.
	",
	 "mission_end_15" => "
	Well done, prisoner ::name::! We have just received the Genemill. A broad study will surely help us imagine future equipment for your envelope.
	",

	 "mission_name_16" => "Star dust",
	 "mission_desc_16" => "
		<p>
		A Zonkerian legend says a <strong>gigantic interstellar blob</strong> lived in this galaxy long ago. Its size was humongous, and it created star eclipses as it made its way through space. Its development was such that Asteroplankton did not fulfil its needs for long. The blob then started to eat surrounding planets, being the cause of much panic and disorder through the galaxy.
		</p>
		<p>
		It was later hunted by the dominant antekemilian races of the time, who destabilized its metabolism by injecting it with several toxic products, causing its structure to slowly fall apart. <em>Seven organs shaped as stars</em> were kept safe from the destruction, and they are now drifting through the universe. The legend also states that whoever can unite all symbols will be able to manipulate the universe's heart...
		</p>
	",
	 "mission_end_16" => "
Congratulations. Sadly, it seems that the stars' powers were greatly diminished over the years. By sheer miracle, they pushed your envelope past its limits and extended it physically. Their powers seem to be fully consumed, at least for now...
	",

	 "mission_name_17" => "The Zonkerian medallion",
	 "mission_desc_17" => "",
	 "mission_end_17" => "
		You have all three of the medallion's pieces! While assembling them, a warm light spreads through the envelope, which now seems <strong>quicker and more stable</strong>.
	",

	 "mission_name_18" => "Emergency envelopes sent back",
	 "mission_desc_18" => "",
	 "mission_end_18" => "
Your training is now over prisoner ::name::. <strong>The three emergency envelopes</strong> have been transferred to another prisoner. You seem to be a good miner and by working hard you should be able to reduce your prison term. Good luck!
	",

	 "mission_name_19" => "Asteroid field",
	 "mission_desc_19" => "",
	 "mission_end_19" => "
		Your <strong>radar</strong> was damaged while traveling through a dangerous asteroid field. Find the nearest shop to fix it!
	",

	 "mission_name_20" => "Ambro-X",
	 "mission_desc_20" => "",
	 "mission_end_20" => "Salmeen seems fascinated by <em>Moltear</em>'s surface. He hasn't left the relief scanner since the beginning of the week. He ends up showing you the position of a Zonkerian ruin. According to him, it contains a capsule of rare gas called <strong>Ambro-X</strong>. Injecting this capsule into your radar's external ionization circuits could help increase its range significantly.
	",

	 "mission_name_21" => "Drilling ball: OX-Soldier",
	 "mission_desc_21" => "
		<p>Good news, prisoner ::name::. Our research team has discovered a new material, which can make the parasite molecules infesting your sector's atomic structures burst.</p>
		<p>Reach <em>Moltear</em> to pick up the items needed for synthesizing your new drilling ball!</p>
	",
	 "mission_end_21" => "
		<p>The OX-Soldier is yours. Molecules will now explode upon contact with your drilling ball, this should help you in your progression through the universe.</p>
		<p>Well done, prisoner ::name::.</p>
	",

	 "mission_name_22" => "Drilling ball: OX-Delta ",
	 "mission_desc_22" => "
		<p>Bad news, prisoner ::name::: we have developed an explosive drilling ball. Its power is twice that of your current ball. Unluckily, it was accidentally transferred to a position quite far from yours: <em>[-532][123]</em>.</p>
		<p>This position is outside Karbonis' belt. As you already know, <strong>NO prisoner is allowed to travel through the asteroid belt</strong>. Forget about this ball and return to your local mining activities.</p>
	",
	 "mission_end_22" => "
After a long trip, the OX-Delta is finally in your possession. You can bore the most resistant conglomerates twice as fast! However the OX-Delta is not the most powerful ball of the Zonkerian system... Are you clever enough to find the ultimate drilling ball?
	",

	 "mission_name_23" => "Unknown prototype",
	 "mission_desc_23" => "
	Hello comrade ::name::. The troups of our Stukleen allies managed to destroy and ESCorp convoy far in the South-East of your current location. It seems that a <strong>highly valuable prototype</strong> was present in that convoy, but we suddently lost contact with our team when they entered the main ship. Five hours later, we recorded a destructive wave of many thousands of Dhz. Based on our calculations, the wave’s origin can be found at hundreds of sectors at <em>[450][826]</em>. Go see what’s happening out there, we need to understand what was in that ultra-secret shipment.
	",
	 "mission_end_23" => "You got your hands on an unknown ball. You can read \"AR-SRX Asphalt\" on it’s shell...",

	 "mission_name_24" => "Asteroid field",
	 "mission_desc_24" => "",
	 "mission_end_24" => "Your <strong>radar</strong> has been damaged when you went through that asteroid field. Find the nearest astroport to fix it!",
	 "vig24" => "vig25",

	 "mission_name_25" => "Asteroid field",
	 "mission_desc_25" => "",
	 "mission_end_25" => "Your <strong>radar</strong> has been damaged when you went through that asteroid field. Find the nearest astroport to fix it!",

	 "mission_name_26" => "Asteroid field",
	 "mission_desc_26" => "",
	 "mission_end_26" => "Your <strong>radar</strong> has been damaged when you went through that asteroid field. Find the nearest astroport to fix it!",

	 "mission_name_27" => "MAS-Z and antimatter",
	 "mission_desc_27" => "
		ESCorp has finalized the biggest antimatter reactor ever built. Each miner who can provide us with <strong>4 antimatter nuclei</strong> will receive a permanent program that will upgrade their missiles to <strong>the new MAS-Z model</strong>. This model can instantly destroy any kind of conglomerate...
	",
	 "mission_end_27" => "
		Thank you, prisoner ::name::. The MAS-Z missile's model has just been transferred to your envelope. From now on, there will be no type of conglomerate which you can't drill.
	",

	 "vig27" => "masz",

	 "mission_name_28" => "Karbonis' Belt",
	 "mission_desc_28" => "
		Prisoner ::name::, your journey has taken you into the vicinity of the Karbonis´s Belt. 
		Beyond that zone, you will no longer be covered by the ESCorp's radar. 
		<strong>It is strictly prohibited for you to leave that zone</strong>. 
		Please return towards the origin point <em>[0][0]</em>.
		If you persist, the ESCorp will have to declare you as an <strong>\"interstellar fugitive\"</strong> and will disconnect your envelope's upgrades.
	",
	 "mission_end_28" => "
	<p>Yo. h.ve j..t cro.s.d the be.t of as.eroi.s. ... ... i.toler.ble ... .... ...n... .... . esc.pe. ... ......  per.an.nt reduct.on ! T.. ES.o.p .... i.  ....a..  ev.r.</p>
	<p><strong>The Escorp seems to have had the time to destroy your extension software before losing trace of your envelope.</strong></p>
	",
	 "vig28" => "asterobelt",

	 "mission_name_29" => "Salmeen the mechanic step 1",
	 "mission_desc_29" => "
		After studying the structure of your envelope, Salmeen thinks he can modify it and enable you to fly over planets. In order to do this, he needs elements which he thinks can be found on spaceship wrecks to the east of the origin point. The first part is located at <strong>[44][-5]</strong>.
	",
	 "mission_end_29" => "
		Using elements taken from the wrecks, Salmeen was able to improve your envelope's external shield and install a <strong>surface engine</strong>. You can now explore planets by entering their atmosphere. However, you must be careful for each entry in a planet's atmosphere will consume a hydrogen capsule. Don't forget to save some fuel in order to return to outer space!
	",
	 "vig29" => "salmeen_mecano",

	 "mission_name_30" => "Salmeen the mechanic step 2",
	 "mission_desc_30" => "
		<p>Now that you can fly over planets, you need to be able to land on them. Salmeen can build landing pods by <strong>disassembling a decommissioned envelope owned by a merchant close by</strong>. It will cost <strong>400 minerals</strong>, but it should be well worth it.</p>
		<p>When you are ready to proceed with this modification, go to the merchant located to the west of Soupaline, at <em>[-12][-1]</em>.</p>
	",
	 "mission_end_30" => "
		By disassembling a decommissioned envelope at the merchant, Salmeen managed to add <strong>landing pods</strong> to your envelope. Try them out and go for a walk on <em>Soupaline</em>! Be careful when landing, pick a cleared zone and try to be gentle!
	",
	 "vig30" => "salmeen_mecano2",

	 "mission_name_31" => "The Space suit",
	 "mission_desc_31" => "
		Prisoner ::name::, we have detected an unauthorized modification of your envelope. However, the ESCorp will not punish you, for our leaders have decided to create a <strong>surface mining unit</strong>. At the moment, you can only leave your envelope on Soupaline, where the atmosphere is fine for you to go in. The ESCorp will let you test its new DCC-EXT space suit, which will allow you to go around freely outside your envelope on any planet. Reach our agent located in <em>[76][-20]</em> to get your suit.
	",
	 "mission_end_31" => "
		Well done, prisoner ::name::, you have made the right choice. You are now a member of the ESCorp surface miners. Here are <strong>400 minerals</strong> as a joining bonus to offset your equipment's costs.
	",

	 "vig31" => "combi",

	 "mission_name_32" => "Gregune's Spacesuit",
	 "mission_desc_32" => "
	Salmeen tells you that he has a cousin named Gregune on Soupaline at <em>[-7][2]</em>. Gregune is an ancient mercenary who did a lot of pirating acts in the galaxy. Today in retirement, he spends peaceful days in a small cell on <em>Soupaline</em>. Salmeen thinks that Gregune has many <strong>space suits</strong>. Maybe he has one for a human?
	",
	 "mission_end_32" => "Thanks to Gregune's spacesuit, you can now leave your envelope on any planet!",
	 "vig32" => "combi_gregune",

	 "mission_name_33" => "Life signs",
	 "mission_desc_33" => "No news of the ESCorp since you crossed Karbonis' Belt. However when you woke up this morning, you received a meeting call at the position <em>[67][153]</em> of your envelope's scanner. Is it a trap?",
	 "mission_end_33" => "Good morning prisoner, I am <strong>Kefrid Shelfis</strong>, commander of the <strong>F.U.R.I.</strong> (Foundation for the Unification in a Rational way of the Infinite). Our community is opposed to human expansion in outer space. We condemn the hegemonic wills of the ESCorp and all other human firms' purpose of which is to exploit the means of our galaxy without borders. Welcome to the F.U.R.I.!",
	 "vig33" => "space_call",

	 "mission_name_34" => "The FURI",
	 "mission_desc_34" => "Companion ::name::, if you would like to join our active movement and to fight the ESCorp from now on, make contact with our missions' office which is on <em>Nalikors</em>' surface at <em>[64][154]</em>.",
	 "mission_end_34" => "Thank you. With your precious help, we hope to clear out the Zonkerian System from the ESCorp's yoke.",
	 "vig34" => "join_furi",

	 "mission_name_35" => "The fight",
	 "mission_desc_35" => "
	Prisoner ::name::, as you already know, an extremist alien group is blocking us in our activities in this sector. We need your help to defend the ESCorp’s interests if you ever see a member of this organisation. We transferred 400 Minerals to your envelope to help you in this mission. You will receive 100 more Minerals for every member you find.
	",
	 "mission_end_35" => "",
	 "vig35" => "lutte",


	 "mission_name_36" => "Spy",
	 "mission_desc_36" => "
	We have discovered the position of the planet <em>Nalikors</em>, where most of the F.U.R.I. rebels have gathered. We need aerial views of this planet located around <em>[64][154]</em> to understand more about their organisation. For this mission, <strong>the ESCorp authorizes you to cross Karbonis’ belt</strong>, if you suceed in this mission, the ESCorp will offer you a 1500 minerals as a bonus.",
	 "mission_end_36" => "
	Thank you prisoner ::name::, <strong>1500 minerals</strong> were transferred to your envelope just now. The ESCorp has confidence in you, you can now officially travel out of the prescribed boundaries without any fear of retaliation.
	",
	 "vig36" => "espi",


	 "mission_name_37" => "That's 100!",
	 "mission_desc_37" => "
	Hello prisoner ::name::, to reward you for your 100th mining mission for the ESCorp, we decided to transfer a new envelope extension to your position. The ESCorp thanks you for your loyalty. Follow this path and your anticipated liberation will soon be yours.",
	 "mission_end_37" => "
	The envelope extension is now in your hands. Please, do not hesitate to contact our ESCorp technicians in case of malfunction or other secondary effects.
	",
	 "vig37" => "100m",

	 "mission_name_38" => "The Pink Crystal!",
	 "mission_desc_38" => "
Hello prisoner ::name::, the new CHMK study cell found an extremely rare crystal with destructive power <strong>twice as strong as the AR-57's</strong>. A small modification to your actual synthesis engine will allow you to mine sectors in a few shots only. We need 5 pink crystals to synthesize this missile. The first sample we found is located at <em>[310][-50]</em>, there are probably others in that area...
	",
	 "mission_end_38" => "
	Congratulations prisoner ::name::! The AR-SRX missile data was successfully transferred to your envelope.
	",
	 "vig38" => "rose",

	 "mission_name_39" => "The Syntrogenic Accelerator",
	 "mission_desc_39" => "
		<p>Hello companion ::name::. Some members of Nalikors' Karbonite diaspora explained that their people have been controlling <strong>mineral synthesis</strong> for a long time. Perhaps we shall be able to find a way to generate some minerals if we can find information on this technology...</p>
		<p>We transferred the positions of 8 asteroids of the Karbonis' belt to your envelope, try to find information by visiting them all.</p>
	",
	 "mission_end_39" => "We finally have all the documents! Get back as soon as possible to Nalikors to get your reward!",
	 "vig39" => "syntro",

	 "mission_name_40" => "Holovan land of peace",
	 "mission_desc_40" => "
	<p>Hello Companion ::name::, we would like to offer you a trip to planet <em>Holovan</em> located around <em>[-150][111]</em>. It is the planet sheltering this system's most ancient civilization: <em>the Kemilians</em>.</p>
	<p>Actually, there remains almost nothing of their civilization but we would like to locate their spokesman to win him over to our reason. In order to do that, please fly over Holovan and we shall analyse the snapshots of air views taken from your envelope. <strong>100 % of the surface must be gone through</strong>. Good luck companion!</p>
	",
	 "mission_end_40" => "Yes! That's it, we found it! It is at <em>[-148][108]</em>!",
	 "vig40" => "holo_peace",

	 "mission_name_41" => "Khorlan: Salmeen's planet",
	 "mission_desc_41" => "
		Salmeen finally managed to locate his home planet, <em>Khorlan</em>, using the on-board computer. It seems to be to the North-East of your origin point. Salmeen estimates its position to be <strong>over 150 blocks away</strong>, therefore it is a long journey. He promises his children (he has 237 of them) will show themselves quite generous with you if you could bring him back to his kindred.
	",
	 "mission_end_41" => "
Salmeen's skin cracks with gold brightness when he sees Khorlan's meadows. Apparently, he didn't come back at home for many years. After some days of stop-over on the planet, Salmeen's children build a new emergency envelope for you. Salmeen also gives you <strong>1000 Minerals</strong>. It is time to leave again.
	",
	 "vig41" => "khor_salmeen",

	 "mission_name_42" => "The Retrofuser",
	 "mission_desc_42" => "
	Hello to you, prisoner ::name::. We prepared your envelope with a <strong>Lithium Retrofuser</strong> prototype, the CHMK cell's testing department would like to test it with you. In theory, this system should allow you to teleport back to your envelope’s original position as often as you want. In practice, we are not sure that we can perfectly manage your envelope's spatial and temporal stability. To try this new prototype, please go to Doctor Sactus’ residence on Grimorn at <em>[83][-123]</em>.
	",
	 "mission_end_42" => "
	The <strong>Retrofuser</strong> is yours. To go back to position <em>[0][0]</em>, use the return arrow in your interface.
	",
	 "vig42" => "retrofuser",

	 "mission_name_43" => "Karbonis' memory",
	 "mission_desc_43" => "",
	 "mission_end_43" => "
Congratulations, your collection of tablets is now complete. By deciphering their contents, you succeed in redrawing the plans of a completely innovative guidance system. To be able to set it up, you must find a <strong>competent engineer</strong> who will be able to read this plan.
	",
	 "vig43" => "mem_karbonis",

	 "mission_name_44" => "The engineer",
	 "mission_desc_44" => "Find an Archenior who can read Karbonite glyphs in this universe.",
	 "mission_end_44" => "Karbonis' guidance system is now yours! Your radar's range has been permanently improved!",
	 "vig44" => "mem_karbonis",

	 "mission_name_45" => "Cilorile's guards",
	 "mission_desc_45" => "
	Attention, prisoner ::name::! I am Colonel Pleriot, in charge of the federation's terrestrial bomber squad. To go on in their experiments, our scientists need a rare explosive substance: kualan. We have detected a high concentration of this mineral in planet <em>Cilorile[78][-23]</em>'s atmosphere. Help us collect all of the kualan from this planet's atmosphere by exploring <strong>100%</strong> of its surface. If you manage to do so, the army will give you a nice reward!",
	 "mission_end_45" => "
Congratulations, prisoner ::name::, we have transferred the new FORA 7R-Z mine's model synthesis program to your envelope. It will be automatically synthesized on a conglomerate when you reach a mining area.
	",
	 "vig45" => "mines",




	 "mission_name_48" => "A test of loyalty",
	 "mission_desc_48" => "<p>Hello prisoner ::name::. You have been so far a very valuable asset to the ESCorp, but your next assignment is a very high-danger one. In order to make sure you are the right fit for it, we'll ask you to total 150 Zone cleanups, to prove your unending loyalty to ESCorp. We'll be in touch if you manage to do so.</p>",
	 "mission_end_48" => "<p>Congratulations prisoner. Stand-by for a priority message from our Head of Special Operations, General Durand</p>",

	 "mission_name_49" => "A proof of bravery",
	 "mission_desc_49" => "<p>Hello comrade ::name::. You have been so far an essential element to the FURI cause, but your next assignment is a very high-danger one. In order to make sure you are the right fit for it, we'll ask you to total 150 Prisoner liberations, to prove your unending bravery in furthering our fight. We'll be in touch if you manage to do so.</p>",
	 "mission_end_49" => "<p>Well done comrade! Our leader wishes to speak with you directly about your new assignment.</p>",

	 "mission_name_50" => "The right man in the wrong place",
	 "mission_desc_50" => "<p>Hello prisoner ::name::. This is General Durand, from ESCorp's Special Operations department. I'll be brief: your next assignment is to go deep undercover, join the FURI ranks for us and earn their trust. We'll provide you with a cover story for your expulsion from the ESCorp, and only I will know the truth. If you accept this mission, head to <em>[62][146]</em> and give the signal once you're there. I'll then publicly stage your \"betrayal\".</p>",
	 "mission_end_50" => "<p>Your undercover mission starts now. I was able to let you keep your extension software, but that's all the support you'll get. I'll be reaching out again when I deem that you have earned the FURI leadership's trust.</p>",

	 "mission_name_51" => "Behind enemy lines",
	 "mission_desc_51" => "<p>Comrade ::name::! This is <strong>Kefrid Shelfis</strong>. I am glad to speak with you again, as today is a glorious day indeed. We're sending you deep undercover back to the ESCorp. You'll work your way there, until you're given access to their most cutting-edge tech and deepest secrets. One of our undercover agents there will spoof the system with a fake identity for you, so that the ESCorp thinks you're a regular prisoner. Head to <em>[2][2]</em> and give the signal once you're there. We will then trigger a reset of your envelope's computer to get you back in the ESCorp's files.</p>",
	 "mission_end_51" => "<p>Your most dangerous mission starts now. Remember that until you get the go-ahead from the ESCorp, you should NOT cross the Karbonis belt, or this whole mission will be ruined! We'll get back to you when it's time to pull you out. Godspeed!</p>",

	 "mission_name_52" => "Return to sender",
	 "mission_desc_52" => "<p>Hello prisoner ::name::. General Durand speaking. You have done very well so far in your infiltration task, especially retrieving that secret ball prototype those rebels took from us. But it is time for you to come home. Ensure that your envelope is equipped with a KI-WI Antenna, make your way to [75][-26] and land there. An ESCorp technician from Special Ops will use your high accreditation to the FURI network to download every last piece of intel we can get. Your rank and status inside the ESCorp will be restored, the truth of your mission revealed, and we will reward you with 15,000 minerals and a shortened sentence, for a job well done.</p>",
	 "mission_end_52" => "<p>Well done prisoner ::name::! Special Ops will be very busy with all that data you got us. Your rank and status have been restored. We've transferred 15,000 minerals to you, and shortened your sentence by 10%. You can also keep everything that you obtained during your infiltration. Durand out.</p>",

	 "mission_name_53" => "Chosen Family",
	 "mission_desc_53" => "<p>You keep replaying Durand's transmission. You know that your sentence is forever, no matter how much is shaved off, they'll never let you out. So, maybe, just maybe... You should tell your current friends what's going on instead? You have some insider knowledge of ESCorp after all, this should prove valuable enough to them... A trusted friend lives at [67][151]. If you want to stay with the FURI, you should probably talk to him.</p>",
	 "mission_end_53" => "<p>True to his word, the two of you went to see Kefrid Shelfis together, and you confessed everything. After a long debrief and spilling all that you knew about the ESCorp, he agreed to let you remain a full member of the FURI, and even gave you 15,000 minerals, as a thanks for your honesty and for your information.</p>",

	 "mission_name_54" => "A bond that never breaks",
	 "mission_desc_54" => "<p>Hello comrade ::name::! This is Kefrid Shelfis speaking. Your spy mission seems to be going very well. That new missile of yours in particular is very impressive. But I'm afraid that your cover is about to be blown. You need to pull out now. Come back to [64][151] with a KI-WI Antenna and land there, a friend of mine will try to get whatever files your access can reach on the ESCorp network. Once that's done, you'll be one of ours officially again, and I have managed to gather 15,000 minerals for the return of our hero!</p>",
	 "mission_end_54" => "<p>Welcome back comrade! Today is most likely the best day the FURI ever had. We have found some very juicy secrets the ESCorp would rather have kept buried deep. Here are your 15,000 minerals, and make sure to put to good use all that stolen ESCorp tech you got!</p>",

	 "mission_name_55" => "The devil you know",
	 "mission_desc_55" => "<p>Ever since you got word from Shelfis, you keep wondering if the FURI is the right home for you. The ESCorp isn't sending you on dangerous missions to free prisoners after all, and they let you test their latest and greatest tech, which has been a boon for you so far. Maybe a quiet life is what you need. You know that there is a local branch of ESCorp's Special Operations on Cilorile, at [80][-24]. Maybe you could negotiate your full stay at the ESCorp, perhaps even a reward, for all that you know about the FURI?</p>",
	 "mission_end_55" => "<p>Your info was useful enough, prisoner. Thanks to you, we'll be able to crush the FURI once and for all. We quietly scrubbed all the messy traces your former friends left behind in your file, and to keep appearances above board, we're sending you a 15,000-mineral reward as a \"special bonus\" for your help.</p>",

	 "mission_name_X" => "The mineral race",
	 "mission_desc_X" => "Our Beridim-7VX project seems to demand more resources than we thought, the ESCorp is being asked for on many sides and needs to increase its mineral production. The first prisoner who will reach 200 mineral units will get a 24 SHCs bonus.",
	 "mission_end_X" => "Congratulations, the 200 mineral units have been transferred to the ESCorp's account. We have sent the 24 SHCs to your envelope.",
		"inv_extra_life" => " extra life",
		"inv_extra_lifes" => " extra lives",
		"inv_missile_head_0_title" => "Standard missile",
		"inv_missile_head_0_desc" => "Hold down the space bar to launch a destructive missile.",
		"inv_missile_head_1_title" => "AR-57 missile",
		"inv_missile_head_1_desc" => "Its explosive power lets it destroy up to 9 bricks in a single shot.",
		"inv_missile_head_2_title" => "MAS-Z missile",
		"inv_missile_head_2_desc" => "Can destroy any conglomerate.",
		"inv_missile_head_3_title" => "AR-SRX missile",
		"inv_missile_head_3_desc" => "Greatly improved area damage. This missile can destroy up to 25 conglomerates.",
		"inv_missile_opt_0_title" => "Side reactors",
		"inv_missile_opt_0_desc" => "Your envelope can pivot faster to launch missiles.",
		"inv_missile_opt_1_title" => "Liquid cooler",
		"inv_missile_opt_1_desc" => "The envelope can fire missiles faster.",
		"inv_missile_opt_2_title" => "Perpetual synthesis motor",
		"inv_missile_opt_2_desc" => "The envelope generates a missile in each new sector.",
		"inv_generator_title" => "Envelope generator",
		"inv_generator_desc" => "Lets you travel ::n:: squares per hydrogen capsule.",
		"inv_ball_0_title" => "RCD-20 drilling ball",
		"inv_ball_0_desc" => "It can destroy ferrous conglomerates.",
		"inv_ball_1_title" => "OX-Soldat ball",
		"inv_ball_1_desc" => "It can destroy parasite molecules.",
		"inv_ball_2_title" => "OX-Delta ball",
		"inv_ball_2_desc" => "Its drilling power is doubled.",
		"inv_ball_3_title" => "Secret ball:<br>Asphalt-project",
		"inv_ball_3_desc" => "A ball with unknown effects.",
		"inv_radar_title" => "Radar",
		"inv_radar_desc" => "The radar signal lets you reach unknown positions located ::n:: squares from your explored area.",
		"inv_pod_title" => "Landing pods",
		"inv_pod_desc" => "These retractable pods, ::n:: meters long, let you land on sufficiently flat ground.",
		"inv_reactor_title" => "Surface reactor",
		"inv_reactor_desc" => "It lets you fly over the planets; its power is ::n:: unit(s).",
		"inv_map_0_title" => "Merchants' map",
		"inv_map_0_desc" => "All the best places to upgrade your envelope in exchange for a few minerals.",
		"inv_map_1_title" => "Missiles map",
		"inv_map_1_desc" => "Find the trail of all the missile wrecks to improve your missile synthesis capacity.",
		"inv_map_2_title" => "Black holes map",
		"inv_map_2_desc" => "Black holes let you travel quickly from one end of the galaxy to the other.",
		"inv_drone_title" => "Supporting drone",
		"inv_drone_desc" => "It can defuse the traps found in some conglomerates.",
		"inv_drone_opt_0_title" => "Perforation tools",
		"inv_drone_opt_0_desc" => "Your drones dismantle sentinels faster.",
		"inv_drone_opt_1_title" => "Reactor support",
		"inv_drone_opt_1_desc" => "Your drones move faster.",
		"inv_drone_opt_2_title" => "Converter",
		"inv_drone_opt_2_desc" => "Your drones convert sentinels into minerals.",
		"inv_drone_opt_3_title" => "Collector",
		"inv_drone_opt_3_desc" => "Your drones can collect minerals for you.",
		"inv_pass_0_title" => "Alpha accreditation",
		"inv_pass_1_title" => "Beta accreditation",
		"inv_pass_2_title" => "Ceta accreditation",
		"inv_pass_desc" => "One of the three passes allowing you to use the drilling ball in this system.",
		"inv_tablet_title" => "Karbonite tablet",
		"inv_tablet_desc" => "Unknown effect",
		"inv_earthmap_title" => "PID map",
		"inv_earthmap_desc" => "This is a map of Earth origin. Once reconstructed, it will give you the coordinates of a planet. You still need ::n:: piece(s).",
		"inv_earthmap_complete_title" => "Complete PID map",
		"inv_earthmap_complete_desc" => "This is a map of Earth origin. The planet taking shape before your eyes looks familiar. Coordinates are written in the center of the map.",
		"inv_star_0" => "Red star",
		"inv_star_1" => "Orange star",
		"inv_star_2" => "Yellow star",
		"inv_star_3" => "Green star",
		"inv_star_4" => "Turquoise star",
		"inv_star_5" => "Blue star",
		"inv_star_6" => "Purple star",
		"inv_gadget_0_title" => "Sunglasses",
		"inv_gadget_0_desc" => "Cancels the effects of flash molecules and improves the visibility of some overly bright star clusters.",
		"inv_gadget_2_title" => "KI-WI antenna",
		"inv_gadget_2_desc" => "Extraterrestrial radar with vitamin power (C and E). Amplifies all surrounding radio signals.",
		"inv_gadget_4_title" => "Ambro-X",
		"inv_gadget_4_desc" => "Increases your radar range by one point.",
		"inv_gadget_5_title" => "Syntrogenic accelerator",
		"inv_gadget_5_desc" => "Generates 5 minerals upon completing each sector.",
		"inv_gadget_6_title" => "Lithium retro-thruster",
		"inv_gadget_6_desc" => "It sends you back to your starting position in the blink of an eye.",
		"inv_gadget_7_title" => "Space suit",
		"inv_gadget_7_desc" => "You can leave your envelope on planets where the air is not breathable.",
		"inv_gadget_10_title" => "Genemill",
		"inv_gadget_10_desc" => "Fourth-generation fission engine, it has been transferred to the ESCorp.",
		"inv_gadget_12_title" => "Saumir twinning device",
		"inv_gadget_12_desc" => "When your first drilling ball is synthesized, the twinning device creates a second identical ball.",
		"inv_gadget_medal_title" => "Zonkerian medallion",
		"inv_gadget_medal_desc" => "The incredible energy it gives off improves the stability and speed of the envelope's movements.",
		"inv_gadget_medal_incomplete_title" => "Incomplete medallion",
		"inv_gadget_medal_incomplete_desc" => "This is a small Zonkerian medallion; it seems incomplete.",
		"inv_gadget_antimat_title" => "Antimatter nuclei",
		"inv_gadget_antimat_desc" => "Colossal destructive power; you have ::n::/4",
		"inv_gadget_mine_title" => "FORA 7R-Z mine",
		"inv_gadget_mine_desc" => "Drilling mine with automatic synthesis. You have ::n::/4",
		"inv_gadget_lycans_title" => "Lycans stone",
		"inv_gadget_lycans_desc" => "Its temperature has not dropped since you brought it back into the envelope.",
		"inv_gadget_spignysos_title" => "Spignysos stone",
		"inv_gadget_spignysos_desc" => "A thin layer of frost keeps forming on its surface.",
		"inv_gadget_ar57_title" => "Fusion",
		"inv_gadget_ar57_desc" => "The chemical reaction caused by joining the two stones allows the synthesis of AR57 missiles.",
		"inv_gadget_crystal_title" => "Pink crystals",
		"inv_gadget_crystal_desc" => "The inside of the crystal seems to throb; you have ::n::/5",

		"inv_exploring" => "Planet being explored.",
		"inv_planet_lore_0" => "Rocky planet with strong parasite molecular activity. A former Zonkerian colony, it holds a multitude of ruins, mostly located in the planet's southern hemisphere.",
		"inv_planet_lore_1" => "Planet with characteristics close to Earth's. A standard terraforming process was recently launched on Soupaline by the ESCorp in order to establish a drilling colony there in the near future.",
		"inv_planet_lore_2" => "Giant volcanic planet; the high concentration of poutractive conglomerates makes exploring it particularly dangerous.",
		"inv_planet_lore_3" => "The largest planet in the Zonkerian system. Its incredible density and exceptional gravity turn any mining operation into an endless endurance race.",
		"inv_planet_lore_4" => "Small desert planet. Few exploitable mining resources.",
		"inv_planet_lore_5" => "Home planet of a technologically advanced extraterrestrial race. Relatively xenophobic, the Balixteans have filled the sector with sentinels and tolerate no intrusion.",
		"inv_planet_lore_6" => "The explosion of the main reactor of a gigantic mining operation caused the instability and then the implosion of Karbonis's core. An asteroid belt formed around the Zonkerian system; it is called the 'Karbonis Belt'.",
		"inv_planet_lore_7" => "The temperature on the surface of Spignysos never rises above -50°. The icy surface winds alter the envelopes' movement matrix and prevent space miners from acting freely. This phenomenon is called the Spignysian stasis.",
		"inv_planet_lore_8" => "The presence of water and Pofiak's temperate climate allowed tropical jungles to develop over its entire surface. The presence of psionic insects can interfere with the envelope's movement matrix.",
		"inv_planet_lore_9" => "Gaseous planet. The presence of saturated frugi-nitrogen makes it an incredibly fertile ground for parasite molecules. They develop here faster than anywhere else.",
		"inv_planet_lore_10" => "Planet extremely rich in minerals; 75% of its surface is crystallized or crystallizing. It is naturally the favorite destination of all space miners. Unfortunately, psionic insects infest the richest regions of Douriv.",
		"inv_planet_lore_11" => "Limestone planet. It is a dead planet like many found in every system; its soil is poor, and the presence of metallic conglomerates prevents intensive mining anyway.",
		"inv_planet_lore_12" => "Dump planet where fearsome monsters live. They are nevertheless organized as a society and live off the exploitation of a planet located in another galaxy. The technology that lets them make such long journeys remains unknown to this day.",
		"inv_planet_lore_14" => "Dry planet with ethereal vegetation. This planet serves as a rallying point for all the anarchists of the universe. The FURI is the most represented movement; it has more than 242 members in this sector.",
		"inv_planet_lore_15" => "Ancient rocky planet. It is the land of Kemilie: a civilization more than 120,000 years old. In order not to be disturbed, the Kemilians have filled the sky with Kashuat sentinels.",
		"inv_planet_lore_16" => "Grassy, hilly and friendly planet. It is a pleasant place to live; several colonists decided to flee the political problems of their galaxy and join Khorlan. Only the falls of orbital hazelnuts disturb their peaceful life.",
		"inv_planet_lore_17" => "Planet with water and a breathable atmosphere, Cilorile is nevertheless avoided by most miners because of its guardian conglomerates. Touching them causes the envelope to explode immediately.",
		"inv_planet_lore_18" => "Limestone planet. This planet was destroyed several years ago by a meteorite shower.",
		"inv_planet_lore_19" => "Limestone planet, dead for millennia. Its advanced state of crystallization and its remote position in the Zonkerian system make it a destination of choice for miners.",
		"inv_planet_lore_20" => "Large planet containing enough water to shelter various forms of life. Despite difficult access, Volcer attracts several thousand tourists every year from all the surrounding systems.",
		"inv_planet_lore_21" => "Spiny-limestone planet of the vocerone type. The high starch saturation of the atmosphere led to the proliferation of orbital hazelnuts. Today only the most experienced pilots can fly over Balmanch without risking an immediate crash.",
		"inv_planet_lore_22" => "Gaseous planet. The implosion of Folket's core more than twenty thousand years ago caused a perpetual vaporization of the chlorinated clays of its soil. The very high acidity of the surface layers prevents envelopes without sufficient armor from reaching its center.",

		"user_prisoner_since" => "Prisoner for:",
		"user_day" => "day",
		"user_days" => "days",
];
}
