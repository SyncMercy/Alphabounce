import haxe.ds.IntMap;

using Lambda;

class Web {
	static public function generateMission(missions:Array<Null<Int>>) {
		if (missions == null)
			missions = [0];

		var mission_with_status = new IntMap();
		for (i in 0...missions.length) {
			if (missions[i] != null) {
				mission_with_status.set(i, missions[i]);
			}
		}

		var mission_text = [for (i in mission_with_status.keys()) i].filter(mission_id -> mission_with_status.get(mission_id) == 0).map(mission_id -> {
			var name = Texts.texts.get('mission_name_$mission_id');
			var desc = Texts.texts.get('mission_desc_$mission_id');
			return '<div class="KMissionStart">
		<div class="mission"><div class="date">dim. 31 octobre à 01:50</div><h3>$name</h3><div class="content"><div class="pic"><img src="/img/vigs/asterobelt.png" alt="Img"></div> $desc</div></div>
	</div>';
		});

		return mission_text.join("");
	}
}
