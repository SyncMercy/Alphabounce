package navi.menu;

class SpyReturn extends navi.menu.People {
	var missionId:Int;

	public function new(x, y, baseSeed, missionId:Int) {
		this.missionId = missionId;
		super(x, y, baseSeed);
	}

	override function init() {
		super.init();

		var needsAntenna = missionId == MissionInfo.MISSION_SPY_RETURN_ESCORP || missionId == MissionInfo.MISSION_SPY_RETURN_FURI;
		if (needsAntenna && Cs.pi.shopItems[ShopInfo.ANTENNA] != 1) {
			var warning = missionId == MissionInfo.MISSION_SPY_RETURN_ESCORP
				? Text.get.SPY_RETURN_NO_ANTENNA_52
				: Text.get.SPY_RETURN_NO_ANTENNA_54;
			setText(warning);
			addBut(2, quit);
			return;
		}

		var dialog = switch (missionId) {
			case MissionInfo.MISSION_SPY_RETURN_ESCORP: Text.get.SPY_RETURN_NPC_52;
			case MissionInfo.MISSION_SPY_STAY_FURI: Text.get.SPY_RETURN_NPC_53;
			case MissionInfo.MISSION_SPY_RETURN_FURI: Text.get.SPY_RETURN_NPC_54;
			case MissionInfo.MISSION_SPY_STAY_ESCORP: Text.get.SPY_RETURN_NPC_55;
			default: "";
		};
		setText(dialog);
		addBut(0, accept);
		addBut(1, refuse);
	}

	function accept() {
		lander.Game.me.spyReturnMission = missionId;
		var house = lander.Game.me.hero.currentHouse;
		if (house != null)
			house.scn = Empty;
		navi.Map.me.removeMenu(0);
		quit();
	}

	function refuse() {
		quit();
	}
}
