import pixi.core.Application;
import pixi.core.textures.Texture;
import display.ASprite;

class Inventory {
	static public var app:Application;
	static var root:ASprite;

	static public function init() {
		if (app != null) {
			app.destroy(true);
			app = null;
		}

		var view = cast js.Browser.document.getElementById("inventory");
		app = new pixi.core.Application({width: 460, height: 320, view: view});

		root = new ASprite();
		app.stage.addChild(root);

		attach("mcBg", "1", "invMcBg", "bg", 0);
		attach("cadres", "1", "invCadres", "cadres", 1);
		attach("mcShade", "1", "invMcShade", "shade", 2, 5, 2.5);
	}

	static function attach(folder:String, frame:String, sizeKey:String, instanceName:String, depth:Int, x:Float = 0, y:Float = 0):ASprite {
		var data = SpriteData.data.get(sizeKey);
		if (data == null)
			throw 'Unknown inventory sprite size "$sizeKey"';

		var a = new ASprite(data);
		a._name = instanceName;
		a._x = x;
		a._y = y;
		root.addChildAt(a, depth);

		(untyped Texture).fromURL('images_inv/$folder/$frame.png?v=${SpriteData.spriteVersion}').then((texture:Texture) -> {
			a.load(texture);
		});

		return a;
	}
}
