class TextDe /*implements mt.Protect*/ {//}

	  /////////////////
	 /// INTERFACE ///
	////////////////

	public static var FUEL_TITLE = "DER TREIBSTOFFTANK IST LEER!!!";
	public static var FUEL_TEXT = "<p><b>Du besitzt keine Wasserstoffkapseln mehr!</b></p><p>ESCorp stellt dir heute um Mitternacht drei neue Kapseln <font color='#00FF00'>gratis</font> zur Verfügung.</p><p>Wenn du möchtest, kannst du allerdings sofort weiterspielen, wenn du die Interstellare Bank benutzt!</p>";
	public static var FUEL_BANK = "INTERSTELLARE BANK";

	public static var PAUSE_TEXT = [ "WAEHLE EINE KAPSEL AUS ODER DRUECKE AUF \"P\", UM DIE PAUSE ZU BEENDEN","DRUECKE AUF \"P\", UM DIE PAUSE ZU BEENDEN"];

	public static var WARNING_ZONE = "ZEIGER AUSSERHALB DES SPIELS!";
	public static var START_CLIC_GREEN = "KLICK AUF DIE GRUENE ZONE, UM ZU STARTEN";

	public static var WARNING_FAR = "Diese Koordinate kann nicht in einem Zug erreicht werden!\nDu musst dich von Feld zu Feld bewegen, um diesen Punkt zu erreichen.";
	public static var WARNING_CARDS = "Achtung! Du bist gerade dabei die vorgeschriebene Zone zu verlassen.\nDeine Standard-Kugel ist für diese Zone nicht stark genug.\n Besorge dir folgende Akkreditierungen:";
	public static var WARNING_CNX = "Die Verbindung wurde unterbrochen!\nDie Spieldaten wurden nicht gespeichert.";

	public static var ERROR_CRC = "Es ist ein Fehler beim Verbindungsaufbau aufgetreten. Dieser Fehler kann zustande kommen, wenn du AlphaBounce in zwei verschiedenen Tabs oder mit zwei verschiedenen Browsern aufrufst.";

	public static var CONNECTION_SERVER = "VERBINDUNG ZUM SERVER...";

	public static var PREF_FLAGS = ["TASTATURBEFEHLE","SICHTBARE BEWEGUNGEN","WARNZONE","KONTRASTREICHE KUGEL"];
	public static var PREF_TITLE = "EINSTELLUNGEN";
	public static var PREF_MOUSE = "MAUSEMPFINDLICHKEIT";
	public static var PREF_QUALITY = "GRAPHIK-QUALITAET";

	public static var CAPS_NAME = ["LEERE","EIS","FEUER","BLITZ"];


	  ////////////
	 /// GAME ///
	////////////

	public static var ITEM_NAMES =		[
		"Erstes Level",
		"Alpha-Akkreditierung",
		"Beta-Akkreditierung",
		"Ceta-Akkreditierung",
		"Bohrkugel",
		"Hilferuf",
		"Douglas",
		"Zentraler Trümmerhaufen",
		"Schneidender Trümmerhaufen",
		"Einzelner Trümmerhaufen",
		"Rauchender Trümmerhaufen",
		"Interessanter Trümmerhaufen",
		"Winziger Trümmerhaufen",
		"Unbedeutender Trümmerhaufen",
		"Raumschiffvergrößerung",
		"Seltsame Symbole",
		"Salmeen",
		"---",
		"Rakete",

		"Händlerkarte",
		"Blaue Rakete",
		"Schwarze Rakete",
		"Lycanisischer Stein",
		"Spignysos-Stein",
		"Roter Stern",
		"Orangener Stern",
		"Gelber Stern",
		"Grüner Stern",
		"Türkisfarbener Stern",
		"Blauer Stern",
		"Lilaner Stern",
		"Level Editor",
		"Medaillon - Rundes Stück",
		"Medaillon - Sichelförmiges Stück",
		"Medaillon - Hohlförmiges Stück",
		"Moltarinisches Medaillon",
		"OX-Soldat Kugel",
		"OX-Delta Kugel",
		"Asphalt-Kugel",
		"Rote Rakete",
		"Ambro-X",
		"Radar ok",
		"Generator",

		"Anti-Materie-Kern",
		"Anti-Materie-Kern",
		"Anti-Materie-Kern",
		"Anti-Materie-Kern",

		"Strafbefehl wegen Flucht",
		"Atmosphärischer Schild",
		"Äußere Panzerung",
		"Hydraulische Stabilisatoren",
		"Reaktorwrackteil",
		"Atmosphärentriebwerk",
		"Raumanzug",
		"Salmeens Cousin",
		"FURI Ausweis",
		"Karbonis-Ring Pass",

		"Raumschiffvergrößerung 2",
		"Rosa Kristall A",
		"Rosa Kristall B",
		"Rosa Kristall C",
		"Rosa Kristall D",
		"Rosa Kristall E",
		"Pergament A",
		"Pergament B",
		"Pergament C",
		"Pergament D",
		"Pergament E",
		"Pergament F",
		"Pergament G",
		"Pergament H",
		"Synthogenetischer Beschleuniger",
		"Raumschiffvergrößerung 3",
		"Saumirs Kugelverdoppler",
		"Dr Sactus' Raumfusionator",

		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",
		"Karbonit-Tafel",

		"Karbonit-Ingenieur",
		"Mine Fora 7R-Z",

		"Kartenelement PID no1",
		"Kartenelement PID no2",
		"Kartenelement PID no3",
		"Kartenelement PID no4",
		"Kartenelement PID no5",
		"Kartenelement PID no6",
		"Kartenelement PID no7",
		"Kartenelement PID no8",
		"Kartenelement PID no9",
		"Kartenelement PID no10",
		"Kartenelement PID no11",
		"Kartenelement PID no12",
		"Kartenelement PID no13",
		"Kartenelement PID no14",
		"Kartenelement PID no15",
		"Kartenelement PID no16",
		"Kartenelement PID no17",
		"Kartenelement PID no18",
		"Kartenelement PID no19",
		"Kartenelement PID no20",
		"Kartenelement PID no21",
		"Kartenelement PID no22",
		"Kartenelement PID no23",
		"Kartenelement PID no24",
		"Kartenelement PID no25",
		"Kartenelement PID no26",
		"Kartenelement PID no27",
		"Kartenelement PID no28",
		"Kartenelement PID no29",
		"Kartenelement PID no30",
		"Kartenelement PID no31",
		"Kartenelement PID no32",
		"Kartenelement PID no33",
		"Kartenelement PID no34",
		"Kartenelement PID no35",
		"Kartenelement PID no36",
		"Kartenelement PID no37",
		"Kartenelement PID no38",
		"Kartenelement PID no39",
		"Kartenelement PID no40",
		"Kartenelement PID no41",
		"Kartenelement PID no42",

		"Erden-Pass",
		"Schwieriger Modus",
	];

	public static var SHOP_ITEM_NAMES = [
		"Antrieb v1",
		"Antrieb v2",
		"Antrieb v3",
		"Antrieb v4",
		"Antrieb v5",
		"Antrieb v6",
		"Raketenkarte",
		"Sonnenbrille",
		"Optim. Rakete no1",
		"Optim. Rakete no2",
		"Optim. Rakete no3",
		"Eiskapsel",
		"Feuerkapsel",
		"Schwarzes Loch-Kapsel",
		"Solide Wasserstoff-Kapsel",
		"Seitenduesen",
		"Fluessigkuehlung",
		"Munitionsnachschub",
		"Notraumschiff",
		"Hilfsdrohne",
		"Drohne > Bohrwerkzeuge",
		"Drohne > Unterstützungsreaktor",
		"Drohne > Umwandlerin",
		"Drohne > Sammlerin",
		"Notradar",
		"Blitzkapsel",
		"Permanent synthetisierender Antrieb",
		"KI-WI-Antenne",

		"Landestuetzen",
		"Landestuetzenverlaengerung",
		"Spezielle Landestuetzenverlaengerung",
		"Ultimative Landestuetzenverlaengerung",
		"Atmosphaerentriebwerk - Turbo",
		"Atmosphaerentriebwerk - Turbo-X2",
		"Atmosphaerentriebwerk - Turbo-X3",

		"Zusaetzliche Mine no1",
		"Zusaetzliche Mine no2",
		"Zusaetzliche Mine no3",
	];

	public static var OPTION_NAMES = [
		"ANZIEHUNG",
		"BLOCKADE",
		"CREME",
		"DEGRESSION",
		"ERWEITERUNG",
		"FLAMME",
		"GEFRIERPUNKT",
		"HALO",
		"INKONTINENZ",
		"JUPITERS SPEER",
		"KAMIKAZE",
		"LASER",
		"MULTI-BALL",
		"NEUER BALL",
		"OEFFNUNG",
		"PRODUKTION",
		"QUASAR",
		"REGENERATION",
		"SAFETY",
		"TRANSFORMATION",
		"ULTRAVIOLETT",
		"VOLT",
		"WHISKY",
		"XANAX",
		"YOYO",
		"ZIEMLICH SCHNELL",
		"MISSILE",
	];

	  //////////////
	 /// ENDING ///
	//////////////

	public static var OUTRO_0 = "Nachdem du mehrere Monate im All herumgeirrt bist, kehrst du nun zur Erde zurück.\n\nDeine Rückkehr hat für einen großen Medienrummel gesorgt und die ESCorp dazu verpflichtet seine Verpflichtungen dir gegenüber einzuhalten.\n\nDu bist ab sofort frei und kannst tun und lassen, was du möchtest...\n\n\n\n Was hast du als nächstes vor?";

	public static var OUTRO_1 = "Nachdem du mehrere Monate im All herumgeirrt bist, kehrst du nun zur Erde zurück.\n\nDeine aufsehenerregenden Enthüllungen über die Machenschaften der ESCorp haben einen wahren Skandal in den Medien ausgelöst.\n\nDu bist ab sofort frei und kannst tun und lassen, was du möchtest...\n\n\n\n Was hast du als nächstes vor?";

	public static var OUTRO_2 = [
		[ 	"Ein ruhiges Leben führen",
			"Die ESCorp wird dein Raumschiff samt all seiner Verbesserungen beschlagnahmen.\nDein aktueller Spielstand geht dabei verloren.",
			"Der <font color='#ff0000'>schwierige Modus</font> von Alphabounce wird freigeschaltet."
		],
       [   "Du startest erneut ins Weltall",
           "Dabei wirst unverzüglich an den Ursprungspunkt Startpunkt gebeamt und behältst alle deine Raumschiffverbesserungen.",
           "Dein Radar und dein Antrieb bekommen eine permanentes Upgrade!"
		],
	];

	  //////////////
	 /// EDITOR ///
	//////////////

	public static var EDITOR_CLIC_SUPPR = "Klick + Entfernen: Löscht einen Stein.";

	public static var EDITOR_BUTS = [
		"ZURUECK",
		"STEINE LOESCHEN",
		"SPEICHERN",
		"MODERATION",
		"LEVEL ZURUECKSETZEN",
		"ANNEHMEN",
		"ALLES VERWERFEN"
	];

	  ////////////////
	 /// TRAVELER ///
	////////////////

	public static var TRAVELER_NAMES = [ "Walter", "Ben", "Jokarix", "Goshmael", "Mirmonide", "Korkan", "Gifu","Birman","Falgus","Moktin","Bifouak","Lacune","Gibarde","Blafaro","Kimper","Sochmo","Nicolu","Mangerin","Difidus","Stridan","Glochar","Mikou","Kilian","Daston","Possei","Spido","Corneli","Brifuk","Colcanis","Frederak","Coustini","Darnold","Fruncky","Jimic","Sachude","Bramhan","Nucrcela","Baguera","Ismael","Gorgonzi","Bashkod","Dangoren","Astefik","Mouroud","Babacar","Disnouie","Kisby","Bastiar","Amilou","Fromest","Ambrun","Caushmil","Poubreso","Flaurest","Moliur","Nasting","Boumbo","Kig","Sproutch","Zoobik","Morvoyeu","Shandwiz","Guilbard","Mocheron","Lakune","Stokoln","Tartantua","Saphyr","Gouperin","Chogrom","Kaskubi","Panzeman","Yuyu","Pirlui","Saxtan","Coulepron","Barzan","Jean-Cloud","Chourizou","Stupood","Drasteam","Weathy"];

	public static var TRAVELER_JOBS = [
		"Klempner",
		"Informatiker",
		"Megakrobat",
		"Serienkiller",
		"::stuff0::-::user::",
		"::stuff1::-::user::",
		"Geheimagent der ESCorp",
		"Fan des Singers ::singer::",

	];

	public static var TRAVELER_USER = [	"Verkäufer",
		"Schlucker",
		"Tester",
		"Werfer",
		"Bastler",
		"Jäger",
	];

	public static var TRAVELER_STUFF_0 = [
		"Sahne",
		"Gefühle",
		"Rahmquark",
		"Bier",
		"Wasserstoffkapsel",
		"Stein",
		"Edelstein",
		"Plasmaenergie",
		"Kabel",
		"Flüssigschuh",
		"Fleischcrème",
		"Raumschiffwrack",
		"Döner",
		"Taschenlampen",
		"SNES-Cartridge",
		"Sushi",
		"Croissant",

	];

	public static var TRAVELER_STUFF_1 = [
		"Garnelen",
		"Rolltreppen",
		"Spargel",
		"Riesenspinnen",
		"Flatscreen",
		"Gebrauchtraumschiff",
		"Modellraumschiff",
		"Hüftgelenk",
		"Orangen",
		"Abziehbild",
	];

	public static var TRAVELER_MISS = [
		"Selbstvertrauen",
		"Geld",
		"Graue Materie",
		"Zeit für mich",
		"Freundinnen",
		"Möglichkeiten wahrgenommen zu werden",
		"Leute in meiner Umgebung",
	];


	public static var TRAVELER_SINGER = [
		"Tita Bolen",
		"Horny Harpendale",
		"Randy Borg",
		"Schuasta Michi",
		"Kurt Cobein",
		"60 cent",
	];

	public static var TRAVELER_INTRO = [
		"Guten Tag terrestrischer Gefangener,\n",
		"Guten Tag,\n",
		"Guten Tag Fremder,\n",
		"Herzlich willkommen Fremder,\n",
		"Ich habe deine Ankunft schon seit langem erwartet...\n",
		"Endlich mal Besuch!\n",
		"Hmmpf!\n",
		"Haalooo! Ist da jemand?\n",
		"Wer ist da?\n",
		"Hi!\n",
	];

	public static var TRAVELER_WHO = [
		"Ich heiße ::name:: und bin ::profession:: auf diesem Planeten.",
		"Ich heiße ::name::, du kannst mich siezen, wenn du möchtest.",
		"Ich bin ein einfacher ::profession::.",
		"Man nennt mich ::name::, den ::profession::.",
		"Ich heiße ::name::, möchtest du mein Freund sein?",
		"Ich heiße ::name:: und ich habe nicht mehr viel ::miss:: seitdem ich ::profession:: bin.",
		"Wer bist du? Ich bin ::name::, der ::profession::.",
	];

	public static var TRAVELER_LEAVE = [
		"Ich versuche schon seit Jahren ::start:: zu verlassen...",
		"Es gefällt mir nicht mehr auf ::start::,",
		"::start:: ist wirklich kein angenehmer Ort, um hier zu leben,",
		"Auf ::start:: kann man nichts interessantes unternehmen,",
		"Glaubst du, dass du auf ::start:: leben kannst? Ich jedenfalls habe meine Dosis schon abbekommen...",
		"Es gibt hier nicht so viele Leute... Wenn das so weitergeht verliere ich noch meine Arbeit.",
	];


	public static var TRAVELER_DEST = [
		"Tief in mir weiß ich, dass mich ein besseres Leben auf ::end:: erwartet.",
		"Vielleicht kann ich auf ::end:: wieder bei Null beginnen.",
		"Ich habe schon immer davon geträumt nach ::end:: zu gehen",
		"Mein Traum ist es nach ::end:: zu gehen",
	];

	public static var TRAVELER_DEST_COORD = [
		"Ich muss meinen Schlüsselanhänger wiederfinden... Hab ihn wohl während meines Ausflugs in der Nähe der Position ::pos:: verloren.",
		"Mein Ziel ist es eine neue Weltraumkolonie in der Nähe von ::pos:: zu gründen.",
		"Ich möchte gern eine neues Weltraumgeschäft in ::pos:: eröffnen.",
		"Wenn du mich nach ::pos:: bringen könntest, dann könnte ich dort meinen Onkel wiederfinden. Er besitzt einen Satelitten-Burger-Drive-In.",
		"Ich habe von einer angesagten Astro-Disco in ::pos:: gehört.",
		"Ein paar ::stuff0::-Kisten wurden an der Position ::pos:: abgelegt. Ich möchte da so schnell wie möglich hin!",
		"Ich weiß aus sicherer Quelle, dass ::singer:: diese Woche ein Überraschungskonzert in ::pos:: geben wird.",
	];

	public static var TRAVELER_ASK_0 = [
		"Kannst du mich dorthin bringen?",
		"Könntest du mich auf meiner Reise dorthin begleiten?",
		"Könnte ich mit dir bis dorthin reisen?",
		"Kann ich mit dir gehen?",
	];

	public static var TRAVELER_ASK_1 = [
		"Ich bräuchte eines deiner Raumschiffe, um dorthin zu gelangen.",
		"Ich bräuchte ein Notraumschiff, um dir zu folgen. Ich bin zu groß, um im gleichen Raumschiff zu reisen.",
	];

	public static var TRAVELER_REWARD_MIN_0 = [
		"Wenn du mich dorthin bringst, gebe ich dir ::rmin:: Mineralien.",
		"Ich kann für den Flug ::rmin:: Mineralien bezahlen.",
	];

	public static var TRAVELER_REWARD_MIN_1 = [
		"Das sind meine ganzen Ersparnisse!",
		"Ich habe sonst nichts.",
		"Du musst ja nicht alles nehmen...",
		"Ich hoffe das ist genug.",
	];

	public static var TRAVELER_REWARD_KEUD = [
		"",
		"Ich kann dir für die Fahrt leider nichts bezahlen, aber ich bin mir sicher, dass du ein gutes Herz hast...",
	];

	public static var TRAVELER_REWARD_CAPS = [
		"Ich kann auch noch etwas beisteuern : ::rcap:: zusätzliche Mineralien !",
		"Für die Reise habe ich außerdem ::rcap:: zusätzliche Mineralien, damit dürften wir ein gutes Stück vorankommen.",
	];

	public static var TRAVELER_NO_SLOT = "\nDu kannst mir leider nicht helfen...\nDanke trotzdem, dass du mich besucht hast. Es tut wirklich gut mit jemanden zu reden.";

	public static var TRAVELER_LEAVE_PLANET = [
		[	// 0 - MOLTEAR
			"Die Weltraummoleküle machen uns das Leben echt zur Hölle... Gestern haben sie meine Wohnzimmertür zugemauert.",
			"Die Moleküle breiten sich in der Gegend sehr schnell aus. Ich glaube es ist Zeit aufzubrechen.",
			"Es ist unerträglich! Die Moleküle haben heute morgen erneut meine(n) ::stuff0:: (e/n/s) zerstört. Es gibt keinen Grund mehr für mich hierzubleiben.",
		],
		[	// 1 - SOUPALINE
			"Die Meeresluft auf Soupaline ist mir noch nie gut bekommen. Außerdem glaube ich, dass das Salz mir so langsam das Hirn wegfrisst."

		],
		[	// 2 - LYCANS
			"::start:: ist wirklich viel zu unsicher für mich. Erst gestern wurde der ::stuff0::-Lieferant aufgrund einer Oberflächenexplosion in der Orbit geschossen!",
			"Glaubst du, dass du auf ::start:: leben kannst? Hier gibt es jede Nacht um die 20 Explosionen",
			"Ich habe seit Anfang des Jahres 13 Shmolgs verloren... Und das aufgrund der Schwefelexplosionen auf ::start::.",
		],
		[""],	// 3 - SAMOSA
		[	// 4 - TIBOON
			"Sand, Sand und nichts weiter als Sand... Hier gibt es sonst nichts...",
			"Ich habe alle Dünen auf ::start:: erkundet, aber jetzt ist es an der Zeit etwas anderes zu machen.",
		],
		[	// 5 - BALIXT
			"Die Balixtiner sind ein unterdrückerisches und rachsüchtiges Volk. Die Situation hier ist unerträglich!",
			"Franxis wurde gestern mit voller Wucht von einer Reduktrine getroffen. Ich habe ihn seitdem nicht mehr wiedergesehen!",
			"Der neue Gouverneur auf Balixt schreibt Fremden unerträgliche Lebensbedingungen vor.",
		],
		[""],	// 6 - KARBONIS
		[	// 7 - SPIGNYSOS
			" Auf ::start:: ist tote Hose im Winter... wenn du verstehst, was ich meine...",
			"Hast du dieses gräßliche Wetter gesehen? Es kommt absolut nicht in Frage, dass ich noch eine Minute länger auf ::start:: bleibe!",
			"Gestern Nacht hat das Thermometer -50Â° angezeigt und ich habe einen Zeh verloren...",
			"Meine ::stuff0::(e/n/s) sind gestern Nacht vereist!",
		],
		[	// 8 - POFIAK
			"::start:: ist viel zu feucht für mich. Ich werde noch krank, wenn ich hier noch länger bleibe.",
			"Die permanenten Angriffe der psionischen Insekten haben mich dazu bewogen ::start:: zu verlassen.",

		],
		[""],	// 9 - SENEGARDE
		[	// 10 - DOURIV
			"Es kommen viel zu viele Minenarbeiter hierher. Wenn das so weiter geht, wird ::start:: vollständig von autonomen Minen bevölkert sein!",

		],
		[""],	// 11 - GRIMORN
		[	// 12 - DTRITUS
			"Die Geruchsqualität dieses Planeten lässt doch sehr zu wünschen übrig, und überhaupt, Kinder essen, ist nicht so ganz mein Ding..."
		],
		[ 	// 13 - ASTEROBELT
			"Das Leben eines einsamen Eremiten, der auf einem Asteroiden lebt, interessiert mich nicht mehr wirklich."
		],
		[	// 14 - NALIKORS
			"Tag für Tag gibt es mehr RAID von seiten der ESCorp. Ich glaube, dass mein Leben hier in Gefahr ist.",
			"Ich bin gekommen, um bei F.U.R.I. mitzumachen. Allerdings habe ich bezüglich Kefrids Größenwahn immer mehr Zweifel...",
		],
		[	// 15 - HOLOVAN
			"Ich habe mein Meditationsseminar bei den Kemilianern vor 37 Jahren begonnen.",
			"Seitdem ich mein Studium beendet hat, hält mich nichts mehr auf Holovan zurück.",
		],
		[	// 16 - Khorlan
			"Ich möchte durchs Universum reisen, so wie Salmeen!",
			"Orbital-Nüsse haben mein Dorf komplett verwüstet. Allein mein Haus steht noch! Ich möchte hier nicht mehr länger bleiben!",
		],
		[	// 17 - CILORILE
			"Aufgrund der Wächter-Steine dürfen wir uns jeden Tag zwischen 9h und 9h20 und abends zwischen 18h30 und 18h50 nicht bewegen. Das ist doch kein Leben! Ich möchte so schnell wie möglich Cilorile verlassen!"
		],
		[""],	// 18 - TARCITURNE
		[""],	// 19 - CHAGARINA
	];

	public static var TRAVELER_DEST_PLANET = [
		[	// 0 - MOLTEAR
			"Diese Weltraummoleküle sehen wirklich interessant aus. Vielleicht kann ich ja ihr Verhalten vor Ort studieren."
		],
		[	// 1 - SOUPALINE
			"Ozean soweit das Auge reicht, einfach nur zum Träumen..."
		],
		[	// 2 - LYCANS
			"Große Weiten... Eigentlich zählt doch nur das!"
		],
		[""],	// 3 - SAMOSA
		[	// 4 - TIBOON
			"Hier hab ich's bestimmt gemütlicher als auf diesem Planeten hier.",
		],
		[	// 5 - BALIXT
			"Die Balixtiner brauchen viele Arbeitskräfte, um ihr Imperium aufzubauen. Bestimmt brauchen sie auch einen ::profession:: .",
			"Die Installation von Reduktrinen benötigt viel Arbeitskraft. Ich werde dort bestimmt einen Job finden.",
		],
		[""],	// 6 - KARBONIS
		[	// 7 - SPIGNYSOS
			"Hier erstickt man, ich brauche ein bisschen frische Luft.",
			"Die Oberfläche ist so hell, dass man kaum seine Augen öffnen kann!"
		],
		[	// 8 - POFIAK
			"Ich brauch etwas Grünzeug."

		],
		[""],	// 9 - SENEGARDE
		[	// 10 - DOURIV
			"Ich habe gehört, dass man sich dort nur bücken braucht, um die Kristalle aufzuheben! Zieht dich das nicht an?",
			"Ich kann dort leicht ein Vermögen machen. Es scheint so, als ob die Oberfläche von Kristallen überquellen würde!",
		],
		[""],	// 11 - GRIMORN
		[	// 12 - DTRITUS
			"Ich habe gehört, dass man dort ganz leicht Karriere machen kann, indem man Kinder erschreckt!"
		],
		[ 	// 13 - ASTEROBELT
			""
		],
		[	// 14 - NALIKORS
			"F.U.R.I. angehören und ein paar Abenteuer erleben, das ist mal eine Erfahrung!"
		],
		[	// 15 - HOLOVAN
			"Mein Traum ist es, Kemilianern zu begegnen und mit ihnen zu leben."
		],
		[	// 16 - KHORLAN
			"Ich brauche eine bisschen Grünzeug."
		],
		[	// 17 - CILORILE
			"Meeresluft ist wirklich etwas feines!"
		],
		[""],	// 18 - TARCITURNE
		[""],	// 19 - CHAGARINA
	];


	  //////////////////
	 /// ITEM GIVER ///
	//////////////////

	public static var ITEM_GIVER_SALMEEN_COUSIN = "Hallo Salmeen!\nIst schon ne Weile her, dass wir uns nicht gesehen haben! Brauchst du was? Wie ich sehe, hast du einen Freund dabei. Ich schau mal, ob ich finde, was ihr sucht.\n*Gregune öffnet eine große Kiste, die sich am Ende des Raums befindet*\nDas ist es! Es handelt sich um einen speziellen Raumanzug für Suptirnen. Hier hast du also ein paar Ärmel, die dir nicht viel nützen werden, aber normalerweise müsste der Raumanzug einwandfrei sein. Der Raumanzug ist mit einem Jetpack ausgerüstet. Mit ihm müsstest du dich einfacher bewegen können. Viel Glück euch beiden und bis bald!";

	public static var ITEM_GIVER_BADGE_FURI = "Herzlich willkommen, Kollege!\nDer RCEH braucht jede Hilfe, um die menschliche Expansion aufzuhalten. Wir haben keine diskriminierenden Aufnahmekriterien und dass du selbst ein Mensch bist ist kein Hindernisgrund uns beizutreten. Du kannst ab sofort an den Gefangenenbefreiungsaktionen und am Raub von ESCorp-Material in diesem System teilnehmen.\nVielen Dank für deine Hilfe!";

	public static var ITEM_GIVER_SAUMIR = "Fremder Noyaguld! Ich bin Saumir.\nDie Kemilianer heißen dich bei ihnen willkommen. Unser Volk hat sich vor Tausenden von Jahren auf Holovan zurückgezogen. Wir möchten uns aus den Tatelbs eurer Ethnien heraushalten. Junge Zivilisationen wie die deinige müssen Schritt für Schritt ihren eigenen Weg gehen, bevor sie imstande sind, das Ziel des großen Koshmerate zu verstehen.\nMöge Kluc mit dir sein, Fremder! Nimm diesen Kugelverdoppler, er wird dir eine große Hilfe sein.";

	public static var ITEM_GIVER_SACTUS = "Guten Tag, Gefangener.\nIch bin Doktor Sactus, aber du kannst mich auch einfach \"Doc\" nennen. Das hier ist mein Labor. Mit Hilfe der eisenhaltigen Materialien aus Grimorn baue ich hier alle meine Antriebsmotoren. Hier ist der Raumfusionator, du kannst ihn haben. Drücke auf gar keinen Fall mit deinem Zeigefinger auf die Mouse, wenn du ihn verwendest, sonst wirst du in das Zentrum der Zambreze-Supernova gebeamt. Nun, das würde sich auf deine molekulare Struktur nicht vorteilhaft sein.\nIch hoffe du hast meinen Anweisungen gut zugehört! Ciao! ";
	public static var ITEM_GIVER_SAFORI_0 = "Mein Name ist Safori. Ich habe mich nach der Explosion meines Geburtsplaneten Karbonis auf Nalikors niedergelassen.\nJetzt sitze ich hier fest. Ich würde gern wieder meiner Hauptbeschäftigung nachgehen: Ich bin ein Archenieur. Ich kann jede Maschine, egal wie alt sie ist, nachbauen, sofern ich die Baupläne und die benötigten Materialien besitze... Leider gibt es hier kein einziges Projekt, an dem ich arbeiten könnte.\nVielen Dank für deinen Besuch und bis bald!";

	public static var ITEM_GIVER_SAFORI_1 = "Fantastisch!! Dank dieser Tafeln kann ich endlich meine Arbeit beginnen! Lass uns mal sehen... mmmmh, das sieht interessant aus. Es könnte sich um ein altes  Steuerungssystem handeln. Ja, ich habe alle benötigten Teile, um es zu bauen. Beweg dich nicht!\n............\n............\n............\n............\n............\n\nVoilà !\nDas hier ist für dich! Mit diesem neuen Steuerungssystem verbessert sich die Reichweite des Radars deines Raumschiffs.\nVielen Dank für die Tafeln, ich werde sie bei mir behalten!!!\nAuf dass sich Shamus Türen dir öffnen, mein Freund!";

	public static var ITEM_GIVER_COMBINAISON = "Guten Tag Gefangener, dein Raumanzug ist fertig. Füll bitte das Formular DZ-578 aus und hinterlass bitte einen Fingerabdruck in den Bereichen A, B und C dieses Vordrucks.\n...\nVielen Dank\n...\nHier ist dein Raumanzug.\nViel Glück.";

	public static var ITEM_GIVER_TABLET_KARBONIS_0 = "Karbonis' Gedächtnis";
	public static var ITEM_GIVER_TABLET_KARBONIS_1 = [
		" fließt in unseren Adern",
		" ist in jedem von uns",
		" darf nicht verschwinden",
		" leuchtet in deinen Augen",
		" ist ein wahrer Schatz",
		" wird für immer aufbewahrt werden",
		" ist das wertvollste Gut Zonkers",
		" ist in Shamus Herzen eingeschrieben",
		" darf nicht in die falschen Hände geraten",
		" wird an diesem Ort aufbewahrt",
		" ist in jedem dieser Asteoriden vergraben",
		" ist in der Lage durch Raum und Zeit zu reisen.",
	];
	public static var ITEM_GIVER_TABLET_KARBONIS_2 = "...\nNimm diese Tafel an dich und beschütze sie.";
	public static var ITEM_GIVER_TABLET_KARBONIS_3 = "Du bist hier nicht willkommen.";

	public static var ITEM_GIVER_EMAP_0 = "Herzlich willkommen Erdling. Ich glaube, dass dieses alte Artefakt aus deiner Zivilisation dir helfen wird, deinen Weg wiederzufinden. Ich verkaufe es dir für ::price:: Mineralien. Was hälst du davon?  ";

	public static var SPY_SIGNAL_TITLE = "UNDERCOVER-SIGNAL";
	public static var SPY_SIGNAL_DESC = "Jetzt das Signal geben und deine Undercover-Mission beginnen?";
	public static var SPY_SIGNAL_CONFIRM = "SIGNAL";
	public static var SPY_SIGNAL_CANCEL = "ABBRECHEN";

	public static var SPY_RETURN_NPC_52 = "Hallo. Sie sind also die Person, hm... Machen wir es kurz. Legen Sie einfach Ihren Finger auf dieses Gerät, damit ich über Ihren Fingerabdruck auf Ihr Raumschiff zugreifen kann, ganz ohne Überbrückungscode, und die Daten fließen direkt zu Durand.";
	public static var SPY_RETURN_NPC_53 = "Was für eine verrückte Geschichte, mein Freund. Aber ich vertraue dir und ich glaube dir. Wir sollten sofort mit Kefrid Shelfis sprechen. Gehen wir zusammen: Ich bürge für dich und sorge dafür, dass du bei uns bleiben kannst.";
	public static var SPY_RETURN_NPC_54 = "Der Held der FURI! Komm schnell, mein Freund. Steck einfach dieses Kabel hier ein, dann lassen wir aus der Ferne einen Datenextraktor über das ESCorp-Netzwerk laufen. Hoffentlich finden wir etwas Gutes!";
	public static var SPY_RETURN_NPC_55 = "Ja, wir wussten bereits von Ihren Verbindungen zur FURI. Aber offiziell hatten Sie nichts Verdächtiges getan, also konnten wir nicht wirklich handeln. Dass Sie reinen Tisch machen, erspart uns Kopfzerbrechen. Wenn Ihre Informationen gut genug sind, können wir Ihre Akte bereinigen und Ihnen einen netten Bonus zahlen. Ist das für Sie in Ordnung?";
	public static var SPY_RETURN_NO_ANTENNA_52 = "Keine KI-WI-Antenne? Ohne sie kann ich das Netzwerk nicht erreichen. Kommen Sie zurück, sobald Ihr Raumschiff damit ausgerüstet ist.";
	public static var SPY_RETURN_NO_ANTENNA_54 = "Keine KI-WI-Antenne? Ohne sie kann ich das Netzwerk nicht erreichen. Komm zurück, sobald dein Raumschiff damit ausgerüstet ist.";

	public static var BUTTON_PEOPLE = [
		"AKZEPTIEREN",
		"ABLEHNEN",
		"WEGGEHEN",
		"ANZEIGEN",
	];


	  ///////////////////
	 /// FURI MEMBER ///
	///////////////////

	public static var FURI_HELLO = [
		"Guten Tag mein Freund!\n",
		"Guten Tag Kollege!\n",
		"Hallo!\n",
		"Herzlich willkommen bei mir!\n",
	];

	public static var FURI_ARGUE = [
		"Weißt du wie viele Planeten im Universum durch Menschen besetzt sind oder ausgebeutet werden? Mehr als 35 Millionen! 30% werden durch die ESCorp ausgebeutet. Die ESCorp wütet gerade in unserem System.\n",
		"Seitdem die ESCorp damit begonnen hat ihre Gefangenen in dieses System zu schicken, wurden mehrere Planeten, wie zum Beispiel Tiboon oder Lycans, verwüstet. Mit ihren gefährlichen Experimenten haben sie sogar den einst blühenden Planeten Karbonis zur Explosion gebracht.\n",
		"Seit ihrer Ankunft hier, hat ESCorps Missachtung jeglicher Naturgesetze wahre Naturkatastrophen ausgelöst. Die Explosion von Karbonis, der Geburtenrückgang der Glurts auf Moltear oder die Verschmutzung der Ozeane auf Soupalinee, all diese Tragödien sind wirklich abscheulich.\n",
		"Die ESCorp hat ihre Bohrungs- und Gefangenenausbeutungsarbeiten in diesem System vor über 30 Jahren begonnen. Seit ihrer Ankunft hier, hat ihre Missachtung jeglicher Naturgesetze wahre Naturkatastrophen ausgelöst. Die Erwärmung der solaren Winde, der Geburtenrückgang der Glurts auf Moltear, all diese Tragödien sind das Ergebnis der Expansion der Menschenrasse.\n"
	];
	public static var FURI_REWARD_MIN = "Ich kann dir helfen, Kollege! Nimm diese ::rmin:: Mineralien und setze sie klug ein.\nDas ist alles, was ich habe.";
	public static var FURI_REWARD_CAPS = "Ich habe etwas für deine Mission, mein Freund! Nimm diese ::rcaps:: Mineralien.\nDank dir kann der Kampf weitergehen!";

	public static var FURI_END_0 = "Die Foundation for the Unification in a Rational way of the Infinite (F.U.R.I), ";
	public static var FURI_END_1 = [
				"setzt sich für eine nachhaltige Weltraumnutzung ein, die allen Völkern Zugang zu allen Rohstoffen ermöglicht, ohne dabei die kosmische Biodiversität zu zerstören.",
				"kämpft aktiv gegen die unkontrollierte menschliche Expansion im Weltall. Dabei führt F.U.R.I Sabotageaktionen gegen menschliche Konzerne wie die ESCorp durch",
			];

	public static var FURI_BETRAY = [
		"Hilfe!",
		"Du hast eine wahrlich traurige Entscheidung getroffen, mein Freund.",
		"Woher dieser ganze Hass?",
		"Ich gehe mal davon aus, dass die ESCorp dich gut für deine Dienste bezahlt...",
	];


	public static var FURI_LUCK = [
		"Ich wünsche dir viel Glück!",
		"Erfülle deine Bestimmung, Mensch, rette unser Universum!",
		"Auf dass sich Shamus Türen dir öffnen, mein Freund!",
	];

	//////////////
	/// GOSSIP ///
	//////////////

	public static var GOSSIP_CRYSTAL = "Als ich neulich einen gewöhnlichen Routineflug durch den Hyperraum gemacht habe sind mir ein paar  seltsame rosane Lichter in ::coord:: aufgefallen. Das ist bei dieser Geschwindigkeit nicht normal. Dort muss es irgend etwas interessantes geben.";


	public static var GOSSIP_NOYAUX_0 = [
		"Eine vollständige Iron-Cricket-Mannschaft",
		"Die Weltraumkapsel meines Onkels",
		"Eine Flotte balixtinischer Raumschiffer",
		"Eine Staffel von 4 Gefangenenraumschiffen der ESCorp",
		"Eine galaktischer Wal, der geschätzte 650 Tonnen wiegt",
	];

	public static var GOSSIP_NOYAUX_1 = "wurde auf mysteriöse Weise von einem schwarzen Punkt im Weltall aufgesagt. Die Einsatzbrigade meines Dorfes hat eine ganze Woche damit verbracht, den Sektor ::coord:: zu durchpflügen, aber sie haben nichts gefunden.";

	public static var GOSSIP_TABLET = "Ich habe die Explosion auf Karbonis überlebt, aber meine ganze Familie ist dort umgekommen. Die letzten Überbleibsel unserer Zivilisation schweben inzwischen im Weltraum umher... *schnief*. Als ich neulich den Asteroidengürtel untersuchte, habe ich eine Karbonit-Tafel in ::coord:: gefunden. Ich konnte sie nicht mitnehmen, da sie viel zu schwer war!";

	public static var GOSSIP_ASPHALT = "Es heißt, dass die ESCorp im Stuklie-System an einer extrem mächtigen Bohrkugel arbeiten würde. Das Stuklie-System befindet sich im äußersten Südosten, jenseits unseres Systems.\nIhre Forschungsergebnisse müssten hier bald ankommen.";

	public static var GOSSIP_DEFAULT = [
			"Von der FURI wurden mehrere Weltraumdemonstrationen organisiert. Letztes Jahr hat ein Delegation aus über 350 FURI-Repräsentanten es sogar geschafft, eine Audienz beim Präsidenten der Konföderation der Menschen zu bekommen.",
			"Ich werde meine karbonischen Freunde nie wiedersehen. Lasst mich in Ruhe. Ihr anderen Menschen seid nicht imstande, einzuschätzen, was wirklich wichtig ist im Leben.",
			"Die Nebelschwaden sind derart grell, dass sie die Piloten oft bei der Navigation stören. Wir, die anderen Piloten, haben glücklicherweise immer eine Sonnenbrille.",
			"Ich hasse Kompott.",
			"Es gibt ein Universum mit ziemlich mächtigen, halluzinogenen Ansammlungssteinen. Diese Steine können deinen Orientierungssinn komplett durcheinanderbringen.",
			"Meine Ferien auf Samosa letztes Jahr waren der totale Reinfall. Wir haben in der ganzen Woche nicht einen Tag Sonne gehabt!",
			"Den Roboterhasen ist es bisher noch nicht gelungen in unser System einzudringen. Ich denke wir sollten uns alle etwas weniger über ESCorps Anwesenheit hier beschweren. Seitdem die Menschen hier sind, hat es keinen einzigen Krieg mehr gegeben!",
			"Meine Großmutter wurde mit 28 Jahren von einer Roboterhasen-Patrouille entführt. Wir haben sie seitdem nie wieder gesehen... Es fällt mir schwer es auszusprechen, aber ich muss anerkennen, dass ESCorps Anwesehenheit erheblich dazu beigetragen hat unser System zu sichern.",
			];

	public static var GOSSIP_MISSILE_0 = "Als ich in der Gegend um Sektor ::coord:: herumbummelte, ist mir ein zerfleddertes Raketenwrack aufgefallen.\n";
	public static var GOSSIP_MISSILE_1 = [
		"Das Weltall ist zu einer wahren Mülltonne verkommen.",
		"Die jungen Leute scheren sich wirklich um nichts mehr...",
		"Ich hoffe, dass die Weltraum-Müllmänner das Wrack beseitigt haben.",
		"Ich habe mich ihm nicht genähert, da ich Angst hatte, dass es explodiert.",
		"Es war in einem erbärmlichen Zustand.",
	];
	public static var WEB_TEXTS:Map<String, String> = [

	//<!-- LANGAGE -->

	 "date_fmt" => "%A, der %d. %B um %H:%M",
	 "date_short" => "%d %B %Y",
	 "locale1" => "de_DE.UTF-8",
	 "locale2" => "DE",

	//<!-- GENERAL -->

	 "err_unknown_action" => "Unbekannte Aktion (::act::)",
	 "err_already_logged" => "Du hast dich für das Spiel bereits registriert.",
	 "err_must_login" => "Für diese Aktion musst du für das Spiel registriert sein.",
	 "err_user_deleted" => "Dieser Spieler wurde von einem Admin gesperrt. Lies dir bitte die Spielregeln u.",
	 "err_not_enough_mineral" => "Du verfügst nicht über genügend Mineralien.",
	 "mineral_tooltip" => "<strong>Mineralien</strong> gesammelt<em>Verwende sie bei den Händlern</em>",
	 "page_title" => "AlphaBounce - HTML5 - Das Webspiel: unendliche Weiten und vielleicht mehr!",
	 "menu_missions" => "Missionen",
	 "menu_my_page" => "Meine Seite",
	 "menu_ranking" => "Rangliste",
	 "btn_history" => "Verlauf",
	 "btn_current_missions" => "Laufende Missionen",
	 "popup_validate" => "Bestätigen",
	 "help_use_option" => "Eine Option im Spiel verwenden",
	 "help_missile" => "Rakete",
	 "help_pause" => "Pause<em>(+ Optionen)</em>",
	 "help_link" => "Hilfe",
	 "footer_player_id" => "ID des angemeldeten Spielers:",
	 "footer_player_nick" => "Spitzname:",
	 "logout" => "Abmelden",
	 "ranking_loading" => "Rangliste wird geladen...",
	 "ranking_error" => "Fehler beim Laden der Rangliste",
	 "ranking_title" => "Rangliste der Bergleute",
	 "ranking_update" => "Alle 3 Minuten aktualisiert",
	 "user_position" => "Position:",
	 "user_exploration" => "Erkundung:",
	 "rank_tooltip_escorp" => "<strong>Mission ESCorp</strong> ::count::<em>Dieser Rang bei der ESCorp richtet sich nach der Anzahl abgeschlossener Säuberungsmissionen</em>",
	 "rank_tooltip_furi" => "<strong>Mission FURI</strong> ::count::<em>Dieser FURI-Rang richtet sich nach der Anzahl befreiter Gefangener</em>",
	 "rank_tooltip_fugitive" => "<strong>Flüchtiger</strong><em>Du hast das Gebiet der ESCorp ohne Genehmigung verlassen</em>",
	 "fuel_tooltip" => "2403 <strong>Wasserstoff</strong>kapseln (Partien)<em><img src='/img/icons/small_fuel_free.gif' alt=''/>x3 (täglich) <img src='/img/icons/small_fuel.gif' alt=''/>x2400 (dauerhaft)</em>",

	//<!-- USER/ACCOUNT -->

	 "account_reseted" => "Dein Account wurde zurückgesetzt.",
	 "email_changed" => "Deine E-Mail Adresse wurde aktualisiert.",
	 "password_changed" => "Dein Passwort wurde geändert.",
	 "err_user_not_found" => "Es konnte kein Benutzer gefunden werden.",
	 "err_cant_send_email" => "Der entsprechende Benutzer hat keine E-Mail Adresse angegeben oder die Passworterinnerungsfunktion deaktiviert.",
	 "password_sent" => "Dein Passwort wurde an folgende E-Mail Adresse ::email:: versendet.",
	 "err_pass_sent_today" => "Dein Passwort wurde dir heute bereits zugesendet. Wenn du es noch nicht bekommen hast, musst du noch ein wenig warten oder in deinem SPAM-Ordner nachsehen.",

	//<!-- FORUM -->

	 "marked_as_readed" => "Alle Nachrichten im Forum wurden als \"gelesen\" markiert.",
	 "err_forum_title_empty" => "Der Titel darf nicht leer sein.",
	 "err_content_too_short" => "Deine Nachricht ist zu kurz.",
	 "err_thread_locked" => "Dieser Thread wurde geschlossen.",
	 "forum_move_confirm" => "Das Thema wurde verschoben.",
	 "err_forum_ban" => "Dein Benutzer wurde von einem Moderator aus dem Forum verbannt. Lies dir bitte nochmal die Forumregeln durch.",
	 "threadBookmarked" => "Der Thread wurde zu deinen Favoriten hinzugefügt.",
	 "threadUnbookmarked" => "Der Thread wurde von deinen Favoriten entfernt.",

	//<!-- ADMIN -->

	 "admin_cleanup_done" => "Die Dateien wurde aktualisiert.",

	 "mission_name_999" => "Du hast kein Glück",
	 "mission_end_999" => "Heute ist nicht dein Tag... die ESCorp stellt dir eine zusätzliche Wasserstoffkapsel zur Verfügung.",

	 "mission_name_1000" => "Zonensäuberung",
	 "mission_desc_1000" => "Gefangener, die ESCorp belohnt dich mit <em>::reward:: Mineralien</em> wenn du diese Zone säuberst <em>[::xmin::][::ymin::]</em> ... <em>[::xmax::][::ymax::]</em>",
	 "mission_end_1000" => "Vielen Dank Gefangener, die Zone wurde gesäubert und die ESCorp hat dir <em>::reward:: Mineralien</em> gutgeschrieben.",

	 "mission_name_1001" => "Befreie einen Gefangenen",
	 "mission_desc_1001" => "Die FURI bietet dir <em>::reward:: Mineralien</em>, wenn du den Gefangenen in <em>[::xmin::,::ymin::]</em> befreist.",
	 "mission_end_1001" => "Bravo, der Gefangene hat beschlossen, sich unserer Organisation anzuschließen. Deinem Raumschiff wurden soeben <em>::reward:: Mineralien</em> gutgeschrieben.",

	 "mission_name_1002" => "Passagiertransport",
	 "mission_desc_1002" => "<p>Bringe <strong>::tname::</strong> nach <em>[::x::,::y::]</em>.</p><p>Die Belohnung für diesen Transport wurde bereits auf deinem Konto verbucht. <strong>::tname::</strong> wird für die Dauer der Reise ein Ersatzraumschiff verwenden.</p>",
	 "mission_end_1002" => "Dein Passagier hat sein Ziel erreicht! Er dankt dir recht herzlich und steigt aus seinem Ersatzraumschiff aus.",

	//<!-- MISSIONS -->
	 "mission_name_0" => "Der Aufnahmetest der ESCorp",
	 "mission_desc_0" => "
		<p>Guten Tag Gefangener ::name::,</p>
		<p>
		Herzlich willkommen bei der ESCorp, der <strong>führenden galaktischen Minenabbaugesellschaft </strong> mit 
		angeschlossenem Gefangenen- arbeitsprogramm.
		Wir haben dein Raumschiff soeben in eine nicht erforschte Zone abgesetzt.
		Als <em>Startposition</em> wurde <em>[0,0]</em> eingetragen.
		</p>
		<p>
		Wir möchten dich daran erinnern, dass dieser Sektor vollständig gesäubert werden muss, bevor du weitere Informationen von uns erhältst.
		Um dir den Arbeitsanfang zu erleichtern, haben wir dir zusätzlich <strong>drei Ersatzraumschiffe</strong> zur Verfügung gestellt.
		Die ESCorp wünscht dir viel Glück, Gefangener. Gib die Hoffnung nicht auf, vielleicht wirst du eines Tages wieder in die menschliche Zivilisation zurückkehren können.
		</p>
	",
	 "mission_end_0" => "
		Gratulation,
		du scheinst das Raumschiff perfekt zu beherrschen!
		<strong>Ab sofort kannst du dich im ganzen Universum frei bewegen.</strong>
	",

	 "mission_name_1" => "Die Bohrlizenz",
	 "mission_desc_1" => "
		<p>Um deine Bohrlizenz und deine erste Bohrkugel zu erhalten, musst du die <strong>3 Akkreditierungs-Karten</strong> einsammeln, die sich in Nähe deiner jetzigen Position befinden.</p>
		<p>Achte darauf die <strong>aktuelle Einsatzzone nicht zu verlassen</strong>. Die Eisenansammlungen werden jeglichen Fluchtversuch verhindern.</p>
	",
	 "mission_end_1" => "
		Herzlichen Glückwunsch,
		du besitzt jetzt die Standard-Bohrkugel, Typ RCD-20.
		Von nun an kannst du auch Eisenansammlungen zerstören.
	",

	 "mission_name_2" => "Eine neue Kolonie",
	 "mission_desc_2" => "
		<p>
		Unsere Wissenschaftler haben einen bewohnbaren Planeten entdeckt, der nicht weit weg von deiner aktuellen 		
		Position ist. Sie haben ihn <em>'Soupaline'</em> benannt.
		</p>
		<p>
		Baue bitte auf Soupaline eine neue Kolonie auf, indem du <strong>alle Sektoren dieses Planeten 
		besuchst</strong>.
		Vorsicht ist bei der oberen Atmosphäre geboten. Sie ist mit Stickstoff gesättigt und verursacht das 
		Erscheinen von <strong>violetten Ansammlungssteinen</strong>. Diese resynthetisieren sich 
		von allein, auch wenn sie davor schon zerstört wurden.
		</p>
	",

	 "mission_end_2" => "
		<p>Herzlichen Glückwunsch, Soupaline wurde unter unsere Kontrolle gebracht. Wir haben dich soeben 
		mit <strong>440 Mineralien</strong> beliefert.</p>
		<p>Erkunde auch die anderen Planeten. Die ESCorp wird sich bei dir erkenntlich zeigen, wenn du ihr 
		entscheidende Informationen zu den Planeten dieses Systems lieferst.</p>
	",

	 "mission_name_3" => "Hilferuf",
	 "mission_desc_3" => "Dein Raumschiff hat einen <strong>Hilferuf aus dem Sektor <em>[4][-4]</em></strong> empfangen. Die Codierung der Nachricht lässt darauf schließen, dass es sich um ein anderes Gefangenenraumschiff handelt.",
	 "mission_end_3" => "
		<p>Danke Kollege, du hast was bei mir gut. Ich heiße <strong>Douglas</strong>. Ich bin vor gut einem Jahrhundert von der ESCorp nach <strong>Samosa</strong> geschickt worden. Der Planet befindet sich ein paar Lichtjahre von hier entfernt.</p>
		<p>Jetzt bin ich allerdings zu alt, als dass ich noch Hoffnung hätte, den Weg zur Erde wiederzufinden. Erlaube mir, mich dir anzuschließen. Ich habe noch <strong>100 Mineralien</strong> übrig, du kannst sie haben.</p>
	",

	 "mission_name_4" => "Lycans, der Rote",
	 "mission_desc_4" => "
		<p>Wir haben eine Explosion in der Atmosphäre von <em>Lycans</em> entdeckt. Es sieht so aus, als ob ein nicht-menschliches Raumschiff vor kurzem auf seiner Oberfläche zerschellt ist. Die ESCorp Laboratorien sind sehr daran interessiert, einen Teil der Wracktrümmer zu bergen.</p>
		<p>Zufälligerweise befindest du dich nur wenige Sektoren von <em>Lycans</em> entfernt. Deine Mission ist einfach. Allerdings solltest du die starke vulkanische Aktivität des Planeten nicht unterschätzen: Hilf uns die <strong>7 entdeckten Trümmerteile zu bergen</strong>. Ihre Positionen wurden auf deiner Karte eingetragen. Als Belohnung werden wir dir eine permanente Raumschiffvergrößerung geben.</p>
	",
	 "mission_end_4" => "Gut gemacht Gefangener ::name::. Dank deiner Hilfe werden die ESCorp Laboratorien ein paar wertvolle Informationen auswerten können. Das <strong>Programm zur Raumschiffvergrößerung </strong> wurde wie versprochen in der Nähe deiner Startposition abgelegt <em>[-1][0]</em>.",

	 "mission_name_5" => "Im letzten Atemzug...",
	 "mission_desc_5" => "",
	 "mission_end_5" => "Der Herzschlag in Douglas' Raumschiff wird schwächer und schwächer: \"Ich kann nicht mehr mein Junge. Ich glaube, dass ich dir nicht mehr lange folgen kann. Ich schenke dir aber <strong>mein Raumschiff</strong>. Als Position wird [-399][-76] angezeigt. Ja, ich bin schon seit langem unterwegs... Danke für deine Hilfe und vielen Dank dafür, dass du mir in dieser kalten Leere ein wenig menschliche Wärme gespendet hast. Hier draußen ist es etwas zu groß und zu kalt für mich. Mach's gut.\"",

	 "mission_name_6" => "Seltsame Symbole.",
	 "mission_desc_6" => "",
	 "mission_end_6" => "Kurz bevor du die Oberfläche <em>Tiboons</em> verlässt, entdeckst du auf den Dünen ein paar Steinhaufen, die auf höchst seltsame Weise angeordnet sind und Symbole darzustellen scheinen. Es könnte sich um Zeichen eines intelligenten Wesens handeln.",

	 "mission_name_7" => "Gibt es Leben auf Tiboon?",
	 "mission_desc_7" => "Finde den Urheber der seltsamen Zeichen, die sich auf den <em>tiboonischen</em> Dünen abzeichnen. Es ist gut möglich, dass er in der Lage ist, dir mehr Informationen zu diesem Teil des Weltraums zu geben.",
	 "mission_end_7" => "Du hast mit einem fremden Lebewesen Bekanntschaft gemacht. Es spricht zwar nicht deine Sprache, aber es scheint dennoch in deinem Raumschiff mitfliegen zu wollen. Vielleicht kannst du während der Reise etwas mehr über es herausfinden...",

	 "mission_name_8" => "Salmeen",
	 "mission_desc_8" => "",
	 "mission_end_8" => "Nach mehreren Wochen beginnst du den Tiboon-Bewohner allmählich zu verstehen. Er verrät dir, dass er Salmeen heißt. Allerdings verstehst du nicht, was er auf Tiboon zu suchen hatte. Salmeen wiederum scheint sehr an deiner Reise interessiert zu sein. Seine Ortskenntnisse könnten sich für dich noch als nützlich erweisen... Als Dankeschön dafür, dass du ihn mitgenommen hast, bietet er dir <strong>200 Mineralien</strong> an.",

	 "mission_name_9" => "Gefahr: Balixt",
	 "mission_desc_9" => "",
	 "mission_end_9" => "Mit forschreitender Reise wird Salmeen zusehends nervöser und ängstlicher. Er benutzt deine holographische Karte, um dich auf einen Planeten aufmerksam zu machen, den er für höchst gefährlich hält. Der Name des Planeten lautet <em>Balixt [-9][-39]</em>. Er scheint von einer außerirdischen Rasse kontrolliert zu sein. Laut Salmeen handelt es sich dabei um ein kriegslüsternes Volk, welches allerdings bestimmt ein paar nützliche Informationen oder Artefakte besitzt, die dir behilflich sein könnten.",

	 "mission_name_10" => "Auf dem Weg nach Balixt",
	 "mission_desc_10" => "In der Gegend um den Sektor <em>[-9][-44]</em> findest du Spuren einer außerirdischen Zivilisation. Dies ist eine unschätzbare Chance einen neuen Bezugspunkt im Universum zu bekommen und so den Weg zur Erde wiederzufinden.",
	 "mission_end_10" => "Du bist gerade dabei dich Balixt zu nähern. Die Planetenumgebung scheint nur so von<strong>Reduktrinen</strong> zu wimmeln. Es handelt sich dabei um kleine Drohnen, die an bestimmten Ansammlungssteinen angedockt haben. Achte darauf, nicht von ihren Strahlen getroffen zu werden, sonst verkleinert sich dein Raumschiff bis zum Ende deiner Mission.",

	 "mission_name_11" => "Invasion",
	 "mission_desc_11" => "
		<p>Die <strong>Reduktrinen</strong> erschweren das Vorankommen in diesem Sektor erheblich. Die offensichtliche Feindseligkeit der Balixtiner lässt uns keine Wahl: Du musst hart und rücksichtslos zuschlagen, um dieses Volk für die ESCorp zu unterwerfen.</p>
		<p>Wir verlassen uns auf dich für diesen Einsatz. Solltest du die Mission erfolgreich abschließen, wird sich die ESCorp offiziell für deine Begnadigung einsetzen. Deine Gefängnisstrafe würde daraufhin aufgehoben und du würdest per Photo-Transit zur Erde zurückgesendet.</p>",
	 "mission_end_11" => "
		<p>Herzlichen Glückwunsch. Du hast deine Gegner triumphierend besiegt. Der Direktor der ESCorp höchstpersönlich spricht dir für dieses Bravourstück seinen Dank aus. Leider ist es uns trotz Einschaltung mehrerer Rechtsanwälte nicht gelungen dir einen Photo-Transit zur Erde zu ermöglichen.</p>
		<p>Du wirst deine Strafe wohl leider absitzen müssen. Als Entschädigung haben wir dir ein <strong>neues Ersatzraumschiff</strong> zur Verfügung gestellt. Es wird bei schwierigeren Bohreinsätzen sehr nützen.</p>
	",

	 "mission_name_12" => "Eine verlassene Rakete",
	 "mission_desc_12" => "Wir haben ein verlassenes <strong>Raketenwrack</strong> im Sektor <em>[-1][-2]</em> entdeckt. Wenn du das Wrack birgst, könnten wir das Schema seiner molekularen Struktur kopieren und in dein Raumschiff einbauen. Das könnte deine Gesteinsabbauproduktivität erheblich verbessern.",
	 "mission_end_12" => "Herzlichen Glückwunsch. Die von dir geborgene Rakete enthält ausreichend Informationen, sodass die Synthese-Vorrichtung deines Raumschiffs sie nachbauen kann. Ab sofort kannst du eine Rakete verschießen, indem du die 'Leertaste' drückst. Ersatzraketen findest du bei Händlern oder in speziellen Ansammlungssteinen. Außerdem erhöht sich mit jedem weiteren gefundenen Raketenwrack die maximale Anzahl deiner Raketen.",

	 "mission_name_13" => "Ein neuer Antrieb",
	 "mission_desc_13" => "Der in deinem Raumschiff werksmäßig eingebaute Antrieb erlaubt dir pro Zug nur einen Sektor zu durchqueren. Wir haben Informationen erhalten, dass sich zur Zeit ein zonkerianischer Händler im Sektor <em>[-2][3]</em> aufhält. Er spricht leider nicht unsere Sprache, versuche dennoch mit ihm Kontakt aufzunehmen. Vielleicht bekommst du von ihm ein leistungsfähigeres Triebwerk.",
	 "mission_end_13" => "Herzlichen Glückwunsch. Du kannst nun mit einer Wasserstoffkapsel bis zu 2 Sektoren überqueren. Statte auch den anderen Weltraumhändlern einen Besuch ab. Ihre Positionen werden ab sofort auf deiner Karte angezeigt.",

	 "mission_name_14" => "Nichts kann die AR-57 aufhalten",
	 "mission_desc_14" => "Die CHMK-Forschungsabteilung würde gerne ein paar Gesteinsproben der Planeten <em>Lycans[3][16]</em> und <em>Spignysos[-39][-9]</em> untersuchen. Wenn du uns jeweils eine kleine Probe von beiden Planeten bringst, erlaubt dir die ESCorp, ihre neue <strong>Explosive Rakete AR-57</strong> vorab zu testen.",
	 "mission_end_14" => "Herzlichen Glückwunsch. Der vorläufige Bauplan der AR-57 wurde auf dein Raumschiff geladen. Die auf Lycans und Spignysos eingesammelten Steine erlauben dir von nun an noch zerstörerische Raketen herzustellen.",

	 "mission_name_15" => "Der Genemill",
	 "mission_desc_15" => "Ein wichtigter Antriebsprototyp wurde vor über 50 Jahren von der Armee in Sektor <em>[11][-1]</em> verloren. Der Genemill ist in der Lage so viel Energie zu erzeugen, dass er imstande ist einen ganzen Planeten damit zu versogen. Wir würden ihn gerne wiederfinden, um seine Funktionsweise studieren zu können.",
	 "mission_end_15" => "Ausgezeichnet Gefangener ::name::! Wir haben Genemill soeben erhalten. Eine eingehende Untersuchung wird uns zweifelsohne in die Lage versetzen, dir in Zukunft ein paar Raumschiffverbesserungen anbieten zu können. ",

	 "mission_name_16" => "Sternenstaub",
	 "mission_desc_16" => "
		<p>Einer zonkerianischen Legende zufolge lebte einst ein <strong>gigantischer interstellarer Blob</strong> in dieser Galaxie. Er war immens groß und seine Bewegungen im Weltall verursachten richtige Sternenfinsternisse. Sein Wachstum war so riesig, dass ihm das Asteroplankton irgendwann nicht mehr genügte. Der Blob fing daraufhin an, die ihn umgebenden Planeten zu verschlingen, was eine riesige Panik in der Galaxie verursachte.</p>
		<p>Die Folge war, dass er von den zur der damaligen Zeit herrschenden prä-kemilianischen Rassen gejagt und zerstört wurde. Sein Metabolismus wurde durch die Injektion einer Substanz aus dem Gleichgewicht gebracht und sein Struktur begann sich daraufhin kontinuierlich zu zersetzen. <em>Sieben sternenförmige Organe</em> sind von seiner Auslöschung noch übrig geblieben. Sie treiben aktuell im Weltraum umher. Die Legende besagt, dass derjenige, dem es gelingt, sie alle zu vereinen, in der Lage sei, den Kern des Universums zu beeinflussen...</p>
	",
	 "mission_end_16" => "Herzlichen Glückwunsch. Leider scheinen die Kräfte der Sterne im Laufe der Jahre stark nachgelassen zu haben. Wie durch ein Wunder haben sie dein Raumschiff über seine Grenzen hinaus gebracht und es physisch erweitert. Ihre Kräfte scheinen völlig aufgebraucht zu sein, zumindest vorerst...",

	 "mission_name_17" => "Das zonkerianische Medaillon",
	 "mission_desc_17" => "",
	 "mission_end_17" => "Du besitzt nun alle drei Teile des zonkerianischen Medaillons! Als du es zusammensetzt, breitet sich ein gedämpftes Licht in deinem Raumschiff aus. Dein Raumschiff scheint schneller und stabiler geworden zu sein.",

	 "mission_name_18" => "Rückgabe der drei Ersatzraumschiffe",
	 "mission_desc_18" => "",
	 "mission_end_18" => "Deine Lehrzeit ist nun vorbei Gefangener ::name::. <strong>Deine drei Ersatzraumschiffe</strong> wurden einem anderen Gefangenen gegeben. Du scheinst ein guter Minenarbeiter zu sein. Wenn du weiterhin so hart arbeitest, wirst du sicherlich bald vorzeitig entlassen. Viel Glück !",

	 "mission_name_19" => "Asteroidenfelder",
	 "mission_desc_19" => "",
	 "mission_end_19" => "Dein <strong>Radar</strong> wurde beim Durchfliegen eines Asteroidenfeldes beschädigt. Such den nächstgelegenen Händler auf und lass es reparieren!",

	 "mission_name_20" => "Das Ambro-X",
	 "mission_desc_20" => "",
	 "mission_end_20" => "Salmeen scheint von der Oberfläche auf <em>Moltear</em> fasziniert zu sein. Seit Anfang der Woche hat er den Reliefscanner nicht mehr aus den Augen gelassen. Mit seinem 'Finger' deutet er auf eine Stelle in einer zonkerianischer Ruine. Er sagt, dass sie eine Gaskapsel enthielte, die <strong>Ambro-X</strong> genannt würde. Die Einspritzung dieses Gases in die externen Ionisationskreisläufe deines Radars könnte dessen Reichweite erheblich verbessern.",

	 "mission_name_21" => "Bohrkugel: OX-Soldat",
	 "mission_desc_21" => "
		<p>Es gibt gute Neuigkeiten Gefangener ::name::. Unsere Forschungsabteilung hat ein neues Material entdeckt, das es ermöglicht, die atomaren Strukturen der in deinem Sektor vorhandenen parasitären Moleküle zu zerstören.</p>
		<p>Begib dich nach <em>Moltear</em>, um ein wenig Material für die Synthetisierung deiner neuen Bohrkugel einzusammeln!</p>
	",
	 "mission_end_21" => "
		<p>Der OX-Soldat gehört jetzt dir!. Die Moleküle werden bei der geringsten Berührung mit ihm explodieren. Das wird dein Vorankommen wesentlich erleichtern.</p>
		<p>Herzlichen Glückwunsch ::name::.</p>
	",

	 "mission_name_22" => "Bohrkugel: OX-Delta ",
	 "mission_desc_22" => "
		<p>Es gibt schlechte Neuigkeiten, Gefangener ::name::: Wir haben eine explosive Bohrkugel überarbeitet. Sie ist doppelt so stark wie deine aktuelle Bohrkugel. Unglücklicherweise wurde sie aus Versehen in einem weit entfernten Sektor abgelegt: <em>[-532][123]</em>.</p>
		<p>Diese Position befindet sich außerhalb des Karbonisgürtels. Wie du bereits weißt, ist es <strong>KEINEM Gefangenem gestattet, den Asteroidengürtel zu verlassen</strong>. Vergiss die Kugel und mach mit deiner normalen Arbeit im Sektor weiter.</p>",
	 "mission_end_22" => "Nach einer langen Reise gelangst du endlich in den Besitz der OX-Delta Bohrkugel. Sie ermöglicht dir selbst stärkste Ansammlungssteine zu zerstören! Allerdings ist auch die OX-Delta nicht die stärkste Kugel im zonkerianischen System... Bist du imstande die ultimative Bohrkugel zu finden?",

	 "mission_name_23" => "Unbekannter Prototyp",
	 "mission_desc_23" => "Guten Tag Kamerad ::name::. Den Truppen unserer stuklinischen Alliierten ist es gelungen einen Konvoi der ESCorp, der südöstlich von deiner aktuellen Position unterwegs war, zu zerstören. Es heißt, dass dieser Konvoi einen <strong>äußerst wertvollen Prototyp</strong> geladen hatte. Aus ungeklärten Gründen haben wir den Kontakt zu unserer Mannschaft verloren, als diese gerade dabei war das Mutterschiff zu stürmen. Fünf Stunden später haben unsere Messinstrumente eine Zerstörungswelle von mehreren Tausend Dhz registriert. Laut unseren Berechnungne müsste das Epizentrum mehrere Hunderte Sektoren von hier entfernt sein, genauer gesagt in <em>[450][826]</em>. Wir bitten dich dem Ganzen nachzugehen. Wir müssen unbedingt wissen, was es mit dieser streng geheimen Ladung auf sich hatte.",
	 "mission_end_23" => "Du bist soeben in den Besitz einer unbekannten Bohrkugel gelangt. Auf ihrer Außenhülle ist folgendes graviert: \"AR-SRX Asphalt\".",

	 "mission_name_24" => "Asteroidenfelder",
	 "mission_desc_24" => "",
	 "mission_end_24" => "Dein <strong>Radar</strong> wurde beim Durchfliegen eines Asteroidenfeldes beschädigt. Such den nächstgelegenen Händler auf und lass es reparieren!",

	 "mission_name_25" => "Asteroidenfelder",
	 "mission_desc_25" => "",
	 "mission_end_25" => "Dein <strong>Radar</strong> wurde beim Durchfliegen eines Asteroidenfeldes beschädigt. Such den nächstgelegenen Händler auf und lass es reparieren!",

	 "mission_name_26" => "Asteroidenfelder",
	 "mission_desc_26" => "",
	 "mission_end_26" => "Dein <strong>Radar</strong> wurde beim Durchfliegen eines Asteroidenfeldes beschädigt. Such den nächstgelegenen Händler auf und lass es reparieren!",

	 "mission_name_27" => "Die MAS-Z und die Antimaterie",
	 "mission_desc_27" => "Die ESCorp hat soeben den größten je gebauten Antimaterie-Reaktor in Betrieb genommen. Jeder Minenarbeiter, der uns <strong>4 Antimaterie-Kerne</strong> liefert, bekommt ein permanentes Raketenprogramm-Update, welches ihm Zugriff auf die <strong>MAS-Z-Rakete</strong> gibt. Mit diesem Modell bist du imstande jede Art von Ansammlung zu zerstören...",
	 "mission_end_27" => "Vielen Dank ::name::. Die Bauanleitung für das Raketenmodell MAS-Z wurde soeben auf dein Raumschiff gespielt. Es gibt ab sofort keinen Ansammlungsstein, den du nicht zerstören könntest.",
	 "vig27" => "masz",

	 "mission_name_28" => "Der Karbonisgürtel",
	 "mission_desc_28" => "Gefangener ::name::: Deine Reiseroute hat dich in die Nähe des Karbonisgürtels geführt. Jenseits dieser Zone bist du außer Rechweite der ESCorp-Radare. <strong>Es ist ausdrücklich verboten diese Zone zu verlassen.</strong> Fliege bitte wieder in Richtung <em>[0][0]</em>. Solltest du diese Anweisung missachten, wird die ESCorp dich zum <strong>\"interstellaren Flüchtling\"</strong> erklären und jede weitere Rohstofflieferung für dein Raumschiff auf ein Minimum reduzieren.",
	 "mission_end_28" => "<p>Du.. h..ast..so.eb.en den A..te.iden.gü.t.e.l ver... .... l.a..snn. .. . ... Das is.. e.in un.z.u.l.ssi.ger Fl.ucht.. .. ver..s.. .. uch. Re..our.cen.stopp! Die E.Corp.. ... nie... .</p><p><strong>Die ESCorp hatte anscheinend noch genügend Zeit dein Extensionsprogramm zu zerstören, bevor der Kontakt verloren ging.</strong></p>",
	 "vig28" => "asterobelt",

	 "mission_name_29" => "Salmeen, der Bastler - Teil 1",
	 "mission_desc_29" => "Nachdem Salmeen die Struktur deines Raumschiffs etwas genauer untersucht hat, erklärt er dir, dass du mit Hilfe einer kleinen Modifikation imstande wärst, <strong>in die Atmossphäre eines Planeten</strong> einzudringen. Er könne diese Modifikation selbst durchführen, wenn du ihm ein paar Teile zur Verfügung stellst. Diese Teile könntest du höchstwahrscheinlich in den Raumschiffwracks finden, die sich östlich von deiner Startposition befinden. Das erste Wrack befindet sich im Sektor <em>[44][-5]</em>.",
	 "mission_end_29" => "Mittels der in den Wracks gefundenen Teile konnte Salmeen die äußere Panzerung deines Raumschiffs verbessern und ein <strong>Atmosphärentriebwerk</strong> herstellen. Da du nun in Planetenatmosphären eindringen kannst, stehen ausgedehnten Erkundungen nichts mehr im Wege. Doch aufgepasst! Jeder Atmosphärenbesuch kostet dich eine Wasserstoffkapsel. Denke daran, ins Weltall zurückzukehren, bevor dir der Treibstoff ausgeht!",
	 "vig29" => "salmeen_mecano",

	 "mission_name_30" => "Salmeen, der Bastler - Teil 2",
	 "mission_desc_30" => "<p>Da du jetzt in die Atmosphäre von Planeten fliegen kannst, brauchst du eine technische Lösung, um auf ihnen landen zu können. Salmeen kann ein Paar Landestützen bauen, indem er <strong>ein ausgemustertes Raumschiff zerlegt, das einem Händler in der Nähe gehört</strong>. Das kostet dich <strong>400 Mineralien</strong>, aber die Mühe lohnt sich.</p><p>Wenn du bereit bist, diese Modifikation vorzunehmen, suche den Händler westlich von Soupaline in <em>[-12][-1]</em> auf.</p>",
	 "mission_end_30" => "Durch die Zerlegung eines ausgemusterten Raumschiffs beim Händler ist es Salmeen gelungen, ein Paar <strong>Landestützen</strong> an dein Raumschiff zu befestigen. Vertritt dir mal die Beine auf Soupaline! Pass jedoch beim Landeanflug auf. Suche dir eine ebene Stelle aus und vermeide abrupte Bewegungen!",
	 "vig30" => "salmeen_mecano2",

	 "mission_name_31" => "Der Weltraumanzug",
	 "mission_desc_31" => "Gefangener ::name::, wir haben eine nicht autorisierte Modifikation an deinem Raumschiff entdeckt. Die ESCorp wird jedoch keine Sanktionen gegen dich verhängen, denn unsere Direktoren haben beschlossen eine <strong>Abteilung für oberirdische Minenarbeiten</strong> aufzubauen. Im Moment kannst du dein Raumschiff außer auf Soupaline, dessen Atmossphäre erdähnlich ist, nicht verlassen. Die ESCorp bietet dir jedoch exklusiv die Möglichkeit ihren brandneuen Weltraumanzug DCC-EXT zu testen. Du kannst dich mit ihm auf jedem Planeten frei bewegen. Um deinen Anzug zu erhalten, musst du nur unseren Agenten in <em>[76][-20]</em> aufsuchen.",
	 "mission_end_31" => "Herzlichen Glückwunsch Gefangener ::name::, du hast die richtige Entscheidung getroffen. Ab sofort bist du Mitglied der 'Abteilung für oberirdische Minenarbeiten'. Hier sind <strong>400 Mineralien</strong> als Willkommensbonus, um die Kosten deiner Ausrüstung auszugleichen.",
	 "vig31" => "combi",

	 "mission_name_32" => "Gregunes Raumanzug",
	 "mission_desc_32" => "Salmeen erzählt dir von seinem Cousin Gregune, der auf Soupaline in <em>[-7][2]</em> leben würde. Gregune ist ein alter Söldner, der eine wilde Vergangenheit als Pirat hinter sich hat. Inzwischen ist er jedoch in den Ruhestand gegangen und verbringt seine letzten Tage in einer kleinen Zelle auf <em>Soupaline</em>. Salmeen glaubt, dass Gregune noch in Besitz von mehreren <strong>Weltraumanzügen</strong> ist. Vielleicht ist ja auch einer für Menschen dabei?",
	 "mission_end_32" => "Dank Gregunes Raumanzug bist du ab sofort in der Lage dein Raumschiff auf jeden beliebigen Planeten zu verlassen!",
	 "vig32" => "combi_gregune",

	 "mission_name_33" => "Lebenszeichen",
	 "mission_desc_33" => "Seitdem du den Karbonisgürtel verlassen hast, hast du von der ESCorp keine Neuigkeiten mehr erhalten. Als du heute morgen allerdings aufgewacht bist, hast du ein Grußsignal auf deinem Bildschirm entdeckt. Als Ursprung wurde der Sektor <em>[67][153]</em> festgestellt. Handelt es sich womöglich um eine Falle?",
	 "mission_end_33" => "Guten Tag Gefangener, ich heiße <strong>Kefrid Shelfis</strong> und bin ich Anführer der <strong>FURI</strong> (Foundation for the Unification in a Rational way of the Infinite). Unsere Gruppe kämpft gegen eine weitere Expansion der menschlichen Rasse im Weltall. Wir verurteilen die hegemonialen Bestrebungen der ESCorp und aller meschlichen Unternehmungen, die sich die rücksichtslose Ausbeutung unserer Galaxie zum Ziel gesetzt haben. Herzlich willkommen!",
	 "vig33" => "space_call",

	 "mission_name_34" => "Die FURI",
	 "mission_desc_34" => "Kamerad ::name::, wenn du dich unserer Gruppe anschließen und aktiv gegen die ESCorp kämpfen möchtest, kontaktiere bitte unser Missionsbüro. Es befindet sich auf <em>Nalikors</em> im Sektor <em>[64][154]</em>.",
	 "mission_end_34" => "Danke dir. Wir hoffen, dass wir mit deiner wertvollen Hilfe das zonkerianische System schon bald vom Joch der ESCorp befreien können.",
	 "vig34" => "join_furi",

	 "mission_name_35" => "Der Kampf",
	 "mission_desc_35" => "Gefangener ::name::, wie du bereits weißt, stört eine extremistische außerirdische Splittergruppe unseren Interessen in diesem Sektor. Wir hoffen bei ihrer Bekämpfung auf dich zählen zu können. Zu diesem Zweck haben wir dir soeben 400 Mineralien geliefert. Für jedes enttarnte Mitglied dieser aufrührerischen Organisation erhältst du weitere 100 Mineralien als Zusatzbelohnung.",
	 "mission_end_35" => "",
	 "vig35" => "lutte",


	 "mission_name_36" => "Spionage",
	 "mission_desc_36" => "Wir konnten die Position des Planeten <em>Nalikors</em> bestimmen, auf dem sich der harte Kern der FURI-Rebellen versteckt hält. Um ihre Organisationsstruktur besser verstehen zu können, bräuchten wir nun ein paar Luftaufnahmen von <em>Nalikors</em>. Die Koordinate lautet: <em>[64][154]</em>. Die <strong>ESCorp autorisiert dich für diese Mission den Karbonisgürtel</strong> zu verlassen. Wenn du uns ein paar brauchbare Bilder sendest, werden wir dich mit 1500 Mineralien belohnen.",
	 "mission_end_36" => "Vielen Dank ::name::. Wir haben dir soeben <strong> 1500 Mineralien</strong> gegeben. Die ESCorp hat vollstes Vertrauen in dich, deswegen wurden die Bewegungsbeschränkungen für dich aufgehoben. Du darfst ab sofort reisen, wohin du möchtest, ohne dabei eine Bestrafung fürchten zu müssen.",
	 "vig36" => "espi",


	 "mission_name_37" => "Einhundert !",
	 "mission_desc_37" => "Guten Tag Gefangener ::name::, die ESCorp möchte dir für deine hundertste erfolgreich absolvierte Bohrungsmission danken. Als Zeichen unserer Dankbarkeit haben wir eine neue Raumschifferweiterung an deinen Startpunkt geliefert. Die ESCorp bedankt sich recht herzlich für deine treuen Dienste. Mach weiter so und einem vorzeitigen Straferlass steht nichts mehr im Wege.",
	 "mission_end_37" => "Die Raumschifferweiterung ist jetzt in deinem Besitz. Zögere nicht dich mit den ESCorp-Technikern in Verbindung zu setzen, solltest du Probleme beim Einbau oder beim Betrieb der Erweiterung haben.",
	 "vig37" => "100m",

	 "mission_name_38" => "Der Rosa Kristall !",
	 "mission_desc_38" => "Guten Tag Gefangener ::name::, die CHMK-Forschungsstelle hat vor kurzem einen sehr seltenen Kristall entdeckt. Seine Sprengkraft ist <strong>doppelt so stark wie die der AR-57</strong>. Eine simple Modifikation deiner aktuellen Raketensynthesemaschine dürfte genügen und du wärst imstande ganze Sektoren mit nur ein paar Schüssen zu säubern. Für die Synthese dieser Wunderrakete bräuchten wir 5 rosa Kristalle. Unsere erste Probe stammt aus dem Sektor <em>[310][-50]</em> Du wirst in der Gegend sicherlich noch mehr finden...",
	 "mission_end_38" => "Herzlichen Glückwunsch Gefangner ::name::! Der Bauplan für die AR-SRX-Rakete wurden soeben auf dein Raumschiff geladen.",
	 "vig38" => "rose",

	 "mission_name_39" => "Der syntrogenetische Beschleuniger",
	 "mission_desc_39" => "<p>Guten Tag Kamerad ::name::. Ein paar Mitglieder der karbonitischen Diaspora auf Nalikors haben uns erzählt, dass ihr Volk schon seit langem die <strong>Synthese von Mineralien</strong> beherrschen würde. Wenn wir an diese Informationen kämen, könnten wir vielleicht einige Mineralien erzeugen...</p><p>Wir haben dir soeben die Positionen der 8 Asteroiden des Karbonisgürtels übermittelt. Versuche so viele Informationen wie möglich zu sammeln, indem du alle 8 Asteroiden besuchst.</p>",
	 "mission_end_39" => "Wir haben endlich alle Dokumente! Kehre so schnell wie möglich nach <em>Nalikors</em> zurück, um dir deine Belohnung abzuholen !",
	 "vig39" => "syntro",

	 "mission_name_40" => "Holovan, Land des Friedens",
	 "mission_desc_40" => "<p>Guten Tag Kamerad ::name::, wir möchten dir eine Reise nach <em>Holovan</em> anbieten. Der Planet befindet sich im Sektor <em>[-150][111]</em>. Er beheimatet die älteste Zivilisation in diesem System: <strong>Die Kemilianer</strong>.</p><p> Von ihrer Zivilisation ist leider nicht mehr viel übrig geblieben, aber wir würden gerne den Wortführer der Kemilianer kennenlernen, um ihn für unsere Sache zu gewinnen. Überfliege mit deinem Raumschiff den Planeten. Wir kümmern uns im Anschluss daran um die Bilderauswertung. <strong>Du musst 100% der Oberfläche abfliegen</strong>. Viel Glück Kamerad !</p>",
	 "mission_end_40" => "Wir haben ihn gefunden! Er befindet sich in <em>[-148][108]</em>!",
	 "vig40" => "holo_peace",

	 "mission_name_41" => "Khorlan : Salmeens Planet",
	 "mission_desc_41" => "Salmeen hat es mit Hilfe des Bordcomputers endlich geschafft seinen Heimatplaneten ausfindig zu machen: <em>Khorlan</em>. Er scheint sich nordöstlich von deiner Startposition zu befinden. Salmeen schätzt seine Entfernung auf etwas <strong>über 150 Sektoren</strong>, es handelt sich also um eine längere Reise. Er verspricht dir, dass sich seine Kinder (237 in der Zahl) bei dir erkenntlich zeigen werden, wenn du ihn nach Hause fliegst.",
	 "mission_end_41" => "Salmeens Haut fängt beim Anblick der weiten Wiesen Khorlans vor Vorfreude zu glühen an. Er ist ganz offensichtlich seit Jahren nicht mehr heimgekehrt. Nach einem mehrtägigen Erholungsaufenthalt auf Khorlan, bekommst du von seinen Kindern ein neues Ersatzraumschiff geschenkt. Salmeen überlässt dir obendrauf noch <strong>1000 Mineralien</strong>. Aber jetzt ist es wieder Zeit aufzubrechen!",
	 "vig41" => "khor_salmeen",

	 "mission_name_42" => "Der Raumfusionator",
	 "mission_desc_42" => "Guten Tag Gefangener ::name::. Wir haben extra für dein Raumschiff einen Prototypen gebaut, einen <strong>Lithium-Raumfusionator</strong>. Die Testabteilung der CHMK-Forschungszelle würde ihn gerne testen und hat dich als Testperson auserkoren. Theoretisch müsstest du mit diesem System jederzeit imstande sein, dein Raumschiff zurück an die Startposition zu beamen. In der Praxis sind wir uns allerdings nicht sicher, ob wir die nötige räumliche und zeitliche Stabilität gewährleisten können, die benötigt wird, um dich nach dem Beamen wieder zusammenzusetzen. Um den Prototypen auszuprobieren, musst du Doktor Sactus auf Grimorn aufsuchen. Die Koordinaten lauten: <em>[83][-123]</em>.",
	 "mission_end_42" => "Der <strong>Raumfusionator</strong> ist ab sofort in deinem Besitz. Um zum Sektor <em>[0][0]</em> zurückzukehren, musst du in deinem Interface auf die Pfeiltaste 'Zurück' drücken.",
	 "vig42" => "retrofuser",

	 "mission_name_43" => "Karbonis' Gedächtnis",
	 "mission_desc_43" => "",
	 "mission_end_43" => "Herzlichen Glückwunsch! Deine Tafelsammlung ist nun vollständig. Du machst dich an die Entzifferung der Schrift und verstehst bald, dass es sich um eine Anleitung für ein absolut innovatives Navigationssystem handelt. Allerdings wird dir schnell klar, dass du das allein nicht bauen kannst. Du brauchst einen <strong>kompetenten Ingenieur</strong>, der in der Lage ist, diesen Plan zu verstehen.",
	 "vig43" => "mem_karbonis",

	 "mission_name_44" => "Der Ingenieur",
	 "mission_desc_44" => "Finde im Universum einen Archenieur, der imstande ist, diese karbonitischen Glyphen zu lesen.",
	 "mission_end_44" => "Das Karbonis Navigationssystem gehört dir! Die Reichweite deines Radars hat sich erheblich vergrößert!",
	 "vig44" => "mem_karbonis",

	 "mission_name_45" => "Die Wächter von Cilorile",
	 "mission_desc_45" => "Pass auf dich auf Gefangener ::name::! Ich bin Colonel Pleriot und für die terrestrische Bomberstaffel der Föderation verantwortlich. Um unsere Experimente weiter auszubauen, brauchen unsere Wissenschaftler eine seltene explosive Substanz: Das Kuakan. Wir haben einen außerordentlich hohen Anteil dieses Minerals in der Atmosphäre des Planetens <em>Cilorile[78][-23]</em> entdeckt. Hilf uns bitte das gesamte Kuakanvorkommen in der Atmosphäre dieses Planetens abzubauen, indem du <strong>100%</strong> seiner Oberfläche überfliegst. Wenn du erfolgreich bist, wird dich die Armee entsprechend belohnen!",
	 "mission_end_45" => "Herzlichen Glückwunsch Gefangener ::name::, wir haben dir das Synthetisierungsprogramm für unser neues Minenmodell FORA 7R-Z auf deinen Raumschiffcomputer geladen. Die Mine wird automatisch an eine Gesteinsansammlung angebracht, sobald du eine neue Bohrungszone betrittst. ",
	 "vig45" => "mines",


	 "mission_name_48" => "Eine Loyalitätsprüfung",
	 "mission_desc_48" => "<p>Guten Tag Gefangener ::name::. Du warst bisher ein sehr wertvolles Mitglied der ESCorp, aber dein nächster Auftrag ist ein sehr gefährlicher. Um sicherzugehen, dass du der Richtige dafür bist, bitten wir dich, insgesamt 150 Zonensäuberungen zu erreichen, um deine unendliche Loyalität gegenüber der ESCorp zu beweisen. Wir melden uns, wenn dir das gelingt.</p>",
	 "mission_end_48" => "<p>Glückwunsch, Gefangener. Halte dich bereit für eine Prioritätsnachricht von unserem Leiter der Spezialoperationen, General Durand</p>",

	 "mission_name_49" => "Ein Beweis des Mutes",
	 "mission_desc_49" => "<p>Guten Tag Kamerad ::name::. Du warst bisher ein wesentliches Element der Sache der FURI, aber dein nächster Auftrag ist ein sehr gefährlicher. Um sicherzugehen, dass du der Richtige dafür bist, bitten wir dich, insgesamt 150 Gefangenenbefreiungen zu erreichen, um deinen unendlichen Mut bei der Förderung unseres Kampfes zu beweisen. Wir melden uns, wenn dir das gelingt.</p>",
	 "mission_end_49" => "<p>Gut gemacht, Kamerad! Unser Anführer möchte direkt mit dir über deinen neuen Auftrag sprechen.</p>",

	 "mission_name_50" => "Der richtige Mann am falschen Ort",
	 "mission_desc_50" => "<p>Guten Tag Gefangener ::name::. Hier spricht General Durand von der Abteilung für Spezialoperationen der ESCorp. Ich fasse mich kurz: Dein nächster Auftrag ist es, tief verdeckt zu ermitteln, für uns den Reihen der FURI beizutreten und ihr Vertrauen zu gewinnen. Wir liefern dir eine Tarnlegende für deinen Ausschluss aus der ESCorp, und nur ich werde die Wahrheit kennen. Wenn du diesen Auftrag annimmst, begib dich nach <em>[62][146]</em> und gib das Signal, sobald du dort bist. Ich werde dann deinen „Verrat“ öffentlich inszenieren.</p>",
	 "mission_end_50" => "<p>Deine Undercover-Mission beginnt jetzt. Ich konnte dafür sorgen, dass du deine Erweiterungssoftware behalten darfst, aber das ist die einzige Unterstützung, die du bekommst. Ich melde mich wieder, wenn ich der Ansicht bin, dass du das Vertrauen der FURI-Führung gewonnen hast.</p>",

	 "mission_name_51" => "Hinter feindlichen Linien",
	 "mission_desc_51" => "<p>Kamerad ::name::! Hier spricht <strong>Kefrid Shelfis</strong>. Ich freue mich, wieder mit dir zu sprechen, denn heute ist wahrlich ein glorreicher Tag. Wir schicken dich tief verdeckt zurück zur ESCorp. Du wirst dich dort hocharbeiten, bis du Zugang zu ihrer modernsten Technologie und ihren tiefsten Geheimnissen erhältst. Einer unserer verdeckten Agenten dort wird das System mit einer falschen Identität für dich täuschen, sodass die ESCorp dich für einen normalen Gefangenen hält. Begib dich nach <em>[2][2]</em> und gib das Signal, sobald du dort bist. Wir lösen dann einen Neustart des Computers deines Raumschiffs aus, um dich wieder in die Dateien der ESCorp einzuschleusen.</p>",
	 "mission_end_51" => "<p>Deine gefährlichste Mission beginnt jetzt. Denk daran: Solange du nicht grünes Licht von der ESCorp bekommst, darfst du NICHT den Karbonisgürtel überqueren, sonst ist diese ganze Mission ruiniert! Wir melden uns bei dir, wenn es Zeit ist, dich herauszuholen. Viel Glück!</p>",

	 "mission_name_52" => "Zurück an den Absender",
	 "mission_desc_52" => "<p>Guten Tag Gefangener ::name::. Hier spricht General Durand. Du hast bei deiner Infiltrationsmission bisher hervorragende Arbeit geleistet, besonders durch die Beschaffung dieses geheimen Ball-Prototyps, den uns diese Rebellen gestohlen haben. Doch es ist Zeit für dich, nach Hause zurückzukehren. Stelle sicher, dass dein Raumschiff mit einer KI-WI-Antenne ausgerüstet ist, begib dich nach [75][-26] und lande dort. Ein Techniker der Spezialoperationen der ESCorp wird deine hohe Akkreditierung im FURI-Netzwerk nutzen, um jede einzelne Information herunterzuladen, die wir bekommen können. Dein Rang und dein Status innerhalb der ESCorp werden wiederhergestellt, die Wahrheit über deine Mission wird offenbart, und für deine gute Arbeit belohnen wir dich mit 15.000 Mineralien und einer verkürzten Haftstrafe.</p>",
	 "mission_end_52" => "<p>Gut gemacht, Gefangener ::name::! Die Spezialoperationen werden mit all den Daten, die du uns beschafft hast, sehr beschäftigt sein. Dein Rang und dein Status wurden wiederhergestellt. Wir haben dir 15.000 Mineralien überwiesen und deine Haftstrafe um 10 % verkürzt. Außerdem darfst du alles behalten, was du während deiner Infiltration erlangt hast. Durand Ende.</p>",

	 "mission_name_53" => "Wahlfamilie",
	 "mission_desc_53" => "<p>Du spielst Durands Übertragung immer wieder im Kopf ab. Du weißt, dass deine Haftstrafe lebenslänglich ist – egal wie viel sie davon abziehen, sie werden dich niemals freilassen. Also, vielleicht, nur vielleicht... solltest du stattdessen deinen jetzigen Freunden erzählen, was vor sich geht? Schließlich hast du Insiderwissen über die ESCorp, das für sie wertvoll genug sein dürfte... Ein vertrauenswürdiger Freund lebt bei [67][151]. Wenn du bei der FURI bleiben willst, solltest du wohl mit ihm sprechen.</p>",
	 "mission_end_53" => "<p>Seinem Wort treu, seid ihr beide zusammen zu Kefrid Shelfis gegangen, und du hast alles gestanden. Nach einer langen Befragung, bei der du alles preisgabst, was du über die ESCorp wusstest, stimmte er zu, dass du ein vollwertiges Mitglied der FURI bleiben darfst, und gab dir sogar 15.000 Mineralien als Dank für deine Ehrlichkeit und deine Informationen.</p>",

	 "mission_name_54" => "Ein unzerbrechliches Band",
	 "mission_desc_54" => "<p>Hallo Kamerad ::name::! Hier spricht Kefrid Shelfis. Deine Spionagemission scheint hervorragend zu laufen. Besonders diese neue Rakete von dir ist sehr beeindruckend. Aber ich fürchte, deine Tarnung fliegt gleich auf. Du musst dich jetzt zurückziehen. Komm mit einer KI-WI-Antenne zurück nach [64][151] und lande dort; ein Freund von mir wird versuchen, alle Dateien aus dem ESCorp-Netzwerk zu holen, die dein Zugang erreichen kann. Sobald das erledigt ist, gehörst du offiziell wieder zu uns, und ich habe 15.000 Mineralien für die Rückkehr unseres Helden zusammengebracht!</p>",
	 "mission_end_54" => "<p>Willkommen zurück, Kamerad! Heute ist wohl der beste Tag, den die FURI je hatte. Wir haben einige sehr brisante Geheimnisse gefunden, die die ESCorp lieber tief vergraben hätte. Hier sind deine 15.000 Mineralien – und mach guten Gebrauch von all der gestohlenen ESCorp-Technologie, die du ergattert hast!</p>",

	 "mission_name_55" => "Der Teufel, den man kennt",
	 "mission_desc_55" => "<p>Seit du von Shelfis gehört hast, fragst du dich immer wieder, ob die FURI wirklich das richtige Zuhause für dich ist. Die ESCorp schickt dich schließlich nicht auf gefährliche Missionen zur Gefangenenbefreiung, und sie lässt dich ihre neueste und beste Technologie testen, was dir bisher sehr zugutekam. Vielleicht ist ein ruhiges Leben genau das, was du brauchst. Du weißt, dass es auf Cilorile bei [80][-24] eine lokale Außenstelle der Spezialoperationen der ESCorp gibt. Vielleicht könntest du dort deinen dauerhaften Verbleib bei der ESCorp und vielleicht sogar eine Belohnung für alles aushandeln, was du über die FURI weißt?</p>",
	 "mission_end_55" => "<p>Deine Informationen waren nützlich genug, Gefangener. Dank dir können wir die FURI ein für alle Mal zerschlagen. Wir haben diskret alle unsauberen Spuren getilgt, die deine ehemaligen Freunde in deiner Akte hinterlassen haben, und um den Schein zu wahren, schicken wir dir eine Belohnung von 15.000 Mineralien als „Sonderprämie“ für deine Hilfe.</p>",

	 "mission_name_X" => "Der Mineralienwettlauf",
	 "mission_desc_X" => "Die Umsetzung unseres Projekts Beridim-7VX erfordert weitaus mehr Ressourcen als ursprünglich veranschlagt wurde. Die ESCorp wird von Anfragen überhäuft und muss dementsprechend seine Mineralienproduktion erhöhen. Wir verschenken 24 Kapseln soliden Wasserstoffs an den ersten Gefangenen, der es schafft, 200 Mineralieneinheiten einzusammeln.",
	 "mission_end_X" => "Herzlichen Glückwunsch, die von dir eingesammelten 200 Mineralieneinheiten wurden soeben auf das ESCorp-Konto übertragen. Im Gegenzug haben wir dir die versprochenen 24 CHS gesendet.",
		"inv_extra_life" => " zusätzliches Leben",
		"inv_extra_lifes" => " zusätzliche Leben",
		"inv_missile_head_0_title" => "Standardrakete",
		"inv_missile_head_0_desc" => "Halte die Leertaste gedrückt, um eine zerstörerische Rakete abzufeuern.",
		"inv_missile_head_1_title" => "Rakete AR-57",
		"inv_missile_head_1_desc" => "Ihre Sprengkraft zerstört bis zu 9 Steine mit einem einzigen Schuss.",
		"inv_missile_head_2_title" => "Rakete MAS-Z",
		"inv_missile_head_2_desc" => "Kann jedes Konglomerat zerstören.",
		"inv_missile_head_3_title" => "Rakete AR-SRX",
		"inv_missile_head_3_desc" => "Erheblich verbesserter Flächenschaden. Diese Rakete kann bis zu 25 Konglomerate zerstören.",
		"inv_missile_opt_0_title" => "Seitendüsen",
		"inv_missile_opt_0_desc" => "Dein Raumschiff kann sich schneller drehen, um Raketen abzufeuern.",
		"inv_missile_opt_1_title" => "Flüssigkühlung",
		"inv_missile_opt_1_desc" => "Das Raumschiff kann Raketen schneller abfeuern.",
		"inv_missile_opt_2_title" => "Permanent synthetisierender Antrieb",
		"inv_missile_opt_2_desc" => "Das Raumschiff erzeugt in jedem neuen Sektor eine Rakete.",
		"inv_generator_title" => "Generator des Raumschiffs",
		"inv_generator_desc" => "Ermöglicht es, ::n:: Felder pro Wasserstoffkapsel zurückzulegen.",
		"inv_ball_0_title" => "Bohrkugel RCD-20",
		"inv_ball_0_desc" => "Sie kann eisenhaltige Konglomerate zerstören.",
		"inv_ball_1_title" => "OX-Soldat-Kugel",
		"inv_ball_1_desc" => "Sie kann Parasitenmoleküle zerstören.",
		"inv_ball_2_title" => "OX-Delta-Kugel",
		"inv_ball_2_desc" => "Ihre Bohrkraft ist verdoppelt.",
		"inv_ball_3_title" => "Geheime Kugel:<br>Asphalt-project",
		"inv_ball_3_desc" => "Kugel mit unbekannten Effekten.",
		"inv_radar_title" => "Radar",
		"inv_radar_desc" => "Das Radarsignal ermöglicht es dir, unbekannte Positionen zu erreichen, die ::n:: Felder von deinem erkundeten Gebiet entfernt liegen.",
		"inv_pod_title" => "Landestützen",
		"inv_pod_desc" => "Diese einziehbaren, ::n:: Meter langen Landestützen ermöglichen dir die Landung auf ausreichend ebenem Boden.",
		"inv_reactor_title" => "Atmosphärentriebwerk",
		"inv_reactor_desc" => "Es ermöglicht dir, die Planeten zu überfliegen; seine Leistung beträgt ::n:: Einheit(en).",
		"inv_map_0_title" => "Händlerkarte",
		"inv_map_0_desc" => "Alle besten Adressen, um dein Raumschiff gegen ein paar Mineralien zu verbessern.",
		"inv_map_1_title" => "Raketenkarte",
		"inv_map_1_desc" => "Finde die Spur aller Raketenwracks, um deine Raketensynthesekapazität zu verbessern.",
		"inv_map_2_title" => "Karte der schwarzen Löcher",
		"inv_map_2_desc" => "Die schwarzen Löcher ermöglichen es dir, schnell von einem Ende der Galaxie zum anderen zu reisen.",
		"inv_drone_title" => "Hilfsdrohne",
		"inv_drone_desc" => "Sie kann die Fallen entschärfen, die sich in manchen Konglomeraten befinden.",
		"inv_drone_opt_0_title" => "Bohrwerkzeuge",
		"inv_drone_opt_0_desc" => "Deine Drohnen zerlegen die Wächter schneller.",
		"inv_drone_opt_1_title" => "Unterstützungsreaktor",
		"inv_drone_opt_1_desc" => "Deine Drohnen bewegen sich schneller.",
		"inv_drone_opt_2_title" => "Umwandlerin",
		"inv_drone_opt_2_desc" => "Deine Drohnen wandeln die Wächter in Mineralien um.",
		"inv_drone_opt_3_title" => "Sammlerin",
		"inv_drone_opt_3_desc" => "Deine Drohnen können die Mineralien für dich einsammeln.",
		"inv_pass_0_title" => "Alpha-Akkreditierung",
		"inv_pass_1_title" => "Beta-Akkreditierung",
		"inv_pass_2_title" => "Ceta-Akkreditierung",
		"inv_pass_desc" => "Einer der drei Pässe, die dir erlauben, die Bohrkugel in diesem System zu benutzen.",
		"inv_tablet_title" => "Karbonit-Tafel",
		"inv_tablet_desc" => "Unbekannter Effekt",
		"inv_earthmap_title" => "PID-Karte",
		"inv_earthmap_desc" => "Dies ist eine Karte irdischen Ursprungs. Einmal zusammengesetzt, verrät sie dir die Koordinaten eines Planeten. Dir fehlen noch ::n:: Teil(e).",
		"inv_earthmap_complete_title" => "Vollständige PID-Karte",
		"inv_earthmap_complete_desc" => "Dies ist eine Karte irdischen Ursprungs. Der Planet, der sich vor deinen Augen abzeichnet, kommt dir bekannt vor. In der Mitte der Karte sind Koordinaten eingetragen.",
		"inv_star_0" => "Roter Stern",
		"inv_star_1" => "Orangener Stern",
		"inv_star_2" => "Gelber Stern",
		"inv_star_3" => "Grüner Stern",
		"inv_star_4" => "Türkisfarbener Stern",
		"inv_star_5" => "Blauer Stern",
		"inv_star_6" => "Lilaner Stern",
		"inv_gadget_0_title" => "Sonnenbrille",
		"inv_gadget_0_desc" => "Hebt die Wirkung von Blitzmolekülen auf und verbessert die Sichtbarkeit einiger zu heller Sternhaufen.",
		"inv_gadget_2_title" => "KI-WI-Antenne",
		"inv_gadget_2_desc" => "Außerirdisches Radar mit Vitaminantrieb (C und E). Verstärkt alle Funksignale in der Umgebung.",
		"inv_gadget_4_title" => "Ambro-X",
		"inv_gadget_4_desc" => "Erhöht die Reichweite deines Radars um einen Punkt.",
		"inv_gadget_5_title" => "Syntrogener Beschleuniger",
		"inv_gadget_5_desc" => "Erzeugt 5 Mineralien beim Abschluss jedes Sektors.",
		"inv_gadget_6_title" => "Lithium-Rückstoßtriebwerk",
		"inv_gadget_6_desc" => "Es bringt dich im Handumdrehen zu deiner Ausgangsposition zurück.",
		"inv_gadget_7_title" => "Raumanzug",
		"inv_gadget_7_desc" => "Du kannst dein Raumschiff auf Planeten verlassen, deren Luft nicht atembar ist.",
		"inv_gadget_10_title" => "Genemill",
		"inv_gadget_10_desc" => "Fissionsantrieb der vierten Generation; er wurde an die ESCorp übergeben.",
		"inv_gadget_12_title" => "Saumir-Verdoppler",
		"inv_gadget_12_desc" => "Bei der Synthese deiner ersten Bohrkugel erzeugt der Verdoppler eine zweite, identische Kugel.",
		"inv_gadget_medal_title" => "Zonkerianisches Medaillon",
		"inv_gadget_medal_desc" => "Die unglaubliche Energie, die es ausstrahlt, verbessert die Stabilität und Geschwindigkeit der Bewegungen des Raumschiffs.",
		"inv_gadget_medal_incomplete_title" => "Unvollständiges Medaillon",
		"inv_gadget_medal_incomplete_desc" => "Dies ist ein kleines zonkerianisches Medaillon; es scheint unvollständig zu sein.",
		"inv_gadget_antimat_title" => "Antimaterie-Kerne",
		"inv_gadget_antimat_desc" => "Eine kolossale Zerstörungskraft; du besitzt ::n::/4",
		"inv_gadget_mine_title" => "Mine FORA 7R-Z",
		"inv_gadget_mine_desc" => "Bohrmine mit automatischer Synthese. Du besitzt ::n::/4",
		"inv_gadget_lycans_title" => "Lycans-Stein",
		"inv_gadget_lycans_desc" => "Seine Temperatur ist nicht gesunken, seit du ihn in das Raumschiff gebracht hast.",
		"inv_gadget_spignysos_title" => "Spignysos-Stein",
		"inv_gadget_spignysos_desc" => "Eine dünne Reifschicht bildet sich ständig auf seiner Oberfläche.",
		"inv_gadget_ar57_title" => "Fusion",
		"inv_gadget_ar57_desc" => "Die chemische Reaktion, die durch die Vereinigung der beiden Steine entsteht, ermöglicht die Synthese der AR57-Raketen.",
		"inv_gadget_crystal_title" => "Rosa Kristalle",
		"inv_gadget_crystal_desc" => "Das Innere des Kristalls scheint zu pulsieren; du besitzt ::n::/5",

		"inv_exploring" => "Planet wird gerade erkundet.",
		"inv_planet_lore_0" => "Felsiger Planet mit starker parasitärer Molekülaktivität. Als ehemalige zonkerianische Kolonie birgt er eine Vielzahl von Ruinen, die sich hauptsächlich auf der Südhalbkugel des Planeten befinden.",
		"inv_planet_lore_1" => "Planet mit erdähnlichen Eigenschaften. Die ESCorp hat kürzlich ein standardmäßiges Terraforming auf Soupaline gestartet, um dort in naher Zukunft eine Bohrkolonie zu errichten.",
		"inv_planet_lore_2" => "Riesiger vulkanischer Planet; die hohe Konzentration poutraktiver Konglomerate macht seine Erkundung besonders gefährlich.",
		"inv_planet_lore_3" => "Der größte Planet des zonkerianischen Systems. Seine unglaubliche Dichte und seine außergewöhnliche Schwerkraft machen jeden Bergbaueinsatz zu einem endlosen Ausdauerlauf.",
		"inv_planet_lore_4" => "Kleiner Wüstenplanet. Wenige nutzbare Bodenschätze.",
		"inv_planet_lore_5" => "Heimatplanet einer technologisch fortgeschrittenen außerirdischen Rasse. Die relativ xenophoben Balixteaner haben den Sektor mit Wächtern gespickt und dulden keinerlei Eindringen.",
		"inv_planet_lore_6" => "Die Explosion des Hauptreaktors eines gigantischen Bergbaubetriebs führte zur Instabilität und dann zur Implosion des Kerns von Karbonis. Um das zonkerianische System bildete sich ein Asteroidengürtel, der 'Karbonis-Gürtel' genannt wird.",
		"inv_planet_lore_7" => "Die Temperatur an der Oberfläche von Spignysos steigt nie über -50°. Die eisigen Oberflächenwinde stören die Bewegungsmatrix der Raumschiffe und hindern die Weltraumbergleute daran, frei zu handeln. Dieses Phänomen wird die spignysianische Stase genannt.",
		"inv_planet_lore_8" => "Das Vorhandensein von Wasser und das gemäßigte Klima von Pofiak ermöglichten die Entwicklung tropischer Dschungel auf seiner gesamten Oberfläche. Psionische Insekten können die Bewegungsmatrix des Raumschiffs stören.",
		"inv_planet_lore_9" => "Gasplanet. Das Vorhandensein von gesättigtem Frugi-Stickstoff macht ihn zu einem unglaublich fruchtbaren Boden für Parasitenmoleküle. Sie entwickeln sich hier schneller als irgendwo sonst.",
		"inv_planet_lore_10" => "Äußerst mineralienreicher Planet; 75% seiner Oberfläche sind kristallisiert oder im Begriff zu kristallisieren. Er ist naturgemäß das bevorzugte Ziel aller Weltraumbergleute. Leider verseuchen psionische Insekten die reichsten Regionen von Douriv.",
		"inv_planet_lore_11" => "Kalkplanet. Es ist ein toter Planet, wie man ihn in allen Systemen häufig findet; sein Boden ist arm, und das Vorhandensein metallischer Konglomerate verhindert ohnehin einen intensiven Bergbau.",
		"inv_planet_lore_12" => "Müllplanet, auf dem furchterregende Monster leben. Sie sind jedoch gesellschaftlich organisiert und leben von der Ausbeutung eines Planeten in einer anderen Galaxie. Die Technologie, die ihnen so lange Reisen ermöglicht, ist bis heute unbekannt.",
		"inv_planet_lore_14" => "Trockener Planet mit ätherischer Vegetation. Dieser Planet dient allen Anarchisten des Universums als Sammelpunkt. Die FURI ist die am stärksten vertretene Bewegung; sie zählt mehr als 242 Mitglieder in diesem Sektor.",
		"inv_planet_lore_15" => "Alter felsiger Planet. Es ist das Land von Kemilie: eine mehr als 120.000 Jahre alte Zivilisation. Um nicht gestört zu werden, haben die Kemilianer den Himmel mit Kashuat-Wächtern gespickt.",
		"inv_planet_lore_16" => "Grasbewachsener, hügeliger und sympathischer Planet. Hier lässt es sich gut leben; mehrere Kolonisten beschlossen, vor den politischen Problemen ihrer Galaxie zu fliehen und sich Khorlan anzuschließen. Nur die Fälle orbitaler Haselnüsse stören ihr friedliches Leben.",
		"inv_planet_lore_17" => "Planet mit Wasser und atembarer Atmosphäre; dennoch wird Cilorile von den meisten Bergleuten wegen seiner Wächterkonglomerate gemieden. Ihre Berührung führt zur sofortigen Explosion des Raumschiffs.",
		"inv_planet_lore_18" => "Kalkplanet. Dieser Planet wurde vor mehreren Jahren durch einen Meteoritenregen zerstört.",
		"inv_planet_lore_19" => "Kalkplanet, seit Jahrtausenden tot. Sein fortgeschrittener Kristallisationszustand und seine abgelegene Position im zonkerianischen System machen ihn zu einem bevorzugten Ziel für Bergleute.",
		"inv_planet_lore_20" => "Planet von großen Ausmaßen, der genug Wasser enthält, um verschiedene Lebensformen zu beherbergen. Trotz des schwierigen Zugangs zieht Volcer jedes Jahr mehrere tausend Touristen aus allen umliegenden Systemen an.",
		"inv_planet_lore_21" => "Dornig-kalkiger Planet vom Typ Vocerone. Die starke Stärkesättigung der Atmosphäre führte zur Vermehrung orbitaler Haselnüsse. Heute können nur die erfahrensten Piloten Balmanch überfliegen, ohne einen sofortigen Absturz zu riskieren.",
		"inv_planet_lore_22" => "Gasplanet. Die Implosion des Kerns von Folket vor mehr als zwanzigtausend Jahren führte zu einer ständigen Verdampfung der chlorierten Tone seines Bodens. Die sehr hohe Säure der Oberflächenschichten hindert Raumschiffe ohne ausreichende Panzerung daran, sein Zentrum zu erreichen.",

		"user_prisoner_since" => "Gefangener seit:",
		"user_day" => "Tag",
		"user_days" => "Tagen",
];
}
