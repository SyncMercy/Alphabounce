import haxe.Unserializer;
import haxe.ds.StringMap;
#if SERVER
import jsasync.Nothing;
import js.lib.Promise;
import jsasync.IJSAsync;

using jsasync.JSAsyncTools;
#end

import js.Browser;
import haxe.Json;
import MissionInfo;
import Protocol;
import mt.OldRandom;

class PlayerInfo #if SERVER implements IJSAsync #end {
	// > Original data from PlayerInfo.hx
	static public inline var LATEST_VERSION = 3;
	static public var FL_RESET = true;

	public var flAdmin:Bool;
	public var flEditor:Bool;
	// Spy flag for the future faction spy questline: off before the spy mission, on afterwards.
	// While on, the EVASION (86) envelope length penalty is skipped.
	public var flSpy:Bool;
	// Saved radiant-mission rank from the player's original faction when going undercover.
	public var spyRank:Int;

	public var pid:String;

	public var ox:Int;
	public var oy:Int;

	public var x:Int;
	public var y:Int;

	public var chl:Int; // liquid hydrogen capsule
	public var chs:Int; // solid hydrogen capsule
	public var minerai:Int;
	public var missions:Array<{status:Int, timestamp:Float}>; // Modified by ET, we store the timestamp when we obtained the mission.
	// public var square:Array<Int>; // Removed for non obvious reason
	public var missile:Int;
	public var missileMax:Int;

	var life:Int;

	public var engine:Int;
	public var radar:Int;
	public var drone:Int;

	public var pendingLevels:Int;

	public var fog:Array<Int>;
	public var items:Array<Int>;
	public var shopItems:Array<Int>;
	public var comp:Array<Int>;

	public var travel:Array<_Travel>;
	public var houseDone:Array<Array<Int>>;

	public static var DEFAULT_X = 0;
	public static var DEFAULT_Y = 0;

	// < Original data from PlayerInfo.hx
	// > Data added by Eternaltwin dev team
	// Version of the PlayerInfo.hx (used for retrocompatibility/migration)
	public var version:Int;

	public var nick:String;

	public var plays:Int; // Number of exploration started (even if not completed)
	public var explo:Int; // Number of exploration completed

	public var faction:Int; // 0 => fugitive; 1 => ESCorp; 2 => FURI
	// (TODO In fact the rank is calculated from this count)
	public var rank:Int; // count of completed clean-up/liberation missions

	// Mission logic
	public var missionLog:Array<_LogData>;
	public var levelMission:Null<{
		x:Int,
		y:Int,
		size:Int,
		timestamp:Float
	}>; // clean-up/liberation mission

	public var tasks:Array<_LogData>;

	public var createdAt:Float;

	// < Data added by Eternaltwin dev team

	public function new() {}

	public function exportInfos() {
		var pc = new mt.PersistCodec();
		pc.crc = true;

		var outObj = {
			_flAdmin: flAdmin,
			_flEditor: flEditor,
			_flSpy: flSpy,
			_spyRank: spyRank,
			_version: version,
			_nick: nick,
			_pid: pid,
			_x: x,
			_y: y,
			_ox: ox,
			_oy: oy,
			_chl: chl,
			_chs: chs,
			_minerai: minerai,
			_missions: missions,
			_missionLog: missionLog,
			_missile: missile,
			_missileMax: missileMax,
			_plays: plays,
			_engine: engine,
			_radar: radar,
			_life: life,
			_drone: drone,
			_pendingLevels: pendingLevels,
			_levelMission: levelMission,
			_rank: rank,
			_faction: faction,
			_items: items,
			_shopItems: shopItems,
			_fog: fog,
			_comp: comp,
			_explo: explo,
			_travel: travel,
			_houseDone: houseDone,
			_tasks: tasks,
			_createdAt: createdAt,
		};

		return pc.encode(outObj);
	}

	public function parseInfo(str) {
		var pc = new mt.PersistCodec();
		pc.crc = false;
		var info:_PlayerData = pc.decode(str);

		flAdmin = info._flAdmin;

		flEditor = info._flEditor;
		// Saves written before the spy flag existed have no _flSpy: load them as off.
		flSpy = info._flSpy == true;
		spyRank = info._spyRank != null ? info._spyRank : 0;

		version = info._version;

		nick = info._nick;
		pid = info._pid;
		x = info._x;
		y = info._y;
		ox = info._ox;
		oy = info._oy;

		chl = info._chl;
		chs = info._chs;
		minerai = info._minerai;
		missions = info._missions;
		// Saves written before new missions were appended are shorter than the
		// mission list. Pad the missing entries as not started so later checks
		// can index every mission.
		if (missions == null)
			missions = [];
		while (missions.length < MissionInfo.LIST.length)
			missions.push({status: -1, timestamp: -1});
		for (i in 0...missions.length) {
			if (missions[i] == null)
				missions[i] = {status: -1, timestamp: -1};
		}
		missionLog = info._missionLog;
		missile = info._missile;
		missileMax = info._missileMax;
		plays = info._plays;

		engine = info._engine;
		radar = info._radar;
		life = info._life;
		drone = info._drone;
		pendingLevels = info._pendingLevels;
		levelMission = info._levelMission;
		rank = info._rank;
		faction = info._faction;

		items = info._items;
		shopItems = info._shopItems;
		fog = info._fog;
		comp = info._comp;
		explo = info._explo;

		if (fog.length == 0 && items[0] == MissionInfo.COLLECTED_INV) {
			var size = 20 * 20;
			for (_x in 0...size) {
				for (_y in 0...size) {
					var realX = x + _x - 10;
					var realY = y + _y - 10;
					if (realX == 0 && realY == 0)
						fog.push(1);
					else
						fog.push(null);
				}
			}
		}

		travel = info._travel;
		houseDone = info._houseDone != null ? info._houseDone : [];
		tasks = info._tasks;
		createdAt = info._createdAt;
	}

	public function setToDefault() {
		/*
			Cs.log("---------");
			Cs.log("RESET ALL");
			Cs.log("---------");
		 */

		flAdmin = false;
		flEditor = false;
		flSpy = false;
		spyRank = 0;
		version = LATEST_VERSION;

		nick = null;
		pid = Std.string(Std.random(200));
		x = DEFAULT_X;
		y = DEFAULT_Y;
		ox = DEFAULT_X;
		oy = DEFAULT_Y;

		chl = 3;
		chs = 12;
		minerai = 0;
		missions = [for (i in MissionInfo.LIST) {status: -1, timestamp: -1}];
		missionLog = [];
		missile = 0;
		missileMax = 0;
		plays = 0;
		levelMission = null;
		rank = 0;
		faction = 1;

		engine = 1;
		radar = 1;
		life = 3;
		drone = 0;
		pendingLevels = -1;

		items = [MissionInfo.TRIGGER];
		shopItems = [];
		comp = [for (i in 0...ZoneInfo.list.length) 0];
		fog = [];

		travel = [];
		houseDone = [];
		tasks = [];
		explo = 0;
		createdAt = Math.floor(Date.now().getTime() / 1000); // seconds: the save codec stores integers as 32-bit

		checkMission();
	}

	#if SERVER
	@:jsasync public function migrate():Promise<Nothing> {
		if (version < 2) { // Explo field created

			var key = 'alphabounce:level:user:$pid';
			var levelInfosR:String = RedisClient.get(key).jsawait();

			var result = if (levelInfosR == null) new StringMap() else Unserializer.run(levelInfosR);
			explo = [for (i in result) i].filter(n -> n > 0).length; // Count how many levels already winned
			trace(' -> Set explo to ${explo}');
		}

		if (version < 3) { // createdAt field created
			// Real creation date is unknown for pre-existing accounts, best effort: use migration time.
			createdAt = Math.floor(Date.now().getTime() / 1000); // seconds: the save codec stores integers as 32-bit
		}

		version = LATEST_VERSION;
	}
	#end

	// TOOLS
	public function getLife() {
		return life - travel.length;
	}

	public function getRay() {
		var sr = 32;
		#if test
		return 32;
		#end
		if (gotItem(MissionInfo.EXTENSION))
			sr += 10;
		if (gotItem(MissionInfo.EXTENSION_2))
			sr += 8;
		if (gotItem(MissionInfo.EXTENSION_3))
			sr += 10;
		if (gotItem(MissionInfo.EVASION) && !flSpy)
			sr -= 10;

		return sr;
	}

	public function getMissileType() {
		var n = 0;
		if (gotItem(MissionInfo.MISSILE_BLUE))
			n = 1;
		if (gotItem(MissionInfo.MISSILE_BLACK))
			n = 2;
		if (gotItem(MissionInfo.MISSILE_RED))
			n = 3;
		return n;
	}

	public function getMissileCadence() {
		var n = 16;
		if (shopItems[ShopInfo.COOLER] == 1)
			n = 8;
		return n;
	}

	public function getMissileTurnSpeed() {
		var n = 0.2;
		if (shopItems[ShopInfo.LATERAL] == 1)
			n = 0.35;
		return n;
	}

	// IS ?
	public function gotItem(n) {
		var n = items[n];
		return n == MissionInfo.COLLECTED || n == MissionInfo.COLLECTED_INV;
	}

	public function getPlayerRank() {
		var requiredCompletedMissionPerRank = [0, 1, 3, 6, 10, 20, 40, 70, 100, 200, 500, 1000, 1500];
		var foundRank = 0;
		var i = requiredCompletedMissionPerRank.length - 1;
		while (i >= 0) {
			if (rank >= requiredCompletedMissionPerRank[i]) {
				foundRank = i;
				break;
			}
			i--;
		}
		return foundRank;
	}

	// EMULATION SERVEUR
	// - Fonctions destinées au devellopement, a réécrire coté serveur.
	// Ajoute un item au joueur
	public function addItem(id) {
		if (id == null)
			return;

		// VALIDE L'ITEM
		var n = items[id];
		if (n == MissionInfo.TRIGGER) {
			items[id] = MissionInfo.COLLECTED_INV;
		} else {
			items[id] = MissionInfo.COLLECTED;
		}

		// MISSILES
		if (id >= MissionInfo.MISSILE && id < MissionInfo.MISSILE + MissionInfo.MISSILE_MAX) {
			missileMax++;
			missile = missileMax;
		}

		//
		switch (id) {
			case MissionInfo.SUPER_RADAR:
				radar++;
		}
	}

	// Achete un shopItem.
	public function buyShopItem(id) {
		if (id == ShopInfo.PODS && shopItems[id] == 1)
			return false;
		var price = getPrice(id);
		// APPLY PRICE
		if (minerai < price)
			return false;
		minerai -= price;
		// ADD ITEM
		switch (id) {
			case ShopInfo.CHS:
				chs++;
			case ShopInfo.AMMO:
				missile = missileMax;
			// navi.Map.me.game.missile.set(new mt.flash.VarSecure(missileMax));
			default:
				shopItems[id] = 1;
				if (id == ShopInfo.LIFE)
					life++;
				if (id == ShopInfo.DRONE)
					drone++;
				if (id == ShopInfo.RADAR) {
					radar++;
					addItem(MissionInfo.RADAR_OK);
				}
				if (id >= ShopInfo.ENGINE && id < ShopInfo.ENGINE + ShopInfo.ENGINE_MAX) {
					var pw = 2 + id - ShopInfo.ENGINE;
					if (pw > engine)
						engine = pw;
				}
				if (id >= ShopInfo.MISSILE && id < ShopInfo.MISSILE + 3) {
					missileMax++;
					missile = missileMax;
				}
		}

		return true;
	}

	// Calcul le prix d'un élément en boutique
	public function getPrice(id) {
		/*
			var item = ShopInfo.ITEMS[id];
			var p = item.price;

			switch(id){
				case ShopInfo.AMMO: 	p = missileMax-missile;A
				case ShopInfo.DRONE: 	p =  Std.int( Math.pow(drone+6,4)/100 )*100;
			}

			var seed = new mt.OldRandom( x*10000 + y + id*20 );
			var sens = seed.random(2)*2-1;
			var c = Math.pow(seed.rand(),4);
			p += Std.int(p*0.5*c*sens);
		 */

		if (id == ShopInfo.PODS)
			return ShopInfo.ITEMS[id].price;

		var p = switch (id) {
			case ShopInfo.AMMO: missileMax - missile;
			case ShopInfo.DRONE: Std.int(Math.pow(drone + 6, 4) / 100) * 100;
			default: ShopInfo.ITEMS[id].price;
		}

		var seed = new mt.OldRandom(Std.int(Math.abs(x) * 10000) + Std.int(Math.abs(y) + id * 20));
		var sens = seed.random(2) * 2 - 1;
		var c = Math.pow(seed.rand(), 4);
		p += Std.int(p * 0.5 * c * sens);

		return p;
	}

	// Players who completed Salmeen Step 2 before it stopped sacrificing an envelope
	// lost one spare envelope. If Mission 30 is done and the Interstellar Bank
	// spare-envelope flag (LIFE_TODO) is unset, restore that envelope once.
	public function compensateSalmeenEnvelope():Bool {
		if (missions == null || missions[30] == null || missions[30].status != 1)
			return false;
		if (gotItem(MissionInfo.LIFE_TODO))
			return false;
		life++;
		items[MissionInfo.LIFE_TODO] = MissionInfo.COLLECTED_INV;
		return true;
	}

	// Players who completed Star Dust (mission 16) before it granted the third
	// envelope extension received the editor icon (item 70) instead. If mission 16
	// is done and either the editor icon is still owned or the third extension
	// (item 111) is missing, swap the editor icon for the extension once.
	public function migrateStarDustExtension():Bool {
		if (missions == null || missions[16] == null || missions[16].status != 1)
			return false;
		if (!gotItem(MissionInfo.EDITOR) && gotItem(MissionInfo.EXTENSION_3))
			return false;
		items[MissionInfo.EDITOR] = 0;
		items[MissionInfo.EXTENSION_3] = MissionInfo.COLLECTED_INV;
		return true;
	}

	// Vérifie les missions - a appeler apres chaque endGame
	public function checkMission() {
		var changed = false;
		var pass = 0;
		while (pass++ < 10) {
			var stepChanged = false;

			// CHECK FINISH
			for (n in 0...MissionInfo.LIST.length) {
				var mi = MissionInfo.LIST[n];
				if (missions[n].status == 0 && isAllConditionsOk(mi.conditions)) {
					stepChanged = true;
					missions[n].status = 1;
					missions[n].timestamp = -1;
					trace('Set mission $n to 1');
					var t:_LogData = {
						_id: n,
						_status: 1,
						_timestamp: Date.now().getTime(),
					}
					tasks.push(t);
					missionLog.push(t);
					for (a in mi.endItem)
						addStuff(a);
				}
			}

			// CHECK NEW
			for (n in 0...MissionInfo.LIST.length) {
				var mi = MissionInfo.LIST[n];
				if (missions[n].status == -1 && isAllConditionsOk(mi.startConditions)) {
					missions[n].status = 0;
					missions[n].timestamp = Date.now().getTime();
					stepChanged = true;
					trace("new[" + n + "]");
					if (MissionInfo.LIST[n].desc != null) {
						var t:_LogData = {
							_id: n,
							_status: 0,
							_timestamp: missions[n].timestamp,
						}
						missionLog.push(t);
					}
					for (a in mi.startItem)
						addStuff(a);
				}
			}

			if (!stepChanged)
				break;
			changed = true;
		}

		// trace(missions);
		return changed;
	}

	// Vérifie si les conditions sont remplies
	public function isAllConditionsOk(list:Array<Array<Int>>) {
		for (a in list) {
			if (!isConditionOk(a))
				return false;
		}
		return true;
	}

	public function isConditionOk(a) {
		switch (a[0]) {
			case MissionInfo.GOT_ITEM:
				for (n in 1...a.length)
					if (!gotItem(a[n]))
						return false;

			case MissionInfo.NOT_ITEM:
				return !gotItem(a[1]);

			case MissionInfo.GOT_SHOPITEM:
				for (n in 1...a.length)
					if (shopItems[a[n]] != 1)
						return false;

			case MissionInfo.GOT_PLANET:
				return comp[a[1]] >= ZoneInfo.getSquares(a[1]).length;

			case MissionInfo.GOT_MINERAI:
				return a[1] <= minerai;

			case MissionInfo.ENTER_ZONE:
				var dx = a[1] - x;
				var dy = a[2] - y;
				var dist = Math.sqrt(dx * dx + dy * dy);
				return dist <= a[3];

			case MissionInfo.LEAVE_ZONE:
				var dx = a[1] - x;
				var dy = a[2] - y;
				var dist = Math.sqrt(dx * dx + dy * dy);
				return dist > a[3];

			case MissionInfo.GOT_MISSION:
				var m = missions[a[1]];
				if (m == null)
					return false;
				return missions[a[1]].status == 1;

			case MissionInfo.IS_LEVEL:
				return rank >= a[1];

			case MissionInfo.IS_FACTION:
				return faction == a[1];

			case MissionInfo.SPY_OFF:
				return !flSpy;

			case MissionInfo.NOT_MISSION_STARTED:
				var m = missions[a[1]];
				return m == null || m.status == -1;

			case MissionInfo.MANUAL_COMPLETE:
				return false;
		}
		return true;
	}

	// ajoute au joueur les recompenses d'une mission
	public function addStuff(a) {
		switch (a[0]) {
			case MissionInfo.MINERAI:
				minerai += a[1];
			case MissionInfo.CHS:
				minerai += a[1] * 20;
			case MissionInfo.NEW_LIFE:
				life++;
			case MissionInfo.LOSS_LIFE:
				if (life > 0)
					life--;
			case MissionInfo.NEW_RADAR:
				radar++;
			case MissionInfo.LOSS_RADAR:
				if (radar > 0)
					radar--;
			case MissionInfo.RESET_MISSION:
				missions[a[1]].status = -1;
				missions[a[1]].timestamp = -1;
			case MissionInfo.ENABLE_LEVEL_MISSIONS:
				if (!gotItem(MissionInfo.EVASION)) {
					faction = 1;
					levelMission = null;
				}
			case MissionInfo.ENABLE_REBEL_MISSIONS:
				if (faction != 2)
					rank = 0;
				faction = 2;
				levelMission = null;
			case MissionInfo.DISABLE_LEVEL_MISSIONS:
				faction = 0;
				rank = 0;
				levelMission = null;
			default:
				items[a[0]] = a[1];
				trace('set item ${a[0]}: ${a[1]}');
		}
	}

	// {
}
/*
	Je vais apporter quelques précisions pour qu'on se comprenne mieux :

	Le mode nightmare est un mode difficile.
	Par difficile j'entend que même les joueurs les plus expérimentés auront besoins de plusieurs tentative pour finir certains niveaux.
	C'est un mecanisme de jeu-video plutot standard : je rate -> je recommence.

	Le problème en ce qui concerne alphabounce est que le jeu de départ ne respecte pas réellement ce principe afin d'etre accessible au plus grand nombre et ne pas





 */
