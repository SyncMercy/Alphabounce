import haxe.PosInfos;
import RedisClient;
import express.Express;
import js.node.Crypto;
import js.Node;
import haxe.io.Bytes;
import haxe.crypto.Base64;
import haxe.Json;
import haxe.crypto.Md5;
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
	static private var JWT_KEY = "REPLACE_IN_PRODUCTION";
	static private var CLIENT_SECRET = "REPLACE_IN_PRODUCTION";
	static private var CLIENT_ID = "alphabounce_beta@clients";
	static private var REDIRECT_URI = "https://ab.blue112.eu/oauth/callback";
	static private var ET_URI = "https://eternaltwin.org";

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
		var levelInfos:StringMap<Int> = getLevelMap(pi.pid).jsawait();
		var status = levelInfos.get('$x,$y');

		var planet = ZoneInfo.getPlanet(x, y);
		if (victory && planet != null && (status == null || status < 1) && planet != ZoneInfo.ASTEROBELT)
			pi.comp[planet]++;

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
		return RedisClient.set(key, Serializer.run(levelInfos)).jsawait();

		return null;
	}

	@:jsasync static function getUserInfos(uid:Dynamic):Promise<PlayerInfo> {
		var key = 'alphabounce:user:$uid';
		var playerInfosR = RedisClient.get(key).jsawait();
		if (playerInfosR == null)
			return null;

		var pi = new PlayerInfo();
		pi.pid = uid;
		pi.parseInfo(playerInfosR);
		if (uid == 2138045094) {
			setPlayerPosition(pi, -36, -10);
			pi.addItem(MissionInfo.LANDER_REACTOR);
		}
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
		} else if (req.cookies.abuid != null) {
			var uid = req.cookies.abuid.parseInt();
			if (uid > MAX_PLAYER_UID) {
				next();
				return;
			}

			req.locals = {};
			req.locals.uid = uid;
			uid.string();
		} else {
			next();
			return;
		}

		var pi = getUserInfos(uid).jsawait();
		pi.pid = uid;
		// save version check
		if (pi.version == null) {
			var levels:StringMap<Int> = getLevelMap(uid).jsawait();
			var newLevels = new StringMap();
			var plays = 0;

			// change exploration data to add play counter, for mineral regeneration
			// and estimate number of plays
			for (key in levels.keys()) {
				if (levels.get(key) == 1) {
					newLevels.set(key, 1);
					plays++;
				} else if (levels.get(key) == 0)
					newLevels.set(key, -1);
			}
			pi.plays = plays;

			// add current faction
			pi.faction = if (pi.gotItem(94)) 2 else if (pi.gotItem(86)) 0 else 1;
			pi.rank = 0;

			// change mission list format, to add timestamps
			var missions:Array<{status:Int, timestamp:Float}> = [];
			for (i in 0...MissionInfo.LIST.length) {
				missions[i] = switch (untyped pi.missions[i]) {
					case 0:
						{status: 0, timestamp: Date.now().getTime()};
					case 1:
						{status: 1, timestamp: -1};
					default:
						{status: -1, timestamp: -1};
				}
			}
			pi.missions = missions;
			pi.missionLog = [];
			pi.pid = uid;

			// change planet exploration data to count explored zones
			pi.comp = [];
			for (i in 0...ZoneInfo.list.length) {
				var count:Int = 0;

				if (i != ZoneInfo.ASTEROBELT && i != ZoneInfo.KARBONIS && i != ZoneInfo.EARTH) {
					for (zone in ZoneInfo.getSquares(i))
						if (newLevels.get('${zone[0]},${zone[1]}') > 0)
							count++;
				}
				pi.comp.push(count);
			}

			pi.items[MissionInfo.EXTENSION_2] = null;

			pi.version = 1;

			var key = 'alphabounce:level:user:$uid';
			RedisClient.set(key, Serializer.run(newLevels)).jsawait();
			writeUserInfos(pi).jsawait();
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
			case _BuyItem(id):
				var item = ShopInfo.ITEMS[id];
				if (item == null)
					return;
				player.tasks = [];
				if (player.buyShopItem(id)) {
					player.checkMission();
					writeUserInfos(player).jsawait();
				}
				// send error response if failed? TODO
				_Confirm();
			case _EndGame(x, y, victory, mineral, missiles, itemId, shopItems):
				if (uid == "2138045094") {
					victory = true;
				}

				trace('End game $x $y: victory=$victory minerals=$mineral');
				setVictory(player, x, y, victory).jsawait();
				player.tasks = [];
				var changed = false;
				if (victory)
					setPlayerPosition(player, x, y).jsawait();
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
					changed = true;
				}
				if (player.levelMission == null && player.faction > 0 && player.missions[1].status == 1) {
					player.levelMission = createLevelMission(player.faction, player.rank).jsawait();
					var m = player.levelMission;
					var t:_LogData = { // for the log
						_id: player.faction == 1 ? 1000 : 1001,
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
				}

				_ServerResponse._SetInfos(getEncodedUserInfos(player).jsawait(), null, 0);
			default:
				"?";
		}
		res.end('<r>${Serializer.run(response)}</r>');
	}

	@:jsasync static function logout(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		res.setHeader('set-cookie', [
			'abuid=; expires=Thu, 01 Jan 1970 00:00:00 GMT; path=/',
			'abtoken=; expires=Thu, 01 Jan 1970 00:00:00 GMT; path=/'
		]);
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

	@:jsasync static function registerPlayer(req:ExpressRequest, res:ExpressResponse, next:?Dynamic->Void) {
		var body = req.body;
		if (body.nick == null) {
			res.redirect("/");
			return;
		}

		var uid = ("0x" + Md5.encode(body.nick).substr(0, 8)).parseInt();
		if (uid > MAX_PLAYER_UID) { // Prevent overflow on mt.persistcodec
			uid = ("0x" + Md5.encode(body.nick).substr(0, 7)).parseInt();
		}

		var pi = getUserInfos(uid).jsawait();
		if (pi == null) {
			pi = new PlayerInfo();
			pi.setToDefault();
			pi.pid = uid.string();
			pi.nick = body.nick;
			writeUserInfos(pi).jsawait();
		} else if (pi.nick == null) {
			pi.nick = body.nick;
			writeUserInfos(pi).jsawait();
		}

		var cookie_age = 3600 * 24 * 365 * 5; // 5 years
		res.set({'set-cookie': 'abuid=$uid; Max-Age=$cookie_age'});
		res.set({'content-type': 'text/html'});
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

		CLIENT_SECRET = Node.process.env.get("client_secret");
		JWT_KEY = Crypto.randomBytes(32).toString('hex');

		var port = 8001;
		var app = new Express();

		app.disable("x-powered-by");

		app.use(new ExpressCookieParser());
		app.use(Express.urlencoded({extended: false}));
		app.get("/logout", logout);
		app.get("/help", help);
		app.get("/user", loadPlayer, userPage);
		app.post("/register", registerPlayer);
		app.use("/play/", loadPlayer);

		if (Node.process.env.exists('LOCAL'))
			app.get("/oauth/fake", fakeLoginET); // Debug only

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
			app.get("/oauth/fake", fakeLoginET); // Debug only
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
