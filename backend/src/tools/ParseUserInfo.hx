package tools;

import haxe.Json;

class ParseUserInfo {
	static function main() {
		var pi = new PlayerInfo();
		pi.parseInfo(Sys.args()[0]);
		trace(Json.stringify(pi));
	}
}
