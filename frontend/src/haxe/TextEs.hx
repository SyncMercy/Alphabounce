class TextEs /*implements mt.Protect*/ {//}

	  /////////////////
	 /// INTERFACE ///
	////////////////

	public static var FUEL_TITLE = "¡TANQUE DE COMBUSTIBLE VACIO!";
	public static var FUEL_TEXT = "<p><b>¡No te quedan cápsulas de hidrógeno!</b></p><p>El ESCorp te dará tres nuevas cápsulas <font color='#00FF00'>gratis</font> a medianoche (zona horaria Madrid GMT +1h).</p><p>Sin embargo, todavía puedes seguir jugando si compras partidas en la Banca Interestelar.</p>";
	public static var FUEL_BANK = "BANCA INTERESTELAR";

	public static var PAUSE_TEXT = [ "SELECCIONA UNA CAPSULA O PULSA LA TECLA \"P\" PARA REGRESAR AL JUEGO","PULSA LA TECLA \"P\" PARA REGRESAR AL JUEGO"];

	public static var WARNING_ZONE = "¡CURSOR FUERA DE LA ZONA DE JUEGO!";
	public static var START_CLIC_GREEN = "HAZ CLICK EN LA ZONA VERDE PARA COMENZAR";

	public static var WARNING_FAR = "¡Esa posición no puede ser alcanzada en un solo viaje!\nDesplázate de casilla en casilla para alcanzar esa posición.";
	public static var WARNING_CARDS = "¡Ten cuidado! Estás a punto de dejar la zona autorizada.\nTu bola estándar no es lo suficientemente poderosa para ese área.\nDebes obtener la acreditación en primer lugar:";
	public static var ERROR_CRC = "Data reception error. This error can happen if two simultaneous sessions are open in different tabs or browsers.";

	public static var WARNING_CNX = "¡Se ha perdido la conexión con el servidor!\nEl estatus de la partida no se ha guardado.";

	public static var CONNECTION_SERVER = "CONECTANDO AL SERVIDOR...";

	public static var PREF_FLAGS = ["CONTROL DE TECLADO","MOVIMIENTOS VISIBLES","ZONA DE CONSEJOS","BOLA SUPER CONTRASTADA"];
	public static var PREF_TITLE = "PREFERENCIAS";
	public static var PREF_MOUSE = "SENSIBILIDAD DEL RATON";
	public static var PREF_QUALITY = "CALIDAD GRAFICA";

	public static var CAPS_NAME = ["NADA","HIELO","FUEGO","RAYO"];

	  ////////////
	 /// GAME ///
	////////////

	public static var ITEM_NAMES =		[
		"Primer Nivel",
		"Acreditación Alfa",
		"Acreditación Beta",
		"Acreditación Ceta",
		"Bola perforadora",
		"Llamada de socorro",
		"Douglas",
		"Escombros centrales",
		"Escombros punzantes",
		"Escombros extraños",
		"Escombros humeantes",
		"Escombros raros",
		"Pequeños escombros",
		"Escombros inofensivos",
		"Extensión de envoltorio",
		"Símbolos extraños",
		"Salmeen",
		"---",
		"Misil",

		"Mapa de Mercaderes",
		"Misil Azul",
		"Misil",
		"Piedras Licanas",
		"Piedra Spignysos",
		"Estrella Roja",
		"Estrella Naranja",
		"Estrella Amarilla",
		"Estrella Verde",
		"Estrella Turquesa",
		"Estrella Azul",
		"Estrella Morada",
		"Editor de Minas",
		"Medallón - parte redonda",
		"Medallón - parte creciente",
		"Medallón - parte hueca",
		"Medallón Zonkeriano",
		"Bola OX-Soldado",
		"Bola OX-Delta",
		"Bola de Asfalto",
		"Misil Rojo",
		"Ambro-X",
		"Radar ok",
		"Generador",

		"Núcleo antimateria",
		"Núcleo antimateria",
		"Núcleo antimateria",
		"Núcleo antimateria",

		"Proceso verbal de escape",
		"Escudo atmosférico",
		"Armadura externa",
		"Estabilizador hidráulico",
		"Restos de reactor",
		"Superficie de reactor",
		"Traje del espacio",
		"El primo de Salmeen",
		"Chapa del FURI",
		"Pase del Cinturón de Karbonis",

		"Extensión de envoltorio 2",
		"Cristal Rosa A",
		"Cristal Rosa B",
		"Cristal Rosa C",
		"Cristal Rosa D",
		"Cristal Rosa E",
		"Pergamino A",
		"Pergamino B",
		"Pergamino C",
		"Pergamino D",
		"Pergamino E",
		"Pergamino F",
		"Pergamino G",
		"Pergamino H",
		"Accesorio Sintrogénico",
		"Extensión de envoltorio 3",
		"Duplicador de Saumir",
		"Retrofusor de Sactus",

		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",
		"Tablilla de Karbonita",

		"Ingeniero de Karbonita",
		"Mina Fora 7R-Z",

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
		"Motor v1",
		"Motor v2",
		"Motor v3",
		"Motor v4",
		"Motor v5",
		"Motor v6",
		"Mapa de Misiles",
		"Gafas de sol",
		"Misil extra nº 1",
		"Misil extra nº 2",
		"Misil extra nº 3",
		"Cápsula de Hielo",
		"Cápsula de Fuego",
		"Cápsula de Agujero Negro",
		"Cápsula Sólida de Hidrógeno",
		"Reactores laterales",
		"Refrigerante líquido",
		"Recarga de munición",
		"Envoltorio de seguridad",
		"Robot de apoyo",
		"Robot > Herramientas de Perforación",
		"Robot > Soporte para el motor",
		"Robot > Convertidor",
		"Robot > Colector",
		"Radar de emergencia",
		"Cápsula de rayo",
		"Motor de síntesis perpetua",
		"Antena KI-WI",

		"Pata de aterrizaje",
		"Extensión estándar de pata",
		"Extensión especial de pata",
		"Extensión definitiva de pata",
		"Motor turbo de superficie",
		"Motor turbo-X2 de superficie",
		"Motor turbo-X3 de superficie",

		"Mina extra nº1",
		"Mina extra nº2",
		"Mina extra nº3",
	];

	public static var OPTION_NAMES = [
		"ATRACCION",
		"POTENCIA",
		"CONTROL",
		"DISMINUCION",
		"EXTENSION",
		"LLAMA",
		"GLACIAL",
		"HALO",
		"INDIGESTION",
		"JABALINA",
		"KAMIKAZE",
		"LASER",
		"MULTIBOLA",
		"NUEVA BOLA",
		"INTRO",
		"PROVISION",
		"QASAR",
		"REGENERACION",
		"SEGURIDAD",
		"TRANSFORMACION",
		"ULTRAVIOLETA",
		"VOLTIO",
		"WHISKY",
		"XANAX",
		"YO-YO",
		"ZEAL",
		"MISILE",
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

	public static var EDITOR_CLIC_SUPPR = "clic + supprime ; efface une brique.";

	public static var EDITOR_BUTS = [
		"VOLVER",
		"LIMPIAR BLOQUES",
		"GUARDAR",
		"MODERACION",
		"RESETEAR NIVEL",
		"ACEPTAR",
		"NEGAR TODO"
	];

	  ////////////////
	 /// TRAVELER ///
	////////////////

	public static var TRAVELER_NAMES = [ "Walter", "Ben", "Jokarix", "Goshmael", "Mirmonide", "Korkan", "Gifu","Birman","Falgus","Moktin","Bifouak","Lacune","Gibarde","Blafaro","Kimper","Sochmo","Nicolu","Mangerin","Difidus","Stridan","Glochar","Mikou","Kilian","Daston","Possei","Spido","Corneli","Brifuk","Colcanis","Frederak","Coustini","Darnold","Fruncky","Jimic","Sachude","Bramhan","Nucrcela"];

	public static var TRAVELER_JOBS = [
		"fontanero",
		"técnico IT",
		"megacróbata",
		"asesino en serie",
		"::user:: de ::stuff0::",
		"::user:: de ::stuff1::",
		"Agente secreto del ESCorp",
		"Fan de ::singer::",

	];

	public static var TRAVELER_USER = [	"seller",
		"tragador",
		"probador",
		"lanzador",
		"catador",
		"cazador",
	];

	public static var TRAVELER_STUFF_0 = [
		"nata batida",
		"sentimientos",
		"yogur",
		"jabalox",
		"cápsula de hidrógeno",
		"conglomerados",
		"gemas",
		"plasma energético",
		"cables eléctricos",
		"zapatos líquidos",
		"crema de carne",
		"restos de envoltorio",
		"kebab",
		"luz cegadora",
		"cartucho de SNES",
		"sushi",
		"croissants",
	];

	public static var TRAVELER_STUFF_1 = [
		"langosta",
		"escalera",
		"espárragos",
		"arañas gigantes extraterrestres",
		"pantalla gigante",
		"envoltorio experimental",
		"envoltorio coleccionable",
		"orejas usadas",
		"naranjas",
		"imágenes coleccionables",
	];

	public static var TRAVELER_MISS = [
		"confianza en sí mismo",
		"monedas",
		"materia gris",
		"tiempo para el ocio",
		"novias",
		"una forma de hacerme destacar",
		"gente que conozco",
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
		"Hola prisionero humano,\n",
		"Hola,\n",
		"Querido desconocido,\n",
		"Bienvenido extraño,\n",
		"He estado esperando tu visita desde hace tiempo...\n",
		"Por fin, ¡un visitante!\n",
		"¡Umph!\n",
		"¡Hola! ¿Hay alguien por ahí?\n",
		"¿Quién anda ahí?\n",
		"¡Hola!\n",
	];

	public static var TRAVELER_WHO = [
		"Mi nombre es ::name::, soy ::profession:: en este planeta.",
		"Mi nombre es ::name::, podemos ser amigos si así lo deseas.",
		"Soy un humilde ::profession::.",
		"Me llaman ::name:: el ::profession::.",
		"Mi nombre es ::name::, ¿quieres ser mi amigo?",
		"Mi nombre es ::name::, no tengo muchos ::miss:: desde que soy un ::profession::.",
		"¿Quién eres? Soy ::name:: el ::profession::.",
	];

	public static var TRAVELER_LEAVE = [
		"Desde siempre he querido abandonar ::start::.",
		"::start:: no me gusta tanto como antes,",
		"::start:: no es un buen lugar para vivir,",
		"No hay nada que hacer en ::start::,",
		"¿Crees que podrías vivir en ::start::? Porque yo personalmente ya he tenido suficiente...",
		"No hay mucha gente por aquí... si esto sigue así perderé mi trabajo."
	];


	public static var TRAVELER_DEST = [
		"Sé, desde lo más profundo de mí, que una vida mejor me espera en ::end::.",
		"Quizás podría empezar desde cero en ::end::.",
		"Siempre he soñado con ir a ::end::",
		"Mi sueño es ir a ::end::",
	];

	public static var TRAVELER_DEST_COORD = [
		"Necesito encontrar mi keychain... Lo perdí mientras viajaba por ::pos::.",
		"Mi proyecto es construir una nueva colonia en ::pos::.",
		"Me gustaría abrir una nueva tienda espacial en ::pos::.",
		"Si pudieras llevarme a ::pos::, podría encontrarme con mi tío, quien lleva una hamburguesería-satélite por la zona.",
		"He oído hablar de una discoteca astral muy chula en ::pos::.",
		"Las cajas de ::stuff0:: han sido abandonadas en ::pos::, ¡me gustaría ir para allá lo más rápido posible!",
		"Alguien me dijo que ::singer:: va a dar un concierto sorpresa en ::pos:: esta semana.",
	];

	public static var TRAVELER_ASK_0 = [
		"¿Me podrías llevar allí?",
		"¿Me ayudarías a viajar hasta allí?",
		"¿Podía acompañarte hasta allí?",
		"¿Podría ir contigo?",
	];

	public static var TRAVELER_ASK_1 = [
		"Tendré que usar uno de tus envoltorios para poder viajar contigo.",
		"Necesito uno de tus envoltorios de emergencia para seguirte, soy demasiado grande para estar en un solo envoltorio contigo.",
	];

	public static var TRAVELER_REWARD_MIN_0 = [
		"Si me llevas te puedo dar ::rmin:: minerales.",
		"Puedo pagarte con ::rmin:: minerales.",
	];

	public static var TRAVELER_REWARD_MIN_1 = [
		"¡Son todos mis ahorros!",
		"No me queda nada más.",
		"No tienes por qué cogerlo todo...",
		"Espero que sea suficiente.",
	];

	public static var TRAVELER_REWARD_KEUD = [
		"",
		"No tengo dinero para pagarte el viaje, pero estoy seguro que me ayudarás con todo tu corazón...",
	];

	public static var TRAVELER_REWARD_CAPS = [
		"También tengo algo más para echarte una mano: ¡::rcap:: minerales adicionales!",
		"Para el viaje también tengo ::rcap:: minerales extra, los cuales deberían ayudarte para viajar un poco.",
	];

	public static var TRAVELER_NO_SLOT = "\nPero no puedes hacer nada para mí...\nGracias por tu visita de todos modos. Sienta bien charlar con alguien de vez en cuando.";

	public static var TRAVELER_LEAVE_PLANET = [
		[	// 0 - MOLTEAR
			"Las moléculas espaciales hacen nuestra vida imposible... Ayer bloquearon la puerta de mi salón.",
			"Las moléculas se están multiplicando muy rápidamente por esta zona, creo que es momento de partir.",
			"¡Es muy molesto! Las moléculas destruyeron mi ::stuff0:: otra vez esta mañana. Ya no me quedan más razones para vivir aquí.",
		],
		[	// 1 - SOUPALINE
			"El aire marino de Supaline nunca me hizo nada bueno. Creo que la sal empezó a erosionar mi cerebro.",

		],
		[	// 2 - LYCANS
			"::start:: es demasiado inestable para mí, ¡ayer el repartidor de ::stuff0:: fue propulsado hasta la órbita tras una explosión en la superficie!",
			"¿Crees que podrías vivir en ::start::? ¡Pff, allí hay al menos 20 explosiones cada noche!",
			"He perdido 13 Shmolgs desde que empezara la guerra... Y todo esto a causa de las explosiones de sulfuro en ::start::.",
		],
		[""],	// 3 - SAMOSA
		[	// 4 - TIBOON
			"Arena, arena y más arena. No hay nada más aquí...",
			"He explorado todas la dunas de ::start::. Creo que es hora de hacer otra cosa.",
		],
		[	// 5 - BALIXT
			"Los balixteanos son gente opresora y rencorosa. ¡La situación aquí es horrible!",
			"Ayer Franxis fue golpeado por uno de esos asquerosas seres, ¡y desde entonces no he podido encontrarlo!",
			"El nuevo gobernador de Balixt hace que la vida de los extraños sea muy difícil.",
		],
		[""],	// 6 - KARBONIS
		[	// 7 - SPIGNYSOS
			"::start::, digamos que está un poco muerto en la época de invierno, sabes lo que quiero decir...",
			"¿Has visto el tiempo tan malo que hace? De ninguna manera, ¡no pienso quedarme más en ::start::!",
			"Anoche la temperatura descendió hasta -50°C, he perdido un dedo del pie...",
			"¡Mi ::stuff0:: se congeló anoche!",
		],
		[	// 8 - POFIAK
			"::start:: es demasiado húmedo para mí, seguro que acabaré enfermando si me quedo aquí.",
			"Los ataques de los insectos psionicos me han convencido para abandonar ::start::.",

		],
		[""],	// 9 - SENEGARDE
		[	// 10 - DOURIV
			"Están viniendo muchos mineros, ¡pronto ::start:: estará cubierto de complejos mineros autónomos!",

		],
		[""],	// 11 - GRIMORN
		[	// 12 - DTRITUS
			"La calidad del aire del planeta se ha deteriorado y finalmente comer niños no es lo mío...",
		],
		[ 	// 13 - ASTEROBELT
			"La vida de un ermitaño perdido en un asteroide se está volviendo muy aburrida.",
		],
		[	// 14 - NALIKORS
			"Cada día hay más RAIDs del ESCorp, creo que mi vida corre peligro aquí.",
			"Vine para unirme a los FURI pero la actitud un tanto maníaca de Kefrid me hace dudar...",
		],
		[	// 15 - HOLOVAN
			"Comencé mi meditación trascendental interna con los kemilianos hace unos 37 años.",
			"Desde que terminara mis estudios, ya nada me ata a Holovan.",
		],
		[	// 16 - Khorlan
			"Quiero viajar a través del universo, ¡igual que Salmeen!",
			"Las nueces que estaban en la órbita han caído sobre mi pueblo y lo han destrozado, ¡solo queda en pie mi casa! ¡No quiero quedarme aquí solo!",
		],
		[	// 17 - CILORILE
			"A causa de los atascos no podemos movernos entre las 9h y 9h20 por la mañana y las 18h y las 18:50 por la tarde. Esto no es vida, ¡quiero marcharme de este planeta!"
		],
		[""],	// 18 - TARCITURNE
		[""],	// 19 - CHAGARINA
	];

	public static var TRAVELER_DEST_PLANET = [
		[	// 0 - MOLTEAR
			"Las moléculas espaciales parecen muy interesantes, creo que podré estudiarlas cuando llegue allí."
		],
		[	// 1 - SOUPALINE
			"Tener el océano a la vista me hace soñar despierto..."
		],
		[	// 2 - LYCANS
			"Espacios abiertos... ¡no hay nada mejor!"
		],
		[""],	// 3 - SAMOSA
		[	// 4 - TIBOON
			"En cualquier sitio estaré más tranquilo que en este pequeño y ruidoso planeta."
		],
		[	// 5 - BALIXT
			"Los balixteanos necesitan mano de obra para construir su imperio. Seguramente necesitarán algunos ::profession:: por aquí.",
			"Las instalaciones de Reducine necesitan mucha mano de obra. Seguro que encuentras un trabajo aquí."
		],
		[""],	// 6 - KARBONIS
		[	// 7 - SPIGNYSOS
			"Estamos sofocados aquí, ¡necesito aire fresco!",
			"¡Dicen que la superficie es tan brillante que apenas se pueden abrir los ojos!"
		],
		[	// 8 - POFIAK
			"Necesito algo de vegetación."

		],
		[""],	// 9 - SENEGARDE
		[	// 10 - DOURIV
			"¡Dicen que por allí todo lo que tienes que hacer es agacharte para coger los cristales! ¿No te parece increíble?",
			"Podría ser rico allí, parece que la superficie está cubierta de cristales."
		],
		[""],	// 11 - GRIMORN
		[	// 12 - DTRITUS
			"¡He oído que allí se puede empezar una carrera profesional de asustador de niños!"
		],
		[ 	// 13 - ASTEROBELT
			""
		],
		[	// 14 - NALIKORS
			"¡Unirse a los FURI para buscar aventura debe ser toda una experiencia!"
		],
		[	// 15 - HOLOVAN
			"Mi sueño es encontrar los kemilianos y vivir con ellos."
		],
		[	// 16 - KHORLAN
			"Me gustaría un poco de vegetación."
		],
		[	// 17 - CILORILE
			"Marine de aire: ¡bien está para lo que tengo!"
		],
		[""],	// 18 - TARCITURNE
		[""],	// 19 - CHAGARINA
	];


	  //////////////////
	 /// ITEM GIVER ///
	//////////////////

	public static var ITEM_GIVER_SALMEEN_COUSIN = "¡Hola Salmeen!\nHacía tiempo que no nos veíamos! ¿Necesitas algo? Mmm.... vienes con un amigo: veré si puedo encontrar lo que estás buscando.\n*Gregune abre un gran cofre en la parte trasera de la habitación*\nAquí tienes un traje espacial suptirneano, lo que quiere decir que tiene un par de mangas en la parte trasera que no te serán muy útiles, pero bueno, de algo te servirá. Está equipado con un jetpack que te permitirá moverte con facilidad. Suerte para los dos, ¡hasta pronto!";

	public static var ITEM_GIVER_BADGE_FURI = "¡Bienvenido compañero!\nEl RCEH necesita cualquier alma disponible para luchar contra la expansión de la humanidad. No tenemos políticas discriminatorias y tu orígenes humanos no son un obstáculo para unirse a nuestra causa. Puedes participar en las operaciones de sabotaje del ESCorp para el rescate de prisioneros en este sistema.\n¡Gracias por tu ayuda!";

	public static var ITEM_GIVER_SAUMIR = "¡Extraño noyaguldo! Soy Saumir.\nLos kemilianos están felices de poder darte la bienvenida. Nuestra gente vino a Holovan hace miles de años, no deseamos participar en los conflictos étnicos de tu joven civilización. Todavía tenéis que progresar en la historia para poder llegar a comprender el gran destino de Koshmerate.\nQue el Gran Kluc esté contigo extraño. Llévate esta bola duplicadora, te servirá de gran ayuda.";

	public static var ITEM_GIVER_SACTUS = "Hola prisionero.\nSoy el doctor Sactus, pero puedes llamarme Doc. Éste es mi laboratorio, donde construyo todo con los recursos metálicos de Grimorn. El Retrofusor está aquí listo, puedes llevártelo. Cuando lo uses, asegúrate de no pulsar el botón del ratón con el dedo anular, o acabarás teleportado al centro de la supernova de Zambreze, donde tu masa molecular sería terriblemente influida.\n¡Espero que hayas prestado atención a mis instrucciones! ¡Nos vemos!";
	public static var ITEM_GIVER_SAFORI_0 = "Mi nombre es Safori. Vine a Nalikors cuando mi planeta de origen, Karbonis, explotó.\nAhora estoy atascado en este planeta. Me gustaría trabajar otra vez: Soy un experto arquiniero. Puedo reconstruir cualquier máquina vieja si tengo los planos y el material necesario... Desafortunadamente, no hay ningún proyecto disponible por aquí.\nGracias por tu visita, ¡ya nos veremos!";

	public static var ITEM_GIVER_SAFORI_1 = "¡¡Estupendo!!! ¡Gracias a estas tablillas podré finalmente trabajar! Veamos... hmmmm parece interesante, es como un sistema antiguo de navegación. Tengo todo lo necesario para construirlo. Espera un momento, por favor. \n............\n............\n............\n............\n............\n\n¡Ahí tienes!\n¡Para ti! Gracias a este nuevo sistema de navegación, el rango del radar de tu envoltorio espacial ha sido mejorado.\nGracias por las tablillas, ¡las guardaré!!\nQue las puertas de Shamu estén abiertas para ti, amigo mío.";

	public static var ITEM_GIVER_COMBINAISON = "Hola prisionero, hermo preparado tu traje espacial. Por favor rellena el formulario DZ-578 y deja tus huellas dactilares en las zonas A, B y C de estos papeles.\n...\nGracias\n...\nAquí tienes tu traje espacial.\nBuena suerte.";

	public static var ITEM_GIVER_TABLET_KARBONIS_0 = "La Memoria de Karbonis ";
	public static var ITEM_GIVER_TABLET_KARBONIS_1 = [
		"corre en tus venas",
		"está en cada uno de nosotros",
		"no puede desaparecer",
		"brilla en tus ojos",
		"es un tesoro",
		"será salvada",
		"es el más preciado de los tesoros de Zonker",
		"está escrita en el corazón de Shamu",
		"no debe caer en las manos equivocadas",
		"está preservada en este lugar",
		"está escondida en cada uno de estos asteroides",
		"viaja a través del tiempo y del espacio",
	];
	public static var ITEM_GIVER_TABLET_KARBONIS_2 = "...\nCoge esta tablilla y protégela.";
	public static var ITEM_GIVER_TABLET_KARBONIS_3 = "Aquí no eres bienvenido.";

	public static var ITEM_GIVER_EMAP_0 = "Bienvenu terrien. Je pense que cette artefact ancien issu de ta civilisation pourrait t'aider a retrouver ta route. Je peux te l'échanger contre ::price:: minerais qu'en penses-tu ?  ";

	public static var SPY_SIGNAL_TITLE = "AVISO ENCUBIERTO";
	public static var SPY_SIGNAL_DESC = "¿Dar la señal ahora y comenzar tu misión encubierta?";
	public static var SPY_SIGNAL_CONFIRM = "AVISAR";
	public static var SPY_SIGNAL_CANCEL = "CANCELAR";

	public static var SPY_RETURN_NPC_52 = "Hola. Así que es usted, eh... Hagamos esto rápido. Solo ponga su dedo en este dispositivo para que pueda acceder a su envoltorio mediante su huella, sin código de anulación, y enviaremos estos datos directamente a Durand.";
	public static var SPY_RETURN_NPC_53 = "Qué historia tan loca, amigo mío. Pero confío en ti y te creo. Deberíamos hablar con Kefrid Shelfis ahora mismo. Vamos juntos: responderé por ti y me aseguraré de que puedas quedarte con nosotros.";
	public static var SPY_RETURN_NPC_54 = "¡El héroe del FURI! Ven rápido, amigo mío. Solo conecta este cable aquí y ejecutaremos un extractor de datos en la red del ESCorp de forma remota. ¡Ojalá consigamos algo bueno!";
	public static var SPY_RETURN_NPC_55 = "Sí, ya sabíamos de sus vínculos con el FURI. Pero oficialmente no había hecho nada sospechoso, así que no podíamos actuar. Que usted confiese nos ahorra un dolor de cabeza. Si su información es lo bastante buena, podemos limpiar su expediente y darle una buena prima. ¿Le parece bien?";
	public static var SPY_RETURN_NO_ANTENNA_52 = "¿Sin Antena KI-WI? No puedo acceder a la red sin ella. Vuelva cuando su envoltorio esté equipado.";
	public static var SPY_RETURN_NO_ANTENNA_54 = "¿Sin Antena KI-WI? No puedo acceder a la red sin ella. Vuelve cuando tu envoltorio esté equipado.";

	public static var BUTTON_PEOPLE = [
		"ACEPTAR",
		"RECHAZAR",
		"SALIR",
		"DENUNCIAR",
	];

	  ///////////////////
	 /// FURI MEMBER ///
	///////////////////

	public static var FURI_HELLO = [
		"¡Hola amigo!\n",
		"¡Hola compañero!\n",
		"¡Hola!\n",
		"Bienvenido a mi hogar\n",
	];

	public static var FURI_ARGUE = [
		"¿Sabes cuántos planetas están ocupados o minados por los humanos en el universo? Unos 35 millones. El 30% de estos planetas están operados por el ESCorp, el cual se acerca cada vez más a nuestro sistema.\n",
		"Desde que el ESCorp empezara a enviar prisioneros a nuestro sistema, algunos planetas como Tiboon o Licanos han sido devastados. Sus peligrosos experimentos han incluso provocado la explosión de Karbonis, un planeta en plena expansión.\n",
		"Desde su llegada, la desatención a las leyes naturales ha provocado enormes catástrofes: la explosión de Karbonis, el descenso de la natalidad de los Glurt de Moltear, la contaminación del océano de Supaline, etc. Una auténtica tragedia.\n",
		"El ESCorp empezó sus operaciones mineras y carcelarias en este sistema hace 30 años. Desde su llegada, su indiferencia hacia la naturaleza provocó enormes catástrofes. Los vientos solares son cada vez más cálidos, los Glurt de Moltear sufren un descenso de la natalidad... todas estas tragedias se deben a la expansión del ser humano.\n"
	];

	public static var FURI_REWARD_MIN = "¡Puedo ayudarte, compañero! Llévate estos :::rmin: minerales y úsalos con sabiduría.\nEs todo lo que me queda.";
	public static var FURI_REWARD_CAPS = "Tengo algo que puede ayudarte en tu aventura, ¡amigo mío! Llévate estos ::rcaps:: minerales.\nGracias, ¡nuestra lucha continúa!";

	public static var FURI_END_0 = "La Fundación de Unidad Racionalista de la Infinidad (FURI), ";
	public static var FURI_END_1 = [
				"sugiere alternativas para permitir a las gentes del universo usar los recursos sin dañar la biodiversidad de nuestro universo estelar.",
				"actúa en contra de la expansión incontrolada organizando sabotajes con el objetivo de reducir las grandes corporaciones humanas como el ESCorp",
			];

	public static var FURI_BETRAY = [
		"¡Ayuda!",
		"Has tomado una decisión muy triste, amigo.",
		"¿Por qué tanto odio?",
		"Supongo que el ESCorp te paga bien por este trabajo...",
	];

	public static var FURI_LUCK = [
		"¡Buena suerte!",
		"Cumple tu destino, humano. ¡Salva nuestro universo!",
		"¡Que las puertas de Shamu estén abiertas para ti!",
	];

	//////////////
	/// GOSSIP ///
	//////////////

	public static var GOSSIP_CRYSTAL = "En un vuelo rutinario de hiperespacio vi unos extraños resplandores rosas en ::coord::. Es muy raro encontrar eso a tal velocidad. Debe de haber algo interesante por allí.";


	public static var GOSSIP_NOYAUX_0 = [
		"Un equipo entero de hierro-criquet",
		"La cápsula del espacio de mi tío",
		"Una flota balixteana completa",
		"Un escuadrón de 4 envoltorios de prisioneros del ESCorp",
		"Una ballena estelar de unas 650 toneladas de peso",
	];

	public static var GOSSIP_NOYAUX_1 = " ha sido misteriosamente tragado por un punto negro en el espacio. El equipo de rescate de mi pueblo se pasó más de una semana en el área ::coord::, pero no encontró nada.";

	public static var GOSSIP_TABLET = "Sobreviví a la explosión de Karboni, pero toda mi familia pereció. Los restos de nuestra civilizacón flota en el espacio... *snif*. Mientras exploraba el cinturón de asteroides encontré una tablilla de karbonita en ::coord::. No pude llevarla conmigo porque era demasiado pesada pra mí.";

	public static var GOSSIP_ASPHALT = "Se dice que el ESCorp está trabajando en una superpotente bola perforadora en el sistema Stuklie, al sudeste de nuesta posición.\nTienen que mandarnos los resultados muy pronto.";

	public static var GOSSIP_DEFAULT = [
		"El FURI ha organizado varias revueltas. El año pasado una delegación de unos 350 representantes consiguieron obtener una reunión con el presidente de la confederación humana en la Tierra.",
		"Nunca volveré a ver a mis amigos de Karbonis. Déjame en paz. Vosotros los humanos no sabéis apreciar lo que de verdad tiene valor.",
		"Nebulae brilla tanto que a menudo molesta a los pilotos. Por ello nuestros pilotos nunca salen sin sus gafas de sol.",
		"Odio la compota.",
		"En el universo hay algunos conglomerados tan potentes que pueden invertir tus sentidos.",
		"El año pasado mis vacaciones en Samosa fueron horribles. ¡No tuvimos buen tiempo en toda una semana!",
		"Los conejo-robots nunca pudieron entrar en nuestro sistema. Creo que la gente debe quejarse menos del ESCorp. ¡Desde que los humanos llegaron aquí no ha habido ni una sola guerra más!",
		"Una patrulla de conejo-robots se llevó a mi abuela hace 28 años y nunca más la hemos vuelto a ver... Es muy difícil de decir, pero debo admitir que la presencia del ESCorp ha contribuido a la seguridad de nuestro sistema.",
	];

	public static var GOSSIP_MISSILE_0 = "Mientras estaba dando una vuelta en el área ::coord:: vi una carcasa de un misil viejo.\n";
	public static var GOSSIP_MISSILE_1 = [
		"El espacio se ha vuelto un lugar muy sucio.",
		"Los jóvenes no tienen respeto por nada...",
		"Espero que los coleccionistas de restos pudieran cogerlo.",
		"No me dejé llevar por el miedo a una explosión.",
		"Estaba en muy mal estado.",
	];
	public static var WEB_TEXTS:Map<String, String> = [
		// <!-- LANGAGE -->
		"date_fmt" => "%a, %B %d at %I:%M %p",
		"date_short" => "%A, %B %d",
		"locale1" => "es_ES.UTF-8",
		"locale2" => "ES",
		// <!-- GENERAL -->
		"err_unknown_action" => "Acción desconocida (::act::)",
		"err_already_logged" => "Ya estás conectado.",
		"err_must_login" => "Debes estar conectado para poder acceder a realizar esta acción.",
		"err_user_deleted" => "Este usuario ha sido bloqueado por un administrador. Por favor consulta el Reglamento del juego.",
		"err_not_enough_mineral" => "You don't have enough minerals!",
		"mineral_tooltip" => "<strong>Mineral</strong> recolectado<em>Úsalo con los mercaderes</em>",
		"page_title" => "AlphaBounce - HTML5 - El juego web: ¡el espacio infinito y quizás más!",
		"menu_missions" => "Misiones",
		"menu_my_page" => "Mi página",
		"menu_ranking" => "Clasificación",
		"btn_history" => "Historial",
		"btn_current_missions" => "Misiones en curso",
		"popup_validate" => "Aceptar",
		"help_use_option" => "Usar una opción en el juego",
		"help_missile" => "Misil",
		"help_pause" => "Pausa<em>(+ Opciones)</em>",
		"help_link" => "Ayuda",
		"footer_player_id" => "ID del jugador conectado:",
		"footer_player_nick" => "Apodo:",
		"logout" => "Desconexión",
		"ranking_loading" => "Cargando la clasificación...",
		"ranking_error" => "Error al cargar la clasificación",
		"ranking_title" => "Clasificación de mineros",
		"ranking_update" => "Actualizada cada 3 minutos",
		"user_position" => "Posición:",
		"user_exploration" => "Exploración:",
		"rank_tooltip_escorp" => "<strong>Misión ESCorp</strong> ::count::<em>Este rango en el ESCorp depende del número de misiones de limpieza completadas</em>",
		"rank_tooltip_furi" => "<strong>Misión FURI</strong> ::count::<em>Este rango FURI depende del número de prisioneros liberados</em>",
		"rank_tooltip_fugitive" => "<strong>Fugitivo</strong><em>Has abandonado el territorio del ESCorp sin autorización</em>",
		"fuel_tooltip" => "2403 cápsulas de <strong>hidrógeno</strong> (partidas)<em><img src='/img/icons/small_fuel_free.gif' alt=''/>x3 (diarias) <img src='/img/icons/small_fuel.gif' alt=''/>x2400 (permanentes)</em>",
		// <!-- USER/ACCOUNT -->
		"account_reseted" => "Tu cuenta ha sido reiniciada.",
		"email_changed" => "Tu email ha sido actualizado.",
		"password_changed" => "Tu contraseña ha sido actualizada.",
		"err_user_not_found" => "Este usuario no figura en nuestra base de datos.",
		"err_cant_send_email" => "Este usuario no especificó ninguna dirección de email o ha desactivado la opción de recordatorio de contraseña.",
		"password_sent" => "Tu contraseña ha sido enviada a ::email::",
		"err_pass_sent_today" =>
		"La contraseña de esta cuenta ya ha sido enviada hoy. Si no la recibiste, por favor espera un poco más y comprueba tu bandeja de entrada (y de spam...).",
		// <!-- FORUM -->
		"marked_as_readed" => "Todos los temas del foro han sido marcados como leídos.",
		"err_forum_title_empty" => "El título no puede estar vacío.",
		"err_content_too_short" => "Tu mensaje es demasiado corto.",
		"err_thread_locked" => "Este tema está cerrado.",
		"forum_move_confirm" => "El tema ha sido movido.",
		"err_forum_ban" => "Un moderador te ha baneado del foro. Por favor lee el reglamento del foro y respétalo.",
		"threadBookmarked" => "El tema ha sido añadido a tus favoritos.",
		"threadUnbookmarked" => "El tema ha sido suprimido de tus favoritos.",
		// <!-- ADMIN -->
		"admin_cleanup_done" => "Files cleaned up.",
		"mission_name_999" => "Mala suerte",
		"mission_end_999" => "Hoy no es tu día de suerte... el ESCorp te ofrece una Cápsula de Hidrógeno extra.",
		"mission_name_1000" => "Zona completada",
		"mission_desc_1000" =>
		"Prisionero, el ESCorp te recompensará con <em>::reward:: Minerales</em> si completas la zona <em>[::xmin::][::ymin::]</em> ... <em>[::xmax::][::ymax::]</em>",
		"mission_end_1000" => "
	Gracias prisionero, la zona ha sido completada y el ESCorp te ha recompensado con <em>::reward:: Minerales</em> para tu envoltorio espacial.
	",
		"mission_name_1001" => "Liberar un prisionero",
		"mission_desc_1001" =>
		"El FURI te dará <em>::reward:: Minerales</em> si liberas un prisionero situado en las siguientes coordenadas: <em>[::xmin::,::ymin::]</em>.",
		"mission_end_1001" =>
		"Enhorabuena, el prisionero ha elegido unirse a tu organización. <em>::reward:: Minerales</em> han sido enviados para tu envoltorio espacial.",
		"mission_name_1002" => "Transporte de pasajero",
		"mission_desc_1002" => "
		<p>Lleva a <strong>::tname::</strong> a <em>[::x::][::y::]</em>.</p>
		<p>El pago para este transporte ya ha sido realizado. Un envoltorio espacial de emergencia será usado por <strong>::tname::</strong> para su viaje.</p>
	",
		"mission_end_1002" => "¡::tname:: ha alcanzado su destino! Te da las gracias y abandona tu envoltorio espacial de emergencia.",
		// <!-- MISSIONS -->
		"mission_name_0" => "Test de entrada ESCorp",
		"mission_desc_0" => "
		<p>Hola, prisionero ::name::,</p>
		<p>Bienvenido a la ESCorp, corporación líder en <strong>extracción de minerales</strong>. Hemos transferido tu envoltorio espacial a una zona del universo inexplorada. La <em>posición</em> de tu llegada será mostrada del siguiente modo: <em>[0][0]</em>.</p>
		<p>Tienes que completar este área para poder recibir futuras órdenes. Te hemos transferido <strong>tres envoltorios espaciales</strong> para ayudarte en tu aventura. Buena suerte, prisionero. Mantén esperanza por tu retorno.</p>
	",
		"mission_end_0" => "
		Bien hecho, has controlado el envoltorio espacial a la perfección.
		<strong>Ahora podrás viajar a través del universo</strong>.
	",
		"mission_name_1" => "Licencia de perforación minera",
		"mission_desc_1" => "
		<p>Para obtener tu licencia de perforación y así ganar tu primera bola perforadora, tendrás que completar los <strong>3 niveles de licencia</strong> situados alrededor de tu posición.</p>
		<p>Asegúrate de <strong>no dejar la zona de la misión</strong>, la presencia de conglomerados férreos impedirá cualquier intento de escape.</p>
	",
		"mission_end_1" => "
	Buen trabajo, ya posees una bola perforadora de tipo RCD-20. Ahora los conglomerados férreos pueden ser destruidos.	
	",
		"mission_name_2" => "Una nueva colonia",
		"mission_desc_2" => "
		<p>Nuestros científicos indican que un planeta inhabitado se localiza cerca de tu posición actual. Lo llaman '<em>Supaline</em>'.</p>
		<p><strong>Visita todos los territorios de este planeta</strong> para crear una nueva colonia en Supaline.
		La atmósfera se encuentra altamente saturada de conglomerados de <strong>hidrógeno color morado</strong>. Pueden resintetizarse algunos segundos después de ser perforados.</p>
	",
		"mission_end_2" => "
		<p>Buen trabajo, Supaline se encuentra ahora bajo nuesrto control. Te hemos transferido 440 Minerales.</p>
		<p>No dudes en continuar la exploración de otros planetas. El ESCorp será generoso si envías valiosa información sobre los planetas de este sistema...</p>
	",
		"mission_name_3" => "Llamada de socorro",
		"mission_desc_3" =>
		"Tu envoltura espacial ha detectado <strong>una llamada de socorro proveniente del área <em>[4][-4]</em></strong>. La señal parece haber sido enviada desde una posición estándar de un envoltorio espacial de prisionero.",
		"mission_end_3" => "
		<p>Gracias amigo, te debo una. Mi nombre es <strong>Douglas</strong>. Ya hace casi un siglo desde que el ESCorp me transfiriera para descurbrir un planeta llamado <strong>Samosa</strong>, situado a varios eones de aquí.</p>
		<p>No soy demasiado viejo todavía por lo que no pierdo la esperanza en encontrar el camino a la Tierra. Déjame seguirte, te daré <strong>100 Minerales</strong>.</p>
	",
		"mission_name_4" => "Licanos rojos",
		"mission_desc_4" => "
		<p>Hemos detectado una explosión en la atmósfera de los <em>Licanos</em>. Parece que una nave no humana se ha estrellado en la superficie del planeta. Los laboratorios del ESCorp están muy interesados en recuperar los restos de la nave.</p>
		<p>Tienes suerte. Estás muy cerca de los <em>Licanos</em>. La misión es simple, pero ten cuidado porque el planeta tiene una alta actividad volcánica. Ayúdanos a <strong>obtener los 7 escombros</strong> marcados en tu mapa y cargaremos un programa de actualización permanente para tu envoltorio espacial.</p>
	",
		"mission_end_4" => "
	Enhorabuena, prisonero ::name::. Los laboratorios del ESCorp te agradecen la ayuda, pues ahora podrán encontrar una importante información. <strong>El programa de extensión</strong> que prometimos ha sido transferido a tu área de origen <em>[-1][0]</em>.	
	",
		"mission_name_5" => "En su último suspiro...",
		"mission_desc_5" => "",
		"mission_end_5" => "
	Las señales cardiacas de Douglas se están debilitando: \"No creo que pueda resistir mucho más tiempo, hijo. Te dejo <strong>mi envoltorio espacial</strong>, el cual se localiza en [-399][-76]. He estado viajando tanto tiempo... Gracias por tu ayuda, y gracias por haberme aportado algo de calor humano en este vacío espacial. Aquí todo es tan grande y frío para mí... Adiós.\"	
	",
		"mission_name_6" => "Símbolos extraños.",
		"mission_desc_6" => "",
		"mission_end_6" =>
		"Justo antes de dejar la superficie de <em>Tiboon</em>, ves acumulaciones de roca formando extraños símbolos en las dunas. Parece que han sido hechos por una forma de vida inteligente.",
		"mission_name_7" => "¿Vida en Tiboon?",
		"mission_desc_7" =>
		"Encuentra el autor de los extraños dibujos situados en las dunas de <em>Tiboon</em>. Quizás pueda ayudarte a aprender más sobre la zona en la que te encuentras.",
		"mission_end_7" =>
		"Has encontrado una forma de vida extraña. No entiende tu idioma pero parece que quiere subir a tu envoltorio espacial. Es posible que puedas aprender más sobre él en tu viaje...
	",
		"mission_name_8" => "Salmeen",
		"mission_desc_8" => "",
		"mission_end_8" =>
		"Tras varias semanas, empiezas a comprender el lenguaje hablado por el habitante de Tiboon. Te dice que su nombre es Salmeen, y que desconoce las razones por las que acabó en Tiboon. Parece muy interesado en tu exploración del universo. Su presencia puede ser útil. Para ayudarte, te ofrece <strong>200 Minerales</strong>.
	",
		"mission_name_9" => "Peligro: Balixt",
		"mission_desc_9" => "",
		"mission_end_9" => "
	A medida que avanzas, Salmeen parece más y más nervioso. Utiliza tu tarjeta holográfica para indicarte un planeta que considera peligroso. Su nombre es <em>Balixt [-9][-39]</em> y está controlado por una raza extraterrestre. Según Salmeen, es una raza combativa, pero deben tener información que puede facilitar tu exploración.
	",
		"mission_name_10" => "Hacia Balixt",
		"mission_desc_10" =>
		"Huellas de una civilización extraterrestre han sido detectadas cerca del área <em>[-9][-44]</em>. Es una oportunidad única para ayudarte a saber en qué lugar del universo te encuentras y hallar el camino hacia la Tierra.",
		"mission_end_10" =>
		"Estás llegando a Balixt. Los alrededores del planeta parecen estar repletos de <strong>reducines</strong>, centinelas pequeños que se encuentran en algunos conglomerados. Ten cuidado y evita sus rayos de luz si no quieres que tu envoltorio espacial sea desintegrado.",
		"mission_name_11" => "Invasión",
		"mission_desc_11" => "
		<p>Los <strong>reducines</strong> están ralentizando nuestro avance en este sector. La abierta hostilidad de los Balixteanos no nos deja otra opción, debemos atacarles duro y someter a las gentes de Balixt al ESCorp.</p>
		<p>Contamos contigo para esta misión. Si la finalizas con éxito, el ESCorp se compromete a pagar por la finalización de tu contrato. Tu encarcelamiento llegará a su fin y serás enviado en foto-tránsito hacia la Tierra.</p>
	",
		"mission_end_11" => "
		<p>Buen trabajo. Has eliminado a todos tus enemigos y el ESCorp te felicita por tus valientes actos. Sin embargo, tras múltiples intentos, nuestros abogados no pudieron obtener la autorización necesaria para enviarte a la Tierra en foto-tránsito.</p>
		<p>Debes continuar en prisión. Para compensarte, te hemos dado un <strong>nuevo envoltorio espacial</strong> que puede ayudarte en los taladros más duros.</p>
	",
		"mission_name_12" => "Misil abandonado",
		"mission_desc_12" => "
		Hemos detectado restos de un misil en el sector <em>[-1][-2]</em>. Si te diriges a tal lugar, podrás copiar la estructura de su diagrama molecular para tu envoltorio y aumentar tu capacidad de taladro.	
	",
		"mission_end_12" => "
		Felicitaciones. El misil contiene suficiente información para que pueda ser usada por el motor sintético de tu envoltorio espacial. Desde ahora <em>podrás enviar misiles pulsando la tecla ESPACIO de tu teclado</em>. Busca mercaderes o conglomerados especiales para recargar tus misiles. Si encuentras restos de naves útiles, podrás también aumentar el máximo número posible de misiles.
	",
		"mission_name_13" => "Un nuevo generador",
		"mission_desc_13" =>
		"El generador incluido en tu envoltorio espacial te permite únicamente viajar a un solo sector al mismo tiempo. Conocemos a un mercader zonkeriano en el área <em>[-2][3]</em>. No habla nuestro idioma, pero seguro que podrás negociar con él. Quizás puedas conseguir un generador más potente.",
		"mission_end_13" =>
		"Bien hecho. Ahora podrás moverte el doble de lejos con una sola Cápsula de Hidrógeno. No dudes en visitar a otros mercaderes, sus posiciones aparecerán ahora en tu mapa.",
		"mission_name_14" => "Nada puede parar el AR-57",
		"mission_desc_14" => "
	La unidad de estudio CHMK desea investigar ejemplos de roca de los planetas <em>Licanos[3][16]</em> y <em>Spignysos[-39][-9]</em>. Trae una muestra de sus terrenos y el ESCorp te permitirá probar una síntesis de su nuevo <strong>misil explosivo AR-57</strong>.	
	",
		"mission_end_14" =>
		"Bien hecho. La información obtenida de la investigación del AR-57 ha sido transferida a tu envoltorio. Las rocas obtenidas en Licanos y Spignysos te permitirán ahora sintetizar más misiles destructivos.",
		"mission_name_15" => "El Genemill",
		"mission_desc_15" => "
		Hace 50 años el ejército perdió un prototipo de generador muy importante en el área <em>[11][-1]</em>. El Genemill puede proveer energía sufiente como para cubrir las necesidades de un planeta entero. Nos gustaría encontrarlo para estudiar su funcionamiento.	
	",
		"mission_end_15" => "
		¡Buen trabajo, prisionero ::name::! Hemos recibido el Genemill. Un estudio más avanzado nos ayudará a desarrollar un futuro equipo para tu envoltorio espacial.	
	",
		"mission_name_16" => "Polvo de estrella",
		"mission_desc_16" => "
		<p>
		Una leyenda de Zonkeria cuenta que, hace mucho tiempo, hubo una gigantesca <strong>mancha interestelar</strong> en esta galaxia. Creaba eclipses en las estrellas a medida que avanzaba en el espacio y su desarrollo era tal, que una asteroplantación no fue suficiente. La mancha comenzó a devorar planetas y causó un gran pánico a lo largo de toda la galaxia.
		</p>
		<p>
		Afortunadamente, la raza dominante de los antekemilianos cazó la mancha. Su metabolismo fue desestabilizado por la inyección de productos tóxicos, y su estructura se desintegró poco a poco. <em>Siete órganos en forma de estrellas</em> fueron preservados de la destrucción y actualmente flotan a la deriva. La leyenda dice que aquél que los reúna podrá manipular el corazón del universo...
		</p>		
	",
		"mission_end_16" => "
		Enhorabuena. Lamentablemente, parece que los poderes de las estrellas se han debilitado mucho con el paso de los años. Por puro milagro, han llevado tu envoltorio más allá de sus límites y lo han extendido físicamente. Sus poderes parecen estar completamente agotados, al menos por ahora...
	",
		"mission_name_17" => "El medallón Zonkeriano",
		"mission_desc_17" => "",
		"mission_end_17" => "
		¡Tienes las tres piezas del medallón! Una vez ensambladas, una cálida luz se expande en el interior del envoltorio espacial y ahora parece <strong>más rápido y estable</strong>.		
	",
		"mission_name_18" => "Envoltorios espaciales enviados",
		"mission_desc_18" => "",
		"mission_end_18" => "
		Tu entrenamiento ha finalizado, prisionero ::name::. <strong>Los tres envoltorios especiales de emergencia</strong> han sido transferidos a otro prisionero. Pareces ser un buen minero, si trabajas duro podrás reducir tu condena. ¡Buena suerte!
	",
		"mission_name_19" => "Campo de asteroides",
		"mission_desc_19" => "",
		"mission_end_19" => "
		Tu <strong>radar</strong> ha sido dañado durante una travesía por un peligroso campo de asteroides. ¡Necesitas encontrar una tienda para arreglarlo!		
	",
		"mission_name_20" => "Ambro-X",
		"mission_desc_20" => "",
		"mission_end_20" =>
		"Salmeen está fascinado con la superficie de <em>Moltear</em>. No ha dejado el escáner de superficies desde hace días. Te muestra entusiasmado la posición de unas ruinas zonkerianas. Según él, contienen una cápsula de un gas extraño llamado <strong>Ambro-X</strong>. Si lo inyectas en los circuitos externos de ionización de tu radar, podrás incrementar su rango de forma significativa.
	",
		"mission_name_21" => "Bola perforadora: Soldado-OX",
		"mission_desc_21" => "
		<p>Buenas noticias, prisionero ::name::. Nuestro equipo de búsqueda ha descubierto un nuevo material, el cual puede destruir las estructuras atómicas de las moléculas parásitas que infectan tu sector.</p>
		<p>¡Debes alcanzar <em>Moltear</em> para recoger los objetos necesarios para sintetizar tu nueva bola perforadora!</p>
	",
		"mission_end_21" => "
		<p>La Soldado-OX te pertenece. Las moléculas explotarán al contacto con la bola.</p>
		<p>Una vez más, felicitaciones prisionero ::name::.</p>
	",
		"mission_name_22" => "Bola perforadora: OX-Delta ",
		"mission_desc_22" => "
		<p>Malas noticias, prisionero ::name:::. Hemos desarrollado una bola perforadora explosiva. Tiene el doble de poder  que tu bola actual. Sin embargo, ha sido accidentalmente transferida a una posición lejana: <em>[-532][123]</em>.</p>
		<p>Esta posición está fuera del Cinturón de Karbonis. Como sabes, <strong>los prisioneros NO pueden viajar a través los cinturones de asteroides</strong>. Olvida la bola perforadora y vuelve a tu actividad minera local.</p>
	",
		"mission_end_22" => "
		Tras un largo viaje, el OX-Delta acaba siendo tuyo. ¡Puedes perforar los conglomerados más resistentes dos veces más rápido! Sin embargo el OX-Delta no es precisamente la bola más poderosa del sistema Zonkeria... ¿Serás lo suficientemente astuto para encontrar la bola perforadora definitiva?
	",
		"mission_name_23" => "Prototipo desconocido",
		"mission_desc_23" => "
	Hola camarada ::name::. Las tropas de nuestros aliados Stukleen han destruido un convoi del ESCorp lejos al sudeste de tu actual posición. Parece que en el interior del convoi había <strong>un prototipo de mucho valor</strong>, pero perdimos contacto con nuestro equipo cuando entraron en la nave nodriza. Cinco horas después nuestros detectores captaron una onda destructiva de miles de Dhz. Según nuestros cálculos, el origen de la onda se encuentra a centenas de sectores de aquí: <em>[450][826]</em>. Ve a ver qué está pasando allá, necesitamos comprender qué es lo que había en esa nave ultra-secreta.	
	",
		"mission_end_23" => "Tienes en tus manos una bola desconocida. Puedes leer \"Asfalto AR-SRX\" en la superficie de su carcasa...",
		"mission_name_24" => "Campo de asteroides",
		"mission_desc_24" => "",
		"mission_end_24" =>
		"Tu <strong>radar</strong> ha sido dañado cuando intentabas atravesar ese campo de asteroides. ¡Encuentra el astropuerto más cercano para poder arreglarlo!",
		"mission_name_25" => "Campo de asteroides",
		"mission_desc_25" => "",
		"mission_end_25" =>
		"Tu <strong>radar</strong> ha sido dañado cuando intentabas atravesar ese campo de asteroides. ¡Encuentra el astropuerto más cercano para poder arreglarlo!",
		"mission_name_26" => "Campo de asteroides",
		"mission_desc_26" => "",
		"mission_end_26" =>
		"Tu <strong>radar</strong> ha sido dañado cuando intentabas atravesar ese campo de asteroides. ¡Encuentra el astropuerto más cercano para poder arreglarlo!",
		"mission_name_27" => "MAS-Z y antimateria",
		"mission_desc_27" => "
		El ESCorp ha terminado de construir el reactor antimateria más grande que jamás haya existido. Cada minero que pueda proveernos con <strong>4 antimaterias nucleares</strong> recibirá una actualización permanente para sus misiles denominada <strong>Modelo MAS-Z</strong>. Este modelo puede destruir instantánemante cualquier tipo de conglomerado.		
	",
		"mission_end_27" => "
		Gracias, prisionero ::name::. El modelo de misil MAS-Z ha sido transferido a tu envoltura espacial. Desde ahora no habrá más conglomerados que se resistan a tu potencia perforadora.		
	",
		"vig27" => "masz",
		"mission_name_28" => "El cinturón de Karbonis",
		"mission_desc_28" => "
		Prisionero ::name::, tus movimientos te han llevado junto al cinturón de Karbonis. 
		El radar del ESCorp no cubre más allá de esa zona. Por tanto, 
		<strong>abandonar esa zona está formalmente prohibido</strong>. 
		Por favor regresa al punto de origen <em>[0][0]</em>.
		Si persiste, serás declarado <strong>\"fugitivo interestelar\"</strong> por parte del ESCorp y las actualizaciones de tu envoltorio serán desinstaladas.
	",
		"mission_end_28" => "		
	<p>A..bas d. atr.v...r el c.....n d. aste.....s. Es c...le...e.te intol.r.ble. T... int..to de evasi.n es casti.... ... .l ES..rp.</p>
	<p><strong>Parece que el ESCorp ha tenido tiempo para destruir la extensión de software antes de perder totalmente la señal de tu envoltorio.</strong></p>
	",
		"vig28" => "asterobelt",
		"mission_name_29" => "Salmeen el mecánico, paso 1",
		"mission_desc_29" => "
		Tras estudiar la estructura de tu envoltorio, Salmeen piensa que puede modificarlo para permitirte sobrevolar planetas. Para ello, necesita unos materiales específicos que pueden ser encontrados en restos de naves que flotan al este de tu punto de origen. La primera pieza está localizada en <strong>[44][-5]</strong>.		
	",
		"mission_end_29" => "
		Gracias a los elementos obtenidos de los restos, Salmeen ha podido mejorar el escudo externo de tu envoltorio y ha instalado un <strong>reactor de superficie</strong>. Ahora puedes atravesar la atmósfera y explorar planetas. Sin embargo, recuerda que cada aterrizaje a un planeta costará una cápsula de hidrógeno. ¡Recuerda regresar al espacio exterior antes de quedarte sin combustible!
	",
		"vig29" => "salmeen_mecano",
		"mission_name_30" => "Salmeen el mecánico, paso 2",
		"mission_desc_30" => "
		<p>Ahora que puedes sobrevolar los planetas en sus atmósferas, necesitarás poder aterrizar. Salmeen puede construir patas de aterrizaje <strong>desmantelando un envoltorio fuera de servicio propiedad de un comerciante cercano</strong>. Te costará <strong>400 minerales</strong>, pero merecerá la pena.</p>
		<p>Cuando estés listo para realizar esta modificación, dirígete a la tienda localizada al oeste de Supaline, en <em>[-12][-1]</em>.</p>
	",
		"mission_end_30" => "
		Tras desmantelar un envoltorio fuera de servicio en el comerciante, Salmeen consigue añadir <strong>dos patas de aterrizaje</strong> a tu envoltorio. ¡Pruébalos y ve a darte un paseo en <em>Supaline</em>! Cuidado con el aterrizaje: debes coger una zona despejada y posar tu envoltorio con suavidad.
	",
		"vig30" => "salmeen_mecano2",
		"mission_name_31" => "El traje Espacial",
		"mission_desc_31" => "
		Prisionero ::name::, hemos detectado una modificación no autorizada de tu envoltorio. Sin embargo, el ESCorp no te castigará, pues ha decidido montar una <strong>célula de mineros de superficie</strong>. En este momento sólo puedes aterrizar tu envoltorio en Supaline, donde la atmósfera es correcta para la especie humana. El ESCorp te permitirá probar su nuevo traje espacial DCC-EXT, el cual te permitirá explorar libremente la superficie de cualquier planeta. Busca a nuestro agente localizado en <em>[76][-20]</em> para obtener tu traje.		
	",
		"mission_end_31" => "
		Enhorabuena, prisionero ::name::, has optado por la mejor elección. Ahora eres miembro de la célula de mineros de superficie del ESCorp. Aquí tienes <strong>400 Minerales</strong> como bono de incorporación para compensar el costo de tu equipo.		
	",
		"vig31" => "combi",
		"mission_name_32" => "El traje espacial Gregune ",
		"mission_desc_32" => "
	Salmeen te comenta que tiene un primo llamado Gregune en Supaline (<em>[-7][2]</em>). Gregune es un antiguo mercenario famoso por sus actos de piratería en la galaxia. Actualmente, ya jubilado, pasa sus días en una pequeña celda en <em>Supaline</em>. Salmeen cree que Gregune tiene muchos <strong>trajes espaciales</strong>. ¿Y si tuviera uno para humanos?	
	",
		"mission_end_32" => "Gracias al traje de Gregune, ¡ya puedes dejar tu nave y pasearte en cualquier planeta!!",
		"vig32" => "combi_gregune",
		"mission_name_33" => "Signos de vida",
		"mission_desc_33" =>
		"No hay noticias del ESCorp desde que pasaste el cinturón de Karbonis. Sin embargo cuando te levantaste esta mañana, observaste una señal en la posición <em>[67][153]</em> de tu escáner. ¿Será una trampa?",
		"mission_end_33" =>
		"Saludos prisionero, soy <strong>Kefrid Shelfis</strong>, comandante del <strong>FURI</strong> (Fundación de Unidad Racionalista de la Infinidad). Nuestra comunidad se opone a la expansión de la humanidad en el espacio. Condenamos las intenciones colonizadoras del ESCorp y cualquier otra forma de explotar sin límite los recursos de nuestra galaxia. ¡Bienvenido al FURI!",
		"vig33" => "space_call",
		"mission_name_34" => "El FURI",
		"mission_desc_34" =>
		"Compañero ::name::, si quieres unirte activamente a nuestro movimiento y luchar contra el ESCorp, contacta con nuestro oficial de la misión. Se encuentra en la superficie de <em>Nalikors</em> en <em>[64][154]</em>.",
		"mission_end_34" => "Gracias por tu ayuda. Esperamos librar al sistema zonkeriano del yugo del ESCorp.",
		"vig34" => "join_furi",
		"mission_name_35" => "La Lucha",
		"mission_desc_35" => "
	Prisionero ::name::, como ya sabes, un grupo extremista de aliens está bloqueando nuestras actividades en este sector. Si ves a un miembro de esta organización contamos contigo para defender los intereses del ESCorp. Te hemos transferido 400 minerales para ayudarte en esta misión. Recibirás 100 minerales más por cada miembro que encuentres.
	",
		"mission_end_35" => "",
		"vig35" => "lutte",
		"mission_name_36" => "Espionaje",
		"mission_desc_36" => "
	Hemos descubierto la posición del planeta <em>Nalikors</em> donde están refugiados la mayoría de los rebeldes FURI. Necesitamos vistas aéreas de este planeta localizado en <em>[64][154]</em>. Para llevar a cabo esta misión, <strong>el ESCorp te autoriza a atravesar el cinturón de Karboni</strong>. Si tienes éxito en esta misión, el ESCorp te ofrecerá un bonus de 1500 minerales.
	",
		"mission_end_36" => "
	Gracias prisionero ::name::, <strong>1500 minerales</strong> han sido transferidos a tu envoltorio. El ESCorp confía plenamente en ti. Ya puedes oficialmente viajar más allá de las fronteras sin temer ninguna represalia.
	",
		"vig36" => "espi",
		"mission_name_37" => "¡Y ya van 100!",
		"mission_desc_37" => "
	Hola Prisionero ::name::, para compensarte por tu misión minera número 100, te transferimos una nueva extensión para tu posición. El ESCorp te agradece por tu lealtad. Continúa así y tu liberación anticipada será pronto una realidad.
	",
		"mission_end_37" => "
	La extensión de tu envoltorio ya te pertenece. Por favor, no dudes en contactar con nuestros técnicos del ESCorp en caso de un mal funcionamiento o de efectos colaterales.	
	",
		"vig37" => "100m",
		"mission_name_38" => "¡El cristal rosa!",
		"mission_desc_38" => "
	Hola prisionero ::name::, el nuevo departamento de estudio CHMK ha encontrado un cristal extremadamente raro que posee un poder destructivo <strong>dos veces más fuerte que el AR-57</strong>. Una pequeña modificación en la síntesis actual de tu motor te permitirá trabajar los sectores en unos pocos movimientos. Necesitamos 5 cristales rosas para sintetizar este misil. La primera muestra que hemos encontrado está en <em>[310][-50]</em>. Es posible que haya más en ese área...
	",
		"mission_end_38" => "
	¡Enhorabuena prisionero ::name::! Los datos del misil AR-SRX han sido transferidos a tu envoltorio.	
	",
		"vig38" => "rose",
		"mission_name_39" => "El acelerador de Sintrógeno",
		"mission_desc_39" => "
		<p>Hola compañero ::name::. Algunos miembros de la diáspora Karbonite de Nalikors nos explicaron que su nación lleva controlando la <strong>síntesis de minerales</strong> desde hace mucho tiempo. Quizás seamos capaces de encontrar los medios para generar algunos minerales si encontramos información sobre esta tecnología.</p>
		<p>Hemos transferido a tu envoltorio la posición de 8 asteroides del cinturón de Karboni. Visítalos para encontrar información.</p>
	",
		"mission_end_39" => "¡Al fin obtuvimos todos los documentos! ¡Vuelve lo más pronto posible a Nalikor para recoger tu recompensa!",
		"vig39" => "syntro",
		"mission_name_40" => "Holovan, tierra de paz",
		"mission_desc_40" => "
	<p>Hola compañero ::name::, nos gustaría ofrecerte un viaje al planeta <em>Holovan</em> localizado en <em>[-150][111]</em>. Este planeta alberga la más antigua civilización de este sistema: <em>Los Kemilianos</em>.</p>
	<p>Actualmente no queda casi nada de su civilización, pero nos gustaría localizar su portavoz para hacerle compartir nuestra causa. Para ello, por favor vuela sobre Holovan para analizar las fotos aéreas tomadas desde tu envoltorio. <strong>El 100% de la superficie debe ser explorado</strong>. ¡Buena suerte compañero!</p>
	",
		"mission_end_40" => "¡Estupendo! ¡Lo encontramos! ¡Está en <em>[-148][108]</em>!",
		"vig40" => "holo_peace",
		"mission_name_41" => "Khorlan: el planeta de Salmeen",
		"mission_desc_41" => "
		Salmeen se las ha arreglado para localizar su planeta de origen, <em>Khorlan</em>, gracias al ordenador de abordo. Parece que está en la dirección noreste de tu punto de origen. Salmeen estima que la posición debe de estar a <strong>150 bloques</strong>, por lo que es un viaje largo. Te promete que sus hijos (tiene 237) se mostrarán muy generosos contigo si lo llevas de vuelta con ellos.
	",
		"mission_end_41" => "
		Las mejilas de Salmeen brillan de felicidad cuando divisa los prados de Khorlan. No había regresado desde largos años. Tras varios días de descanso en el planeta, los hijos de Salmeen te fabrican un nuevo envoltorio de emergencia. Salmeen te da también <strong>1000 Minerales</strong>. Ahora es momento de partir de nuevo.
	",
		"vig41" => "khor_salmeen",
		"mission_name_42" => "El Retrofusor",
		"mission_desc_42" => "
	Hola, prisionero ::name::. Hemos preparado tu envoltorio con un prototipo de <strong>Retrofusor de Litio</strong>. El departamento de pruebas de CHMK le gustaría experimentar su uso contigo. En teoría, este sistema debería permitirte trasladarte a la posición original de tu envoltorio tanto como quieras. En la práctica no estamos seguros de que podamos controlar la estabilidad espaciotemporal de tu envoltorio. Para probar este nuevo prototipo, por favor ve a la residencia del Doctor Sactus en Grimorn (<em>[83][-123]</em>).
	",
		"mission_end_42" => "
	El <strong>Retrofusor</strong> es tuyo. Para regresar a la posición <em>[0][0]</em>, usa la tecla intro de tu interfaz.	
	",
		"vig42" => "retrofuser",
		"mission_name_43" => "Memoria de Karbonis",
		"mission_desc_43" => "",
		"mission_end_43" => "
	Enhorabuena, la información oculta en los asteroides de Karbonis ha sido encontrada. Tras descifrar su contenido, consigues dibujar los planos de un sistema de navegación totalmente innovador. Para poder activarlo, debes encontrar a un <strong>arquingeniero</strong> que tenga la capacidad de leer el plano.
	",
		"vig43" => "mem_karbonis",
		"mission_name_44" => "El arquingeniero",
		"mission_desc_44" => "Encontrar en el universo un arquingeniero capaz de leer los glifos karbónitos.",
		"mission_end_44" => "¡El sistema de navegación Karbonis ya es tuyo! ¡El rango de tu radar ha aumentado!",
		"vig44" => "mem_karbonis",
		"mission_name_45" => "Los guardianes de Cilorile",
		"mission_desc_45" =>
		"¡Atención prisionero ::name::! Soy el coronel Pleriot, encargado de la escuadra de bombarderos terrestres de la federación. Para continuar con sus experimentos, nuestros científicos necesitan una sustancia explosiva rara: el kuakan. Hemos detectado una cantidad anormalmente alta de este mineral en la atmósfera del planeta <em>Cilorile [78][-23]</em>. Ayúdanos a recolectar el kualan en el <strong>100%</strong> de la superficie de este planeta. Si lo consigues, ¡el ejército te recompensará como es debido!",
		"mission_end_45" =>
		"Bien hecho prisionero ::name::, hemos transferido a tu envoltorio el programa de síntesis de nuestro nuevo modelo de mina FORA 7R-Z. Será automáticamente sintetizada en un conglomerado cuando alcances una zona de perforación.",
		"vig45" => "mines",

		"mission_name_48" => "Una prueba de lealtad",
		"mission_desc_48" => "<p>Hola prisionero ::name::. Hasta ahora has sido un recurso muy valioso para el ESCorp, pero tu próximo encargo es muy peligroso. Para asegurarnos de que eres el indicado, te pediremos que alcances un total de 150 zonas completadas, para demostrar tu lealtad interminable al ESCorp. Nos pondremos en contacto si lo consigues.</p>",
		"mission_end_48" => "<p>Enhorabuena, prisionero. Mantente a la espera de un mensaje prioritario de nuestro jefe de operaciones especiales, el general Durand</p>",

		"mission_name_49" => "Una prueba de valentía",
		"mission_desc_49" => "<p>Hola camarada ::name::. Hasta ahora has sido un elemento esencial de la causa del FURI, pero tu próximo encargo es muy peligroso. Para asegurarnos de que eres el indicado, te pediremos que alcances un total de 150 liberaciones de prisioneros, para demostrar tu valentía interminable al impulsar nuestra lucha. Nos pondremos en contacto si lo consigues.</p>",
		"mission_end_49" => "<p>¡Bien hecho, camarada! Nuestro líder desea hablar contigo directamente sobre tu nuevo encargo.</p>",

		"mission_name_50" => "El hombre adecuado en el lugar equivocado",
		"mission_desc_50" => "<p>Hola prisionero ::name::. Habla el general Durand, del departamento de operaciones especiales del ESCorp. Seré breve: tu próximo encargo es infiltrarte en profundidad, unirte a las filas del FURI para nosotros y ganarte su confianza. Te proporcionaremos una coartada para tu expulsión del ESCorp, y solo yo sabré la verdad. Si aceptas esta misión, dirígete a <em>[62][146]</em> y da la señal una vez allí. Entonces escenificaré públicamente tu «traición».</p>",
		"mission_end_50" => "<p>Tu misión encubierta comienza ahora. Pude dejarte conservar tu software de extensión, pero es todo el apoyo que recibirás. Volveré a ponerme en contacto cuando considere que te has ganado la confianza de los líderes del FURI.</p>",

		"mission_name_51" => "Tras las líneas enemigas",
		"mission_desc_51" => "<p>¡Camarada ::name::! Habla <strong>Kefrid Shelfis</strong>. Me alegra volver a hablar contigo, pues hoy es verdaderamente un día glorioso. Te enviamos de nuevo en misión encubierta al ESCorp. Te abrirás camino allí hasta obtener acceso a su tecnología más avanzada y a sus secretos más profundos. Uno de nuestros agentes encubiertos allí manipulará el sistema con una identidad falsa para ti, de modo que el ESCorp piense que eres un prisionero común. Dirígete a <em>[2][2]</em> y da la señal una vez allí. Entonces activaremos un reinicio del ordenador de tu envoltorio para volver a introducirte en los archivos del ESCorp.</p>",
		"mission_end_51" => "<p>Tu misión más peligrosa comienza ahora. Recuerda que hasta que recibas luz verde del ESCorp, NO debes cruzar el cinturón de Karbonis, ¡o toda esta misión se arruinará! Volveremos a ponernos en contacto cuando sea el momento de sacarte de allí. ¡Buena suerte!</p>",

		"mission_name_52" => "De vuelta al remitente",
		"mission_desc_52" => "<p>Hola prisionero ::name::. Habla el general Durand. Has hecho un gran trabajo hasta ahora en tu misión de infiltración, sobre todo al recuperar ese prototipo secreto de bola que nos robaron esos rebeldes. Pero ha llegado el momento de que vuelvas a casa. Asegúrate de que tu envoltorio lleve una Antena KI-WI, dirígete a [75][-26] y aterriza allí. Un técnico de operaciones especiales del ESCorp usará tu alta acreditación en la red del FURI para descargar hasta el último dato que podamos conseguir. Se restablecerán tu rango y tu estatus dentro del ESCorp, se revelará la verdad sobre tu misión y te recompensaremos con 15.000 minerales y una reducción de condena por un trabajo bien hecho.</p>",
		"mission_end_52" => "<p>¡Bien hecho, prisionero ::name::! Operaciones especiales estará muy ocupada con todos esos datos que nos has traído. Tu rango y tu estatus han sido restablecidos. Te hemos transferido 15.000 minerales y hemos reducido tu condena un 10 %. También puedes quedarte con todo lo que obtuviste durante tu infiltración. Durand fuera.</p>",

		"mission_name_53" => "Familia elegida",
		"mission_desc_53" => "<p>No dejas de repetir en tu cabeza la transmisión de Durand. Sabes que tu condena es perpetua: por mucho que recorten, nunca te dejarán salir. Así que tal vez, solo tal vez... ¿deberías contarles a tus amigos actuales lo que ocurre? Después de todo, tienes información interna del ESCorp, algo que debería resultarles muy valioso... Un amigo de confianza vive en [67][151]. Si quieres quedarte en el FURI, probablemente deberías hablar con él.</p>",
		"mission_end_53" => "<p>Fiel a su palabra, fuisteis juntos a ver a Kefrid Shelfis y lo confesaste todo. Tras un largo interrogatorio en el que revelaste todo lo que sabías sobre el ESCorp, aceptó que siguieras siendo miembro de pleno derecho del FURI e incluso te dio 15.000 minerales como agradecimiento por tu honestidad y tu información.</p>",

		"mission_name_54" => "Un lazo inquebrantable",
		"mission_desc_54" => "<p>¡Hola camarada ::name::! Habla Kefrid Shelfis. Tu misión de espionaje parece ir de maravilla. Ese nuevo misil tuyo en particular es muy impresionante. Pero me temo que tu tapadera está a punto de quedar al descubierto. Debes retirarte ahora mismo. Vuelve a [64][151] con una Antena KI-WI y aterriza allí: un amigo mío intentará extraer todos los archivos a los que llegue tu acceso en la red del ESCorp. Cuando termine, volverás a ser oficialmente uno de los nuestros, ¡y he logrado reunir 15.000 minerales para el regreso de nuestro héroe!</p>",
		"mission_end_54" => "<p>¡Bienvenido de vuelta, camarada! Hoy es probablemente el mejor día que ha vivido el FURI. Hemos descubierto secretos muy jugosos que el ESCorp habría preferido mantener bien enterrados. Aquí tienes tus 15.000 minerales, ¡y asegúrate de dar buen uso a toda esa tecnología del ESCorp que has robado!</p>",

		"mission_name_55" => "Más vale malo conocido",
		"mission_desc_55" => "<p>Desde que recibiste noticias de Shelfis, no dejas de preguntarte si el FURI es de verdad tu lugar. Después de todo, el ESCorp no te envía a misiones peligrosas para liberar prisioneros, y te deja probar su tecnología más avanzada, lo que te ha venido de maravilla hasta ahora. Quizás lo que necesitas es una vida tranquila. Sabes que hay una sede local de operaciones especiales del ESCorp en Cilorile, en [80][-24]. ¿Quizás podrías negociar tu permanencia definitiva en el ESCorp, e incluso una recompensa, a cambio de todo lo que sabes sobre el FURI?</p>",
		"mission_end_55" => "<p>Tu información fue lo bastante útil, prisionero. Gracias a ti podremos aplastar al FURI de una vez por todas. Borramos discretamente de tu expediente todos los rastros molestos que dejaron tus antiguos amigos y, para guardar las apariencias, te enviamos una recompensa de 15.000 minerales como «prima especial» por tu ayuda.</p>",

		"mission_name_X" => "La carrera del mineral",
		"mission_desc_X" =>
		"La realización del proyecto Beridim-7VX reclama muchos más recursos de lo previsto. El ESCorp está siendo muy solicitado y debe acelerar su producción de minerales. Prometemos al primer detenido que consiga 200 unidades de mineral una prima excepcional de 24 cápsulas de hidrógeno sólidas.",
		"mission_end_X" => "Enhorabuena, las 200 unidades de mineral acaban de ser transferidas hacia la cuenta del ESCorp. Te hemos enviado las 24 CSH.",
		"inv_extra_life" => " vida extra",
		"inv_extra_lifes" => " vidas extra",
		"inv_missile_head_0_title" => "Misil estándar",
		"inv_missile_head_0_desc" => "Mantén pulsada la barra espaciadora para lanzar un misil destructor.",
		"inv_missile_head_1_title" => "Misil AR-57",
		"inv_missile_head_1_desc" => "Su potencia explosiva le permite destruir hasta 9 ladrillos de un solo disparo.",
		"inv_missile_head_2_title" => "Misil MAS-Z",
		"inv_missile_head_2_desc" => "Puede destruir cualquier conglomerado.",
		"inv_missile_head_3_title" => "Misil AR-SRX",
		"inv_missile_head_3_desc" => "Daño de área considerablemente mejorado. Este misil puede destruir hasta 25 conglomerados.",
		"inv_missile_opt_0_title" => "Reactores laterales",
		"inv_missile_opt_0_desc" => "Tu envoltorio puede girar más rápido para lanzar misiles.",
		"inv_missile_opt_1_title" => "Refrigerante líquido",
		"inv_missile_opt_1_desc" => "El envoltorio puede disparar misiles más rápido.",
		"inv_missile_opt_2_title" => "Motor de síntesis perpetua",
		"inv_missile_opt_2_desc" => "El envoltorio genera un misil en cada nuevo sector.",
		"inv_generator_title" => "Generador del envoltorio",
		"inv_generator_desc" => "Permite recorrer ::n:: casillas por cápsula de hidrógeno.",
		"inv_ball_0_title" => "Bola perforadora RCD-20",
		"inv_ball_0_desc" => "Puede destruir los conglomerados ferrosos.",
		"inv_ball_1_title" => "Bola OX-Soldado",
		"inv_ball_1_desc" => "Puede destruir las moléculas parásitas.",
		"inv_ball_2_title" => "Bola OX-Delta",
		"inv_ball_2_desc" => "Su potencia de perforación se duplica.",
		"inv_ball_3_title" => "Bola secreta:<br>Asphalt-project",
		"inv_ball_3_desc" => "Bola de efectos desconocidos.",
		"inv_radar_title" => "Radar",
		"inv_radar_desc" => "La señal del radar te permite alcanzar posiciones desconocidas situadas a ::n:: casillas de tu zona explorada.",
		"inv_pod_title" => "Patas de aterrizaje",
		"inv_pod_desc" => "Estas patas retráctiles de ::n:: metros de largo te permiten aterrizar en un suelo suficientemente plano.",
		"inv_reactor_title" => "Reactor de superficie",
		"inv_reactor_desc" => "Te permite sobrevolar los planetas; su potencia es de ::n:: unidad(es).",
		"inv_map_0_title" => "Mapa de los mercaderes",
		"inv_map_0_desc" => "Todas las mejores direcciones para mejorar tu envoltorio a cambio de algunos minerales.",
		"inv_map_1_title" => "Mapa de misiles",
		"inv_map_1_desc" => "Encuentra el rastro de todos los restos de misiles para mejorar tu capacidad de síntesis de misiles.",
		"inv_map_2_title" => "Mapa de los agujeros negros",
		"inv_map_2_desc" => "Los agujeros negros te permitirán viajar rápidamente de un extremo a otro de la galaxia.",
		"inv_drone_title" => "Robot de apoyo",
		"inv_drone_desc" => "Puede desactivar las trampas presentes en algunos conglomerados.",
		"inv_drone_opt_0_title" => "Herramientas de perforación",
		"inv_drone_opt_0_desc" => "Tus robots desmontan los centinelas más rápido.",
		"inv_drone_opt_1_title" => "Soporte para el motor",
		"inv_drone_opt_1_desc" => "Tus robots se desplazan más rápido.",
		"inv_drone_opt_2_title" => "Convertidor",
		"inv_drone_opt_2_desc" => "Tus robots convierten los centinelas en mineral.",
		"inv_drone_opt_3_title" => "Colector",
		"inv_drone_opt_3_desc" => "Tus robots pueden recoger el mineral en tu lugar.",
		"inv_pass_0_title" => "Acreditación Alfa",
		"inv_pass_1_title" => "Acreditación Beta",
		"inv_pass_2_title" => "Acreditación Ceta",
		"inv_pass_desc" => "Uno de los tres pases que te autorizan a usar la bola perforadora en este sistema.",
		"inv_tablet_title" => "Tableta Karbonita",
		"inv_tablet_desc" => "Efecto desconocido",
		"inv_earthmap_title" => "Mapa PID",
		"inv_earthmap_desc" => "Es un mapa de origen terrestre. Una vez reconstruido, te dará las coordenadas de un planeta. Todavía te faltan ::n:: parte(s).",
		"inv_earthmap_complete_title" => "Mapa PID completo",
		"inv_earthmap_complete_desc" => "Es un mapa de origen terrestre. El planeta que se dibuja ante tus ojos te resulta familiar. En el centro del mapa hay unas coordenadas inscritas.",
		"inv_star_0" => "Estrella roja",
		"inv_star_1" => "Estrella naranja",
		"inv_star_2" => "Estrella amarilla",
		"inv_star_3" => "Estrella verde",
		"inv_star_4" => "Estrella turquesa",
		"inv_star_5" => "Estrella azul",
		"inv_star_6" => "Estrella morada",
		"inv_gadget_0_title" => "Gafas de sol",
		"inv_gadget_0_desc" => "Anula los efectos de las moléculas flash y mejora la visibilidad de algunos cúmulos estelares demasiado luminosos.",
		"inv_gadget_2_title" => "Antena KI-WI",
		"inv_gadget_2_desc" => "Radar extraterrestre de alimentación vitaminada (C y E). Amplifica todas las señales de radio circundantes.",
		"inv_gadget_4_title" => "Ambro-X",
		"inv_gadget_4_desc" => "Aumenta el alcance de tu radar en un punto.",
		"inv_gadget_5_title" => "Acelerador sintrogénico",
		"inv_gadget_5_desc" => "Genera 5 minerales al completar cada sector.",
		"inv_gadget_6_title" => "Retropropulsor de litio",
		"inv_gadget_6_desc" => "Te devuelve a tu posición de origen en un abrir y cerrar de ojos.",
		"inv_gadget_7_title" => "Traje espacial",
		"inv_gadget_7_desc" => "Puedes salir de tu envoltorio en los planetas donde el aire no es respirable.",
		"inv_gadget_10_title" => "Genemill",
		"inv_gadget_10_desc" => "Motor de fisión de cuarta generación; fue transferido al ESCorp.",
		"inv_gadget_12_title" => "Gemelador de Saumir",
		"inv_gadget_12_desc" => "Durante la síntesis de tu primera bola perforadora, el gemelador crea una segunda bola idéntica.",
		"inv_gadget_medal_title" => "Medallón zonkeriano",
		"inv_gadget_medal_desc" => "La increíble energía que desprende permite mejorar la estabilidad y la rapidez de los desplazamientos del envoltorio.",
		"inv_gadget_medal_incomplete_title" => "Medallón incompleto",
		"inv_gadget_medal_incomplete_desc" => "Es un pequeño medallón zonkeriano; parece incompleto.",
		"inv_gadget_antimat_title" => "Núcleos de antimateria",
		"inv_gadget_antimat_desc" => "Un poder de destrucción colosal; posees ::n::/4",
		"inv_gadget_mine_title" => "Mina FORA 7R-Z",
		"inv_gadget_mine_desc" => "Mina perforadora de síntesis automática. Posees ::n::/4",
		"inv_gadget_lycans_title" => "Piedra de Lycans",
		"inv_gadget_lycans_desc" => "Su temperatura no ha bajado desde que la subiste al envoltorio.",
		"inv_gadget_spignysos_title" => "Piedra de Spignysos",
		"inv_gadget_spignysos_desc" => "Una fina capa de escarcha aparece continuamente en su superficie.",
		"inv_gadget_ar57_title" => "Fusión",
		"inv_gadget_ar57_desc" => "La reacción química provocada por la unión de las dos piedras permite la síntesis de los misiles AR57.",
		"inv_gadget_crystal_title" => "Cristales rosas",
		"inv_gadget_crystal_desc" => "El interior del cristal parece palpitar; posees ::n::/5",

		"inv_exploring" => "Planeta en exploración.",
		"inv_planet_lore_0" => "Planeta rocoso con fuerte actividad molecular parásita. Antigua colonia zonkeriana, alberga multitud de ruinas situadas principalmente en el hemisferio sur del planeta.",
		"inv_planet_lore_1" => "Planeta de características parecidas a las de la Tierra. El ESCorp lanzó recientemente un proceso de terraformación estándar en Soupaline para establecer allí en un futuro próximo una colonia de perforación.",
		"inv_planet_lore_2" => "Planeta volcánico gigante; la alta concentración de conglomerados poutractivos hace que su exploración sea especialmente peligrosa.",
		"inv_planet_lore_3" => "El planeta más voluminoso del sistema zonkeriano. Su increíble densidad y su fuerza de gravedad excepcional convierten cualquier operación minera en una interminable carrera de resistencia.",
		"inv_planet_lore_4" => "Pequeño planeta desértico. Pocos recursos mineros explotables.",
		"inv_planet_lore_5" => "Planeta madre de una raza extraterrestre tecnológicamente avanzada. Relativamente xenófobos, los balixteanos han llenado el sector de centinelas y no toleran ninguna intrusión.",
		"inv_planet_lore_6" => "La explosión del reactor principal de una gigantesca explotación minera provocó la inestabilidad y luego la implosión del núcleo de Karbonis. Se formó un cinturón de asteroides alrededor del sistema zonkeriano, llamado 'Cinturón de Karbonis'.",
		"inv_planet_lore_7" => "La temperatura en la superficie de Spignysos nunca supera los -50°. Los vientos helados de la superficie alteran la matriz de desplazamiento de los envoltorios e impiden que los mineros espaciales actúen libremente. Este fenómeno se llama la estasis spignysiana.",
		"inv_planet_lore_8" => "La presencia de agua y el clima templado de Pofiak permitieron el desarrollo de selvas tropicales en toda su superficie. La presencia de insectos psiónicos puede interferir con la matriz de desplazamiento del envoltorio.",
		"inv_planet_lore_9" => "Planeta gaseoso. La presencia de frugi-nitrógeno saturado lo convierte en un terreno increíblemente fértil para las moléculas parásitas. Aquí se desarrollan más rápido que en cualquier otro lugar.",
		"inv_planet_lore_10" => "Planeta extremadamente rico en mineral; el 75% de su superficie está cristalizada o en proceso de cristalización. Es naturalmente el destino predilecto de todos los mineros espaciales. Por desgracia, insectos psiónicos infestan las regiones más ricas de Douriv.",
		"inv_planet_lore_11" => "Planeta calcáreo. Es un planeta muerto como hay muchos en todos los sistemas; su suelo es pobre y la presencia de conglomerados metálicos impide de todos modos una explotación minera intensiva.",
		"inv_planet_lore_12" => "Planeta vertedero donde residen temibles monstruos. Sin embargo, están organizados en sociedad y viven de la explotación de un planeta situado en otra galaxia. La tecnología que les permite realizar viajes tan largos sigue siendo desconocida hasta hoy.",
		"inv_planet_lore_14" => "Planeta seco de vegetación etérea. Este planeta sirve de punto de encuentro a todos los anarquistas del universo. El FURI es el movimiento más representado; cuenta con más de 242 miembros en este sector.",
		"inv_planet_lore_15" => "Antiguo planeta rocoso. Es la tierra de Kemilie: una civilización de más de 120.000 años. Para no ser molestados, los kemilianos han llenado el cielo de centinelas Kashuat.",
		"inv_planet_lore_16" => "Planeta herboso, colinoso y simpático. Es un lugar donde se vive bien; varios colonos decidieron huir de los problemas políticos de su galaxia para unirse a Khorlan. Solo las caídas de avellanas orbitales perturban su vida tranquila.",
		"inv_planet_lore_17" => "Planeta con agua y una atmósfera respirable; sin embargo, Cilorile es evitado por la mayoría de los mineros a causa de sus conglomerados guardianes. Su contacto provoca la explosión inmediata del envoltorio.",
		"inv_planet_lore_18" => "Planeta calcáreo. Este planeta fue destruido hace varios años por una lluvia de meteoritos.",
		"inv_planet_lore_19" => "Planeta calcáreo muerto desde hace milenios. Su avanzado estado de cristalización y su posición alejada en el sistema zonkeriano lo convierten en un destino predilecto para los mineros.",
		"inv_planet_lore_20" => "Planeta de grandes dimensiones que contiene suficiente agua para albergar distintas formas de vida. A pesar de su difícil acceso, Volcer atrae cada año a varios miles de turistas de todos los sistemas cercanos.",
		"inv_planet_lore_21" => "Planeta espino-calcáreo de tipo vocerone. La fuerte saturación de almidón de la atmósfera provocó la proliferación de avellanas orbitales. Hoy solo los pilotos más experimentados pueden sobrevolar Balmanch sin arriesgarse a un choque inmediato.",
		"inv_planet_lore_22" => "Planeta gaseoso. La implosión del núcleo de Folket hace más de veinte mil años provocó una vaporización perpetua de las arcillas cloradas de su suelo. La altísima acidez de las capas superficiales impide que los envoltorios sin blindaje suficiente lleguen a su centro.",

		"user_prisoner_since" => "Prisionero desde hace:",
		"user_day" => "día",
		"user_days" => "días",
];

}
