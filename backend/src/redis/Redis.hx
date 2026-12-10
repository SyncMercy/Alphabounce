package redis;

import js.lib.Promise;
import redis.RedisClientOptions;

/**
 * Partial type definitions for `node-redis` v4.
 *
 * See: <https://github.com/redis/node-redis/tree/redis%404.7.0/packages/client>
 */
@:jsRequire("redis")
extern class Redis {
	static public function createClient(options:RedisClientOptions):Redis;

	/**
	 * Open the connection. Commands sent before the connection is ready are queued.
	 */
	public function connect():Promise<Dynamic>;

	public function on(event:String, listener:Dynamic->Void):Redis;

	public function get(key:String):Promise<Null<String>>;
	public function set(key:String, value:String):Promise<Null<String>>;
	public function hSet(key:String, field:String, value:Dynamic):Promise<Int>;
	public function expire(key:String, seconds:Int):Promise<Bool>;
	public function del(key:String):Promise<Int>;
	public function keys(pattern:String):Promise<Array<String>>;
	public function hGetAll(key:String):Promise<Dynamic<String>>;
}
