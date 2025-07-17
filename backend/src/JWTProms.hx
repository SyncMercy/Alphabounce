import haxe.Json;
import js.lib.Promise;
import externs.JWT;

class JWTProms {
	static public function verify(token:String, key:String):Promise<{user_id:String}> {
		return new Promise((res, rej) -> {
			JWT.verify(token, key, (err, decoded) -> {
				if (err)
					rej(err);
				else
					res(decoded);
			});
		});
	}

	static public function sign(token:Dynamic, key:String):Promise<String> {
		return new Promise((res, rej) -> {
			JWT.sign(Json.stringify(token), key, {algorithm: "HS256"}, (err, decoded) -> {
				if (err)
					rej(err);
				else
					res(decoded);
			});
		});
	}
}
