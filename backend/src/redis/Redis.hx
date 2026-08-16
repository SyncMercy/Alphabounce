package redis;

import haxe.extern.EitherType;
import redis.RedisClientOptions;

@:jsRequire("redis")
extern class Redis {
	static public function createClient(options:EitherType<String, RedisClientOptions>):Redis;

	public function get(key:String, cb:String->String->Void):Void;
	public function set(id:String, data:String, cb:String->Void):Void;
	public function hset(id:String, key:String, data:String, cb:String->Void):Void;
	public function expire(id:String, timeout:Int):Void;
	public function del(id:String, cb:String->Void):Void;
	public function keys(id:String, cb:String->Array<String>->Void):Void;
	public function hgetall(id:String, cb:String->Dynamic<String>->Void):Void;
}
