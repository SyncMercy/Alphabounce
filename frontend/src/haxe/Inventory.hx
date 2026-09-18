import pixi.core.Application;
import pixi.core.textures.Texture;
import display.ASprite;

class Inventory {
	static public var app:Application;
	static var root:ASprite;
	static var viewEl:Dynamic;

	static public function init() {
		if (app != null) {
			app.destroy(true);
			app = null;
		}

		viewEl = js.Browser.document.getElementById("inventory");
		var view = cast viewEl;
		app = new pixi.core.Application({width: 460, height: 320, view: view});

		root = new ASprite();
		app.stage.addChild(root);

		attach("mcBg", "1", "invMcBg", "bg", 0);
		attach("cadres", "1", "invCadres", "cadres", 1);
		attach("mcShade", "1", "invMcShade", "shade", 2, 5, 2.5);

		initPad();
	}

	static function initPad() {
		var padCenterX = 53.5;
		var padTopY = 2.0;

		var sr = Cs.pi.getRay();
		var w = sr - 12;

		var hasMedal = Cs.pi.gotItem(MissionInfo.MEDAL);
		var sideFrame = hasMedal ? "side0_blue" : "side0";
		var midFrame = hasMedal ? "mid_blue" : "mid";

		attach("mcPad", sideFrame, "invMcPadSide", "padSide0", 3, padCenterX - sr, padTopY);

		var side1 = attach("mcPad", sideFrame, "invMcPadSide", "padSide1", 4, padCenterX + sr, padTopY);
		side1.scale.x = -1;

		var mid = attach("mcPad", midFrame, "invMcPadMid", "padMid", 5, padCenterX - w, padTopY);
		mid.scale.x = (w * 2) / 100;

		var miniPadStartX = 4.5;
		var miniPadY = 24.0;
		var miniPadPitch = 25.0;

		var life = Cs.pi.getLife();
		var lifeHint = life + (life == 1 ? Texts.texts.get("inv_extra_life") : Texts.texts.get("inv_extra_lifes"));
		for (i in 0...4) {
			var frame = i < life ? "1" : "slot";
			var mc = attach("mcMiniPad", frame, "invMcMiniPad", 'miniPad$i', 6 + i, miniPadStartX + i * miniPadPitch, miniPadY);
			if (i < life)
				setHint(mc, lifeHint);
		}
	}

	static function setHint(sprite:ASprite, html:String) {
		sprite.onRollOver = () -> mt.js.Tip.show(viewEl, html, null);
		sprite.onRollOut = () -> mt.js.Tip.hide();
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
