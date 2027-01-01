package navi.menu;

class SpyReturn extends navi.menu.People {
	var missionId:Int;

	public function new(x, y, baseSeed, missionId:Int) {
		this.missionId = missionId;
		super(x, y, baseSeed);
	}

	override function init() {
		super.init();

		var needsAntenna = missionId == 52 || missionId == 54;
		if (needsAntenna && Cs.pi.shopItems[ShopInfo.ANTENNA] != 1) {
			setText(missionId == 52 ? Text.get.SPY_RETURN_NO_ANTENNA_52 : Text.get.SPY_RETURN_NO_ANTENNA_54);
			addBut(2, quit);
			return;
		}

		var dialog = switch (missionId) {
			case 52: Text.get.SPY_RETURN_NPC_52;
			case 53: Text.get.SPY_RETURN_NPC_53;
			case 54: Text.get.SPY_RETURN_NPC_54;
			case 55: Text.get.SPY_RETURN_NPC_55;
			default: "";
		};
		setText(dialog);
		addBut(0, accept);
		addBut(1, refuse);
	}

	function accept() {
		lander.Game.me.spyReturnMission = missionId;
		var h = lander.Game.me.hero.currentHouse;
		if (h != null)
			h.scn = Empty;
		navi.Map.me.removeMenu(0);
		quit();
	}

	function refuse() {
		quit();
	}
}
