package externs;

import js.lib.Promise;
import haxe.Constraints.Function;

@:jsRequire("jsonwebtoken")
extern class JWT {
	public static function verify(token:String, key:String, cb:Function):Void;
	public static function sign(token:String, key:String, options:{algorithm:String}, cb:Function):Void;
}
