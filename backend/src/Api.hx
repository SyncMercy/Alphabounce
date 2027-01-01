import Protocol.PlayerRanking;
import haxe.ds.IntMap;
import haxe.PosInfos;
import RedisClient;
import express.Express;
import js.node.Crypto;
import js.Node;
import haxe.io.Bytes;
import haxe.crypto.Base64;
import haxe.Json;
import haxe.ds.StringMap;
import haxe.Serializer;
import haxe.Unserializer;
import js.lib.Promise;
import js.node.Fs;
import js.node.Path;
import jsasync.IJSAsync;
import Protocol._ServerRequest;
import Protocol._ServerResponse;
import Protocol._LogData;
import Config;

using StringTools;
using Std;
using jsasync.JSAsyncTools;

class Api implements IJSAsync {
	// Initialized from `Config` in `main`
	static private var JWT_KEY:String;
	static private var CLIENT_SECRET:String;
	static private var CLIENT_ID:String;
	static private var REDIRECT_URI:String;
	static private var ET_URI:String;

	static inline private var MAX_PLAYER_UID = 0x7F030101;

	@:jsasync static function isDepleted(pi:PlayerInfo, x:Int, y:Int):Promise<Bool> {
		var levelInfos:StringMap<Int> = getLevelMap(pi.pid).jsawait();
		var level = levelInfos.get('$x,$y');

		// minerals regenerate after 200 plays
		if (level == null)
			return false;
		else if (level > 0)
			return level >= pi.plays - 200;
		else
			return level <= 200 - pi.plays;
	}

	@:jsasync static function isLanderDepleted(pi:PlayerInfo, x:Int, y:Int):Promise<Bool> {
		var levelInfos:StringMap<Int> = getLevelMap(pi.pid).jsawait();
		var level = levelInfos.get('lander:$x,$y');

		if (level == null)
			return false;
		return level >= pi.plays - 200;
	}

	@:jsasync static function markLanderDepleted(pi:PlayerInfo, x:Int, y:Int):Promise<jsasync.Nothing> {
		var levelInfos:StringMap<Int> = getLevelMap(pi.pid).jsawait();
		levelInfos.set('lander:$x,$y', pi.plays);
		var key = 'alphabounce:level:user:${pi.pid}';
		RedisClient.set(key, Serializer.run(levelInfos)).jsawait();
	}

	@:jsasync static function getLevelMap(uid:String):Promise<StringMap<Int>> {
		var key = 'alphabounce:level:user:$uid';
		var levelInfosR:String = RedisClient.get(key).jsawait();

		return if (levelInfosR == null) new StringMap() else Unserializer.run(levelInfosR);
	}

	@:jsasync static function generateFog(uid:String, x:Int, y:Int):Promise<Array<Int>> {
		var levelInfos:StringMap<Int> = getLevelMap(uid).jsawait();

		var fog = [];
		for (realX in x - 10...x + 10) {
			for (realY in y - 10...y + 10) {
				var result:Int = null;
				var status = levelInfos.get('$realX,$realY');
				if (status > 0)
					result = 1;
				else if (status < 0)
					result = 0;
				fog.push(result);
			}
		}

		return fog;
	}

	@:jsasync static function setVictory(pi:PlayerInfo, x:Int, y:Int, victory:Bool):Promise<Dynamic> {
		var changed = false;
		var levelInfos:StringMap<Int> = getLevelMap(pi.pid).jsawait();
		var status = levelInfos.get('$x,$y');

		var planet = ZoneInfo.getPlanet(x, y);
		if (victory && planet != null && (status == null || status < 1) && planet != ZoneInfo.ASTEROBELT) {
			pi.comp[planet]++;
			changed = true;
		}

		if (victory && status == null) // First victory, increase exploration
		{
			pi.explo++;
			RedisClient.hset("alphabounce:leaderboard", pi.pid, pi.explo).jsawait();
			changed = true;
		}

		var dif = if (status > 0) {
			pi.plays - status;
		} else if (status < 0) {
			status + pi.plays;
		} else 999;

		if (dif < 200) {
			if (victory && status < 0)
				levelInfos.set('$x,$y', -status);
		} else {
			if (status > 0 || victory)
				levelInfos.set('$x,$y', pi.plays);
			else
				levelInfos.set('$x,$y', -pi.plays);
		}

		var key = 'alphabounce:level:user:${pi.pid}';
		RedisClient.set(key, Serializer.run(levelInfos)).jsawait();

		return changed;
	}

	@:jsasync static function getUserInfos(uid:Dynamic):Promise<PlayerInfo> {
		var key = 'alphabounce:user:$uid';
		var playerInfosR = RedisClient.get(key).jsawait();
		if (playerInfosR == null)
			return null;

		var pi = new PlayerInfo();
		pi.parseInfo(playerInfosR);

		// Re-assert pid just in case the one in the serialized data differs from
		// the real key (e.g. after a raw Redis COPY), which would cause a write
		// to the wrong key.
		// Note: this will update the pid in the serialized data on the next write!
		pi.pid = uid;

		return pi;
	}

	@:jsasync static function setPlayerPosition(user:PlayerInfo, x:Int, y:Int):Promise<Dynamic> {
		user.ox = user.x;
		user.oy = user.y;
		user.x = x;
		user.y = y;
		writeUserInfos(user).jsawait();
		return null;
	}

	@:jsasync static function writeUserInfos(userInfos:PlayerInfo):Promise<Bool> {
		var key = 'alphabounce:user:${userInfos.pid}';
		return RedisClient.set(key, userInfos.exportInfos()).jsawait();
	}

	@:jsasync static function getEncodedUserInfos(playerInfos:PlayerInfo, ?uid:String):Promise<String> {
		if (playerInfos == null) {
			var pi = new PlayerInfo();
			pi.setToDefault();
			pi.pid = uid;
			writeUserInfos(pi).jsawait();
			return getEncodedUserInfos(getUserInfos(uid).jsawait()).jsawait();
		} else {
			trace('${playerInfos.pid} -> ${playerInfos.x},${playerInfos.y}');

			if (playerInfos.pid == "112") {
				playerInfos.flAdmin = true;
			}

			playerInfos.fog = generateFog(playerInfos.pid, playerInfos.x, playerInfos.y).jsawait();

			return playerInfos.exportInfos();
		}
	}

	@:jsasync static function loadPlayer(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		req.locals = {};
		var uid = if (req.cookies.abtoken != null) {
			var token = req.cookies.abtoken;
			if (token.length > 1000) {
				next();
				return;
			}

			try {
				var uid = JWTProms.verify(token, JWT_KEY).jsawait().user_id;
				req.locals.uid = uid;
				uid;
			} catch (e:Dynamic) {
				next();
				return;
			}
		} else {
			next();
			return;
		}

		var pi = getUserInfos(uid).jsawait();
		if (pi == null) { // Player info cannot be loaded, force logout
			logout(req, res, next);
			return;
		}

		if (pi.version < PlayerInfo.LATEST_VERSION) {
			trace('Starting player version migration for user ${pi.pid}');
			var old_version = pi.version;
			pi.migrate().jsawait();
			writeUserInfos(pi).jsawait();
			trace('User ${pi.pid} migrated from version $old_version to version ${pi.version}');
		}

		pi.pid = uid;
		if (pi.compensateSalmeenEnvelope()) {
			writeUserInfos(pi).jsawait();
			trace('Compensated spare envelope for completed Salmeen Step 2, user ${pi.pid}');
		}
		if (pi.migrateStarDustExtension()) {
			writeUserInfos(pi).jsawait();
			trace('Migrated Star Dust reward to envelope extension 3, user ${pi.pid}');
		}
		req.locals.player = pi;
		next();
	}

	@:jsasync static function createLevelMission(faction:Int, rank:Int) {
		var ray = Math.random() * (rank + (faction == 1 ? 3 : 10)); // offsets need more rigorous confirming
		var angle = Math.random() * 2 * Math.PI;
		var size = if (faction == 1) {
			var s = Std.int((1 - Math.random() * Math.random()) * Math.sqrt((rank +
				3) * 1.2)); // preliminary formula, does not match the originally observed distribution all that well
			if (s < 2)
				2;
			else if (s > 6)
				6;
			else
				s;
		} else 1;
		var m = {
			x: Math.round(Math.cos(angle) * ray - (size - 1) / 2),
			y: Math.round(Math.sin(angle) * ray - (size - 1) / 2),
			timestamp: Date.now().getTime(),
			size: size,
		};
		return m;
	}

	@:jsasync static function checkLevelMission(pi:PlayerInfo, x:Int, y:Int) {
		var l = pi.levelMission;
		if (x < l.x || x >= l.x + l.size || y < l.y || y >= l.y + l.size)
			return false;

		var levelInfosR:StringMap<Int> = getLevelMap(pi.pid).jsawait();
		for (sx in l.x...l.x + l.size) {
			for (sy in l.y...l.y + l.size) {
				if (!levelInfosR.exists('$sx,$sy') || levelInfosR.get('$sx,$sy') < 1)
					return false;
			}
		}

		return true;
	}

	static function checkTravels(player:PlayerInfo):Bool {
		if (player.travel == null || player.travel.length == 0)
			return false;
		var planet = ZoneInfo.getPlanet(player.x, player.y);
		var remaining:Array<Protocol._Travel> = [];
		var changed = false;
		for (t in player.travel) {
			var arrived = (player.x == t._ex && player.y == t._ey)
				|| (t._dest != null && planet != null && planet == t._dest);
			if (arrived) {
				var log:_LogData = {
					_id: 1002,
					_status: 1,
					_timestamp: Date.now().getTime(),
					_data: [
						"tname" => t._name,
						"x" => Std.string(t._ex),
						"y" => Std.string(t._ey),
					],
				};
				player.tasks.push(log);
				player.missionLog.push(log);
				changed = true;
			} else {
				remaining.push(t);
			}
		}
		if (changed)
			player.travel = remaining;
		return changed;
	}

	static function isHouseDone(player:PlayerInfo, x:Int, y:Int):Bool {
		if (player.houseDone == null)
			return false;
		for (pos in player.houseDone)
			if (pos[0] == x && pos[1] == y)
				return true;
		return false;
	}

	static function markHouseDone(player:PlayerInfo, x:Int, y:Int) {
		if (player.houseDone == null)
			player.houseDone = [];
		if (!isHouseDone(player, x, y))
			player.houseDone.push([x, y]);
	}

	@:jsasync static function finishWarp(player:PlayerInfo):Promise<jsasync.Nothing> {
		player.tasks = [];
		var wrapChanged = checkTravels(player);
		wrapChanged = player.checkMission() || wrapChanged;
		wrapChanged = ensureLevelMission(player).jsawait() || wrapChanged;
		if (wrapChanged)
			writeUserInfos(player).jsawait();
	}

	@:jsasync static function applyNightmareReset(player:PlayerInfo, uid:String, itemId:Int):Promise<PlayerInfo> {
		var savedPid = player.pid;
		var savedNick = player.nick;
		var savedAdmin = player.flAdmin;
		var savedEditor = player.flEditor;
		var savedCreatedAt = player.createdAt;
		var savedChs = player.chs;
		player.setToDefault();
		player.pid = savedPid;
		player.nick = savedNick;
		player.flAdmin = savedAdmin;
		player.flEditor = savedEditor;
		player.createdAt = savedCreatedAt;
		player.addItem(MissionInfo.MODE_DIF);
		if (itemId != null && itemId != MissionInfo.MODE_DIF)
			player.addItem(itemId);
		player.chs = savedChs;
		player.minerai = 2000;
		player.checkMission();
		RedisClient.set('alphabounce:level:user:$uid', Serializer.run(new StringMap<Int>())).jsawait();
		writeUserInfos(player).jsawait();
		return getUserInfos(uid).jsawait();
	}

	@:jsasync static function applyEarthReturn(player:PlayerInfo, uid:String, itemId:Int):Promise<PlayerInfo> {
		setPlayerPosition(player, PlayerInfo.DEFAULT_X, PlayerInfo.DEFAULT_Y).jsawait();
		if (itemId != null) {
			if (itemId == MissionInfo.EARTH_PASS && !player.gotItem(MissionInfo.EARTH_PASS)) {
				player.engine++;
				player.radar++;
			}
			player.addItem(itemId);
		}
		var earthSquares = ZoneInfo.getSquares(ZoneInfo.EARTH).length;
		if (player.comp[ZoneInfo.EARTH] == null || player.comp[ZoneInfo.EARTH] < earthSquares)
			player.comp[ZoneInfo.EARTH] = earthSquares;
		player.tasks = [];
		checkTravels(player);
		player.checkMission();
		ensureLevelMission(player).jsawait();
		writeUserInfos(player).jsawait();
		return getUserInfos(uid).jsawait();
	}

	@:jsasync static function ensureLevelMission(player:PlayerInfo):Promise<Bool> {
		if (player.levelMission != null || player.faction <= MissionInfo.FACTION_FUGITIVE)
			return false;
		if (player.faction == MissionInfo.FACTION_ESCORP && !player.isMissionDone(1))
			return false;
		player.levelMission = createLevelMission(player.faction, player.rank).jsawait();
		var m = player.levelMission;
		var t:_LogData = { // for the log
			_id: player.faction == MissionInfo.FACTION_ESCORP ? 1000 : 1001,
			_status: 0,
			_timestamp: m.timestamp,
			_data: [
				"reward" => Std.string(player.faction == 1 ? (m.size * m.size * 10) : 75),
				"xmin" => Std.string(m.x),
				"ymin" => Std.string(m.y),
			],
		};
		if (player.faction == 1) {
			t._data.set("xmax", Std.string(m.x + m.size - 1));
			t._data.set("ymax", Std.string(m.y + m.size - 1));
		}
		player.missionLog.push(t);
		return true;
	}

	@:jsasync static function intercom(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var uid = req.locals.uid;
		var player = req.locals.player;

		if (player == null) {
			trace('Player not loaded while trying to run intercom');
			res.end('<r>${Serializer.run(null)}</r>');
			return;
		}

		var body = req.body;
		var cmd:_ServerRequest = Unserializer.run(body.cmd);
		var response:Dynamic = switch (cmd) {
			case _AskInfos:
				player.tasks = [];
				_ServerResponse._SetInfos(getEncodedUserInfos(player, uid).jsawait(), null, 0);
			case _Play(x, y):
				trace('Start play: $x $y');
				var hasMineral = !isDepleted(player, x, y).jsawait();
				player.plays++;
				writeUserInfos(player).jsawait();
				_ServerResponse._ConfirmMove(x, y, hasMineral, null);
			case _PlayLander(x, y):
				trace('Start lander: $x $y');
				var hasMineral = !isLanderDepleted(player, x, y).jsawait();
				_ServerResponse._ConfirmLander(hasMineral, 0, isHouseDone(player, x, y));
			case _EndLander(victory, mineral, missiles, caps, itemId, travel, flMarkHouse, spyReturnMission):
				trace('End lander ${player.x} ${player.y}: victory=$victory minerals=$mineral');
				if (mineral > 0) {
					markLanderDepleted(player, player.x, player.y).jsawait();
				}
				if (mineral != 0) {
					player.minerai += mineral;
					if (player.minerai < 0)
						player.minerai = 0;
				}
				player.missile = missiles;
				if (caps > 0)
					player.minerai += caps * MissionInfo.CHS_MINERAL_VALUE;
				if (itemId != null)
					player.addItem(itemId);
				if (travel != null) {
					player.travel.push(travel);
					player.missionLog.push({
						_id: 1002,
						_status: 0,
						_timestamp: travel._timestamp,
						_data: [
							"tname" => travel._name,
							"x" => Std.string(travel._ex),
							"y" => Std.string(travel._ey),
						],
					});
				}
				if (flMarkHouse)
					markHouseDone(player, player.x, player.y);
				player.tasks = [];
				if (spyReturnMission != null)
					applySpyReturnMission(player, spyReturnMission);
				checkTravels(player);
				player.checkMission();
				ensureLevelMission(player).jsawait();
				writeUserInfos(player).jsawait();
				_ServerResponse._SetInfos(getEncodedUserInfos(player, uid).jsawait(), null, 0);
			case _BuyItem(id):
				var item = ShopInfo.ITEMS[id];
				if (item == null) {
					_ServerResponse._Error("Invalid shop item");
				} else {
					player.tasks = [];
					if (player.buyShopItem(id)) {
						player.checkMission();
						writeUserInfos(player).jsawait();
					}
					_Confirm();
				}
			case _EndGame(x, y, victory, mineral, missiles, itemId, shopItems):
				trace('End game $x $y: victory=$victory minerals=$mineral');
				if (Node.process.env.exists('FORCE_VICTORY_LOCAL')) {
					victory = true;
					trace('DEBUG: force victory=true');
				}
				var changed = setVictory(player, x, y, victory).jsawait();
				player.tasks = [];
				if (victory) {
					setPlayerPosition(player, x, y).jsawait();
					changed = checkTravels(player) || changed;
				}
				if (mineral > 0) {
					player.minerai += mineral;
					changed = true;
				}
				if (missiles != player.missile) {
					player.missile = missiles;
					changed = true;
				}
				if (itemId != null) {
					player.addItem(itemId);
					trace('collected item $itemId');
					changed = true;
				}
				if (shopItems != null && shopItems.length > 0) {
					for (id in shopItems)
						player.shopItems[id] = 0;
					changed = true;
				}
				if (victory && (player.isMissionActive(MissionInfo.MISSION_SPY_RETURN_ESCORP) || player.isMissionActive(MissionInfo.MISSION_SPY_RETURN_FURI))) {
					player.spyReturnWins++;
					changed = true;
				}
				changed = player.checkMission() || changed;
				if (victory && player.levelMission != null && checkLevelMission(player, x, y).jsawait()) {
					var faction = player.faction;
					var r = faction == 1 ? (player.levelMission.size * player.levelMission.size * 10) : 75;
					player.minerai += r;
					player.rank++;
					var t:_LogData = { // for log and popup
						_id: faction == 1 ? 1000 : 1001,
						_status: 1,
						_timestamp: Date.now().getTime(),
						_data: [
							"x" => Std.string(player.levelMission.x),
							"y" => Std.string(player.levelMission.y),
							"size" => Std.string(player.levelMission.size),
							"reward" => Std.string(r),
						],
					}
					player.tasks.push(t);
					player.missionLog.push(t);
					player.levelMission = null;
					player.checkMission();
					changed = true;
				}
				if (ensureLevelMission(player).jsawait()) {
					changed = true;
				}

				if (changed) {
					// Persist & reload
					writeUserInfos(player).jsawait();
					player = getUserInfos(uid).jsawait();
				}

				_ServerResponse._SetInfos(getEncodedUserInfos(player).jsawait(), null, 0);
			case _Wrap:
				if (ZoneInfo.isWormhole(player.x, player.y)) {
					for (a in ZoneInfo.holes) {
						var id = 0;
						for (p in a) {
							if (p[0] == player.x && p[1] == player.y) {
								var np = a[(id + 1) % 2];
								trace('Warp to ${np[0]} ${np[1]}');
								setPlayerPosition(player, np[0], np[1]).jsawait();
								finishWarp(player).jsawait();
								player = getUserInfos(uid).jsawait();
								var levelInfos:StringMap<Int> = getLevelMap(uid).jsawait();
								if (levelInfos.get('${np[0]},${np[1]}') == null) {
									levelInfos.set('${np[0]},${np[1]}', 1);
									var key = 'alphabounce:level:user:$uid';
									RedisClient.set(key, Serializer.run(levelInfos)).jsawait();
								}
								break;
							}
							id++;
						}
					}
				} else if (player.gotItem(MissionInfo.RETROFUSER)) {
					trace('Retrofuser warp to ${PlayerInfo.DEFAULT_X} ${PlayerInfo.DEFAULT_Y}');
					setPlayerPosition(player, PlayerInfo.DEFAULT_X, PlayerInfo.DEFAULT_Y).jsawait();
					finishWarp(player).jsawait();
					player = getUserInfos(uid).jsawait();
				}

				_ServerResponse._SetInfos(getEncodedUserInfos(player).jsawait(), null, 0);
			case _SpySignal:
				if (applySpySignal(player).jsawait()) {
					writeUserInfos(player).jsawait();
					player = getUserInfos(uid).jsawait();
					_ServerResponse._SetInfos(getEncodedUserInfos(player).jsawait(), null, 0);
				} else {
					_ServerResponse._Error("Cannot give signal here");
				}
			case _EndStory(choice, itemId):
				trace('End story: choice=$choice itemId=$itemId');
				if (choice == 0)
					player = applyNightmareReset(player, uid, itemId).jsawait();
				else if (choice == 1)
					player = applyEarthReturn(player, uid, itemId).jsawait();
				_ServerResponse._SetInfos(getEncodedUserInfos(player, uid).jsawait(), null, 0);
			default:
				"?";
		}
		res.end('<r>${Serializer.run(response)}</r>');
	}

	static function setMissionState(player:PlayerInfo, missionId:Int, status:Int, timestamp:Float) {
		if (player.missions != null && player.missions[missionId] != null) {
			player.missions[missionId].status = status;
			player.missions[missionId].timestamp = timestamp;
		}
	}

	static function completeManualMission(player:PlayerInfo, missionId:Int, now:Float) {
		setMissionState(player, missionId, MissionInfo.STATUS_DONE, -1);
		var log:_LogData = {
			_id: missionId,
			_status: MissionInfo.STATUS_DONE,
			_timestamp: now,
		};
		player.tasks.push(log);
		player.missionLog.push(log);
	}

	@:jsasync static function applySpySignal(player:PlayerInfo):Promise<Bool> {
		if (player.flSpy)
			return false;
		var escorpActive = player.isMissionActive(MissionInfo.MISSION_SPY_SIGNAL_ESCORP);
		var furiActive = player.isMissionActive(MissionInfo.MISSION_SPY_SIGNAL_FURI);
		var escorpDone = player.isMissionDone(MissionInfo.MISSION_SPY_SIGNAL_ESCORP);
		var furiDone = player.isMissionDone(MissionInfo.MISSION_SPY_SIGNAL_FURI);
		var now = Date.now().getTime();

		if (escorpActive && !furiActive && !furiDone && player.x == 62 && player.y == 146) {
			trace('Spy signal: ESCorp -> FURI for user ' + player.pid);
			player.tasks = [];
			completeManualMission(player, MissionInfo.MISSION_SPY_SIGNAL_ESCORP, now);
			player.spyRank = player.rank;
			player.flSpy = true;
			player.items[MissionInfo.BELT_PASS] = MissionInfo.INVISIBLE;
			player.items[MissionInfo.EVASION] = MissionInfo.COLLECTED;
			player.faction = MissionInfo.FACTION_FUGITIVE;
			player.rank = 0;
			player.levelMission = null;
			setMissionState(player, MissionInfo.MISSION_FIGHT_FURI, MissionInfo.STATUS_LOCKED, -1);
			player.checkMission();
			ensureLevelMission(player).jsawait();
			return true;
		}

		if (furiActive && !escorpActive && !escorpDone && player.x == 2 && player.y == 2) {
			trace('Spy signal: FURI -> ESCorp for user ' + player.pid);
			player.tasks = [];
			completeManualMission(player, MissionInfo.MISSION_SPY_SIGNAL_FURI, now);
			player.spyRank = player.rank;
			player.flSpy = true;
			player.items[MissionInfo.EVASION] = MissionInfo.INVISIBLE;
			player.faction = MissionInfo.FACTION_ESCORP;
			player.rank = 0;
			player.levelMission = null;
			setMissionState(player, MissionInfo.MISSION_FUGITIVE, MissionInfo.STATUS_LOCKED, -1);
			player.checkMission();
			ensureLevelMission(player).jsawait();
			return true;
		}

		return false;
	}

	static function applySpyReturnMission(player:PlayerInfo, missionId:Int) {
		if (!player.flSpy || !player.isMissionActive(missionId))
			return;
		var expectedPos = switch (missionId) {
			case MissionInfo.MISSION_SPY_RETURN_ESCORP: [75, -26];
			case MissionInfo.MISSION_SPY_STAY_FURI: [67, 151];
			case MissionInfo.MISSION_SPY_RETURN_FURI: [64, 151];
			case MissionInfo.MISSION_SPY_STAY_ESCORP: [80, -24];
			default: null;
		};
		if (expectedPos == null || player.x != expectedPos[0] || player.y != expectedPos[1])
			return;
		var isReturn = missionId == MissionInfo.MISSION_SPY_RETURN_ESCORP || missionId == MissionInfo.MISSION_SPY_RETURN_FURI;
		if (isReturn && player.shopItems[ShopInfo.ANTENNA] != 1)
			return;

		var now = Date.now().getTime();
		completeManualMission(player, missionId, now);

		var otherId = switch (missionId) {
			case MissionInfo.MISSION_SPY_RETURN_ESCORP: MissionInfo.MISSION_SPY_STAY_FURI;
			case MissionInfo.MISSION_SPY_STAY_FURI: MissionInfo.MISSION_SPY_RETURN_ESCORP;
			case MissionInfo.MISSION_SPY_RETURN_FURI: MissionInfo.MISSION_SPY_STAY_ESCORP;
			case MissionInfo.MISSION_SPY_STAY_ESCORP: MissionInfo.MISSION_SPY_RETURN_FURI;
			default: -1;
		};
		if (otherId >= 0)
			setMissionState(player, otherId, MissionInfo.STATUS_CANCELED, -1);

		player.spyReturnWins = 0;
		player.minerai += MissionInfo.SPY_RETURN_REWARD;

		switch (missionId) {
			case MissionInfo.MISSION_SPY_RETURN_ESCORP:
				player.faction = MissionInfo.FACTION_ESCORP;
				player.rank = player.spyRank;
				player.items[MissionInfo.BELT_PASS] = MissionInfo.COLLECTED;
				setMissionState(player, MissionInfo.MISSION_FIGHT_FURI, MissionInfo.STATUS_ACTIVE, now);
				player.levelMission = null;
			case MissionInfo.MISSION_SPY_RETURN_FURI:
				player.faction = MissionInfo.FACTION_FURI;
				player.rank = player.spyRank;
				player.items[MissionInfo.EVASION] = MissionInfo.COLLECTED;
				player.levelMission = null;
			default:
		}
	}

	@:jsasync static function logout(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		res.setHeader('set-cookie', ['abtoken=; expires=Thu, 01 Jan 1970 00:00:00 GMT; path=/']);
		res.redirect("/");
	}

	@:jsasync static function help(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var helpTemplatePath = Path.join(Config.GLOBAL.frontendRoot, 'help.html');
		var helpTemplate:String = Fs.readFileSync(helpTemplatePath, {encoding: "utf-8"});
		res.end(helpTemplate);
	}

	@:jsasync static function userPage(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var player = req.locals.player;
		if (player == null) {
			res.redirect("/");
			return;
		}
		var userTemplatePath = Path.join(Config.GLOBAL.frontendRoot, 'user.html');
		var userTemplate:String = Fs.readFileSync(userTemplatePath, {encoding: "utf-8"});

		var rendered:String = userTemplate.replace("{{minerals}}", Std.string(player.minerai))
			.replace("{{playerId}}", Std.string(player.pid))
			.replace("{{playerNick}}", Std.string(player.nick));
		res.end(rendered);
	}

	@:jsasync static function leaderboardApi(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var player = req.locals.player;
		if (player == null) {
			res.json({error: "Not logged in"});
			return;
		}

		var cached = RedisClient.get("alphabounce:cache:leaderboard").jsawait();
		if (cached != null) {
			res.json(Unserializer.run(cached));
			return;
		}

		// Create ranking
		var rankingRaw:Dynamic<String> = RedisClient.hgetall("alphabounce:leaderboard").jsawait();
		var map = new StringMap<Int>();
		for (i in Reflect.fields(rankingRaw)) {
			map.set(i, Std.parseInt(Reflect.field(rankingRaw, i)));
		}

		// Let's get nicknames
		var ranking:Array<PlayerRanking> = [];
		for (i in map.keys()) {
			var player = getUserInfos(i).jsawait();
			ranking.push({nick: player.nick, exploration: map.get(i)});
		}

		ranking = ranking.filter(n -> n.exploration >= 5);
		ranking.sort((a, b) -> b.exploration - a.exploration);

		RedisClient.setWithTimeout("alphabounce:cache:leaderboard", Serializer.run(ranking), 60 * 3).jsawait(); // 3 minutes cache

		res.json(ranking);
	}

	@:jsasync static function adminForceMigrate(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var users = RedisClient.keys("alphabounce:user:*").jsawait();
		for (i in users) {
			var uid = i.split(":").pop();
			var user = getUserInfos(uid).jsawait();
			if (user != null && user.version < PlayerInfo.LATEST_VERSION) {
				user.migrate().jsawait();
				RedisClient.hset("alphabounce:leaderboard", user.pid, user.explo).jsawait();
				writeUserInfos(user).jsawait();
				trace('Migrated ${user.pid}, new version is ${user.version}');
			}
		}

		res.json({status: "Ok"});
	}

	@:jsasync static function fakeLoginET(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var username = req.query.username;
		var user_id = req.query.uid;

		var pi = getUserInfos(user_id).jsawait();
		if (pi == null) {
			pi = new PlayerInfo();
			pi.setToDefault();
			pi.pid = user_id;
			pi.nick = username;
			writeUserInfos(pi).jsawait();
		} else if (pi.nick != username) {
			pi.nick = user_id;
			writeUserInfos(pi).jsawait();
		}

		var token = JWTProms.sign({user_id: user_id}, JWT_KEY).jsawait();

		var cookie_age = 3600 * 24 * 365 * 5; // 5 years
		res.set({'set-cookie': 'abtoken=$token; Max-Age=$cookie_age; path=/'});

		res.end('Username = $username, user_id = $user_id');
	}

	@:jsasync static function debugSetPlayerInfos(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var uid = req.query.uid;
		var ids:String = req.query.ids;
		var removeIds:String = req.query.removeIds;
		var shopIds:String = req.query.shopIds;
		var removeShopIds:String = req.query.removeShopIds;
		var missileMax:String = req.query.missileMax;
		var missile:String = req.query.missile;
		var engine:String = req.query.engine;
		var radar:String = req.query.radar;
		var drone:String = req.query.drone;
		var comp:String = req.query.comp;
		var x:String = req.query.x;
		var y:String = req.query.y;
		var travelNames:String = req.query.travelNames;
		var clearTravel:String = req.query.clearTravel;

		var pi = getUserInfos(uid).jsawait();
		if (pi == null) {
			res.json({status: "Error", message: "Unknown user"});
			return;
		}

		if (ids != null && ids.length > 0) {
			for (idStr in ids.split(",")) {
				var id = Std.parseInt(idStr);
				if (id != null)
					pi.items[id] = MissionInfo.COLLECTED;
			}
		}

		if (removeIds != null && removeIds.length > 0) {
			for (idStr in removeIds.split(",")) {
				var id = Std.parseInt(idStr);
				if (id != null)
					pi.items[id] = MissionInfo.INVISIBLE;
			}
		}

		if (shopIds != null && shopIds.length > 0) {
			for (idStr in shopIds.split(",")) {
				var id = Std.parseInt(idStr);
				if (id != null)
					pi.shopItems[id] = 1;
			}
		}

		if (removeShopIds != null && removeShopIds.length > 0) {
			for (idStr in removeShopIds.split(",")) {
				var id = Std.parseInt(idStr);
				if (id != null)
					pi.shopItems[id] = null;
			}
		}

		if (missileMax != null)
			pi.missileMax = Std.parseInt(missileMax);
		if (missile != null)
			pi.missile = Std.parseInt(missile);
		if (engine != null)
			pi.engine = Std.parseInt(engine);
		if (radar != null)
			pi.radar = Std.parseInt(radar);
		if (drone != null)
			pi.drone = Std.parseInt(drone);

		if (comp != null && comp.length > 0) {
			for (pair in comp.split(",")) {
				var parts = pair.split(":");
				var zone = Std.parseInt(parts[0]);
				var squares = Std.parseInt(parts[1]);
				if (zone != null && squares != null)
					pi.comp[zone] = squares;
			}
		}

		if (x != null)
			pi.x = Std.parseInt(x);
		if (y != null)
			pi.y = Std.parseInt(y);

		if (clearTravel != null)
			pi.travel = [];

		if (travelNames != null && travelNames.length > 0) {
			for (name in travelNames.split(",")) {
				pi.travel.push({
					_name: name,
					_sx: pi.x,
					_sy: pi.y,
					_ex: pi.x,
					_ey: pi.y,
					_start: 0,
					_dest: 0,
					_timestamp: Date.now().getTime()
				});
			}
		}

		writeUserInfos(pi).jsawait();
		res.json({
			status: "Ok",
			items: pi.items,
			shopItems: pi.shopItems,
			missileMax: pi.missileMax,
			missile: pi.missile,
			engine: pi.engine,
			radar: pi.radar,
			drone: pi.drone,
			comp: pi.comp,
			x: pi.x,
			y: pi.y,
			travel: pi.travel
		});
	}

	@:jsasync static function hxFetch(url, options:Dynamic):Promise<FetchResponse> {
		return untyped fetch(url, options);
	}

	@:jsasync static function loginPlayerET(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var code = req.query.code;

		// Get user's token
		var response = hxFetch('${ET_URI}/oauth/token', {
			method: 'POST',
			body: Json.stringify({
				grant_type: "authorization_code",
				client_id: CLIENT_ID,
				client_secret: CLIENT_SECRET,
				redirect_uri: REDIRECT_URI,
				code: code
			}),
			headers: {
				"Content-type": 'application/json',
				"Authorization": 'Basic ' + Base64.encode(Bytes.ofString('${CLIENT_ID}:${CLIENT_SECRET}'))
			}
		}).jsawait().json().jsawait();

		var j = hxFetch('${ET_URI}/api/v1/auth/self', {
			method: 'GET',
			headers: {
				Authorization: 'Bearer ${response.access_token}'
			}
		}).jsawait().json().jsawait();

		if (j.user == null) {
			res.redirect("/");
			return;
		}

		var username = j.user.display_name.current.value;
		var user_id = j.user.id;

		var pi = getUserInfos(user_id).jsawait();
		if (pi == null) {
			pi = new PlayerInfo();
			pi.setToDefault();
			pi.pid = user_id;
			pi.nick = username;
			writeUserInfos(pi).jsawait();
			trace('New player succesfully registered: $username - $user_id');
		} else if (pi.nick != username) {
			pi.nick = username;
			writeUserInfos(pi).jsawait();
		}

		trace('Player login: $username - $user_id');
		var token = JWTProms.sign({user_id: j.user.id}, JWT_KEY).jsawait();

		var cookie_age = 3600 * 24 * 365 * 5; // 5 years
		res.set({'set-cookie': 'abtoken=$token; Max-Age=$cookie_age; path=/'});

		res.redirect("/");
	}

	static public function traceWithDatetime(data:Dynamic, ?pos:PosInfos) {
		Node.console.log('[${DateTools.format(Date.now(), "%F %T")}]', '${pos.fileName}:${pos.lineNumber}:', data);
	}

	static function main() {
		haxe.Log.trace = traceWithDatetime;
		trace("loading config");
		Config.GLOBAL.trace();

		trace("starting server");
		var registerHtmlPath = Path.join(Config.GLOBAL.frontendRoot, 'register.html');
		var indexTemplatePath = Path.join(Config.GLOBAL.frontendRoot, 'index.html');

		var registerHtml:String = Fs.readFileSync(registerHtmlPath, {encoding: "utf-8"});
		var indexTemplate:String = Fs.readFileSync(indexTemplatePath, {encoding: "utf-8"});

		CLIENT_ID = Config.GLOBAL.eternaltwinClientId;
		CLIENT_SECRET = Config.GLOBAL.eternaltwinClientSecret;
		REDIRECT_URI = Config.GLOBAL.oauthCallbackUri();
		ET_URI = Config.GLOBAL.eternaltwinUri;
		JWT_KEY = Config.GLOBAL.jwtKey;
		if (JWT_KEY == null) {
			JWT_KEY = Crypto.randomBytes(32).toString('hex');
		}

		var app = new Express();

		app.disable("x-powered-by");

		app.use(new ExpressCookieParser());
		app.use(Express.urlencoded({extended: false}));
		app.get("/logout", logout);
		app.get("/help", help);
		app.get("/user", loadPlayer, userPage);
		app.get("/api/leaderboard", loadPlayer, leaderboardApi);
		app.get("/api/forceMigrateAll", adminForceMigrate);
		app.use("/play/", loadPlayer);

		app.get("/oauth/callback", loginPlayerET);
		app.get("/", loadPlayer, (req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) -> {
			if (req.locals.uid == null) {
				if (!Config.GLOBAL.ssrCacheTemplate) {
					registerHtml = Fs.readFileSync(registerHtmlPath, {encoding: "utf-8"});
				}
				registerHtml = registerHtml.replace("{{ET_URL}}", ET_URI).replace("{{OAUTH_CALLBACK}}", REDIRECT_URI).replace('{{CLIENT_ID}}', CLIENT_ID);
				res.end(registerHtml);
				return;
			}

			var player:PlayerInfo = req.locals.player;

			if (!Config.GLOBAL.ssrCacheTemplate) {
				indexTemplate = Fs.readFileSync(indexTemplatePath, {encoding: "utf-8"});
			}

			var rendered:String = indexTemplate.replace("{{minerals}}", Std.string(player.minerai))
				.replace("{{playerId}}", player.pid.string())
				.replace("{{playerNick}}", player.nick.string());
			res.end(rendered);
		});
		app.use(Express.staticServe(Config.GLOBAL.frontendRoot));
		if (Node.process.env.exists('LOCAL')) {
			trace('[DEBUG] Using local config');
			app.get("/oauth/fake", fakeLoginET); // Debug only
			app.get("/debug/setPlayerInfos", debugSetPlayerInfos); // Debug only
			if (Config.GLOBAL.frontendStaticLocal != null)
				app.use(Express.staticServe(Config.GLOBAL.frontendStaticLocal));
		}
		app.post('/play/intercom', intercom);

		app.listen(Config.GLOBAL.port, function() {
			trace('listening at http://localhost:${Config.GLOBAL.port}/');
		});
	}
}

extern class FetchResponse {
	public function json():Promise<Dynamic>;

	public function text():Promise<String>;
}

typedef ETUser = {
	var type:String;
	var scope:String;
	var client:{
		var type:String;
		var id:String;
		var key:String;
		var display_name:String;
	};
	var user:{
		var type:String;
		var id:String;
		var display_name:{
			var current:{
				var value:String;
			};
		};
	};
}
