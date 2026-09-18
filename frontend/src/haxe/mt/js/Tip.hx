package mt.js;

/**
 * Extern for the global tooltip helper already bundled in app.js
 */
extern class Tip {
	static function show(refObj:Dynamic, contentHTML:String, ?cName:String, ?pRef:Bool):Void;
	static function hide():Void;
}
