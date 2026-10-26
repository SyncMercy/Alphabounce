class Text {//}

	static var initialized = false;
	public static var get = TextFr;
	public static function setLang( lang:String ){
		get = switch (lang){
			case "fr": cast TextFr;
			case "en": cast TextEn;
			case "es": cast TextEs;
			case "de": cast TextDe;
			default:   cast TextEn;
		}
		if (initialized)
			return;

		for (i in 0...(MissionInfo.MISSILE_MAX-1)){
			var id = MissionInfo.MISSILE+(i+1);
			get.ITEM_NAMES.insert(id, "Missile "+(i+2));
		}
		initialized = true;
	}
}
