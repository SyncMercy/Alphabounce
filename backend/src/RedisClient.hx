import js.lib.Promise;
import redis.Redis;

using StringTools;

class RedisClient {
	/**
	 * Namespace used by the callers in the keys they pass to this class.
	 *
	 * It is replaced by the configured namespace (`Config.redisNamespace`)
	 * before reaching Redis.
	 */
	static inline var CODE_NAMESPACE = "alphabounce:";

	static var client:Redis = null;

	static private function connect() {
		if (client == null) {
			var config = Config.GLOBAL;
			client = Redis.createClient({
				socket: {
					host: config.redisHost,
					port: config.redisPort,
				},
				username: config.redisUsername,
				password: config.redisPassword,
			});
			// Without a listener, connection errors would crash the process.
			// The client reconnects automatically.
			client.on("error", function(err) {
				trace("Redis client error: " + err);
			});
			client.connect().catchError(function(err) {
				trace("Failed to connect to Redis: " + err);
			});
		}
	}

	/**
	 * Map a key from the code namespace (`alphabounce:...`) to the configured one.
	 */
	static private function toRedisKey(key:String):String {
		var rest = key.startsWith(CODE_NAMESPACE) ? key.substr(CODE_NAMESPACE.length) : key;
		return Config.GLOBAL.redisNamespace + ":" + rest;
	}

	/**
	 * Map a key from the configured namespace back to the code namespace.
	 */
	static private function fromRedisKey(key:String):String {
		var prefix = Config.GLOBAL.redisNamespace + ":";
		return key.startsWith(prefix) ? CODE_NAMESPACE + key.substr(prefix.length) : key;
	}

	/**
	 * Check if connections to the Redis server is healthy.
	 *
	 * If helthy, this function returns `Void`.
	 * If an error is detected, it throws the error as an exception.
	 */
	static public function check():Void {
		connect();
	}

	static public function setWithTimeout(key:String, value:String, timeout_sec:Int):Promise<Bool> {
		return set(key, value).then(function(v) {
			client.expire(toRedisKey(key), timeout_sec).catchError(function(err) {
				trace("Error setting expiration: " + err);
			});
			return v;
		});
	}

	static public function keys(pattern:String):Promise<Array<String>> {
		connect();
		return client.keys(toRedisKey(pattern)).then(function(keys) {
			return [for (key in keys) fromRedisKey(key)];
		}, function(err) {
			trace("Error listing keys: " + err);
			return [];
		});
	}

	static public function hgetall(key:String):Promise<Dynamic<String>> {
		connect();
		return client.hGetAll(toRedisKey(key)).then(function(fields) {
			return fields;
		}, function(err) {
			trace("Error listing keys: " + err);
			return null;
		});
	}

	static public function set(key:String, value:String):Promise<Bool> {
		connect();
		return client.set(toRedisKey(key), value).then(function(_) {
			return true;
		}, function(err) {
			trace("Error setting key: " + err);
			return false;
		});
	}

	static public function hset(key:String, hkey:String, value:Dynamic):Promise<Bool> {
		connect();
		return client.hSet(toRedisKey(key), hkey, Std.string(value)).then(function(_) {
			return true;
		}, function(err) {
			trace("Error setting hash field: " + err);
			return false;
		});
	}

	static public function del(key:String):Promise<Bool> {
		connect();
		return client.del(toRedisKey(key)).then(function(_) {
			return true;
		}, function(err) {
			trace("Error deleting key: " + err);
			return false;
		});
	}

	static public function get(key:String):Promise<String> {
		connect();
		return client.get(toRedisKey(key));
	}
}
