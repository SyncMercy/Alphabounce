import pixi.core.Application;
import pixi.core.textures.Texture;
import display.ASprite;
import navi.menu.Shop.PixiGlowFilter;
import StringTools;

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
		app = new pixi.core.Application({width: 460, height: 320, view: view, preserveDrawingBuffer: true});

		root = new ASprite();
		app.stage.addChild(root);

		attach("mcBg", "1", "invMcBg", "bg");
		attach("cadres", "1", "invCadres", "cadres");
		attach("mcShade", "1", "invMcShade", "shade", 5, 2.5);

		initPad();
		initGenerator();
		initMissiles();
	}

	static function initPad() {
		var padCenterX = 53.5;
		var padTopY = 2.0;

		var sr = Cs.pi.getRay();
		var w = sr - 12;

		var hasMedal = Cs.pi.gotItem(MissionInfo.MEDAL);
		var sideFrame = hasMedal ? "side0_blue" : "side0";
		var midFrame = hasMedal ? "mid_blue" : "mid";

		attach("mcPad", sideFrame, "invMcPadSide", "padSide0", padCenterX - sr, padTopY);

		var side1 = attach("mcPad", sideFrame, "invMcPadSide", "padSide1", padCenterX + sr, padTopY);
		side1.scale.x = -1;

		var mid = attach("mcPad", midFrame, "invMcPadMid", "padMid", padCenterX - w, padTopY);
		mid.scale.x = (w * 2) / 100;

		var miniPadStartX = 4.5;
		var miniPadY = 24.0;
		var miniPadPitch = 25.0;

		var life = Cs.pi.getLife();
		var lifeHint = life + (life == 1 ? Texts.texts.get("inv_extra_life") : Texts.texts.get("inv_extra_lifes"));
		for (i in 0...4) {
			var frame = i < life ? "1" : "slot";
			var mc = attach("mcMiniPad", frame, "invMcMiniPad", 'miniPad$i', miniPadStartX + i * miniPadPitch, miniPadY);
			if (i < life)
				setHint(mc, lifeHint);
		}
	}

	static function initGenerator() {
		var genX = 113.0;
		var genY = 3.0;

		var textOffsetX = 3;
		var textOffsetY = 18;

		var unlocked = Cs.pi.engine > 1;
		var mc = attach("mcGenerator", unlocked ? "1" : "slot", "invMcGenerator", "generator", genX, genY);

		if (unlocked) {
			var field = mc.initTextField("field", {x: textOffsetX, y: textOffsetY, size: 10, color: 0xf7f700, bold: true});
			field.text = Std.string(Cs.pi.engine - 1);

			var desc = StringTools.replace(Texts.texts.get("inv_generator_desc"), "::n::", Std.string(Cs.pi.engine));
			setHintTip(mc, Texts.texts.get("inv_generator_title"), desc);
		}
	}

	static function initMissiles() {
		var type = Cs.pi.missileMax > 0 ? 1 + Cs.pi.getMissileType() : 0;

		var headX = 314.0;
		var headY = 7.0;
		for (i in 0...4) {
			var unlocked = i < type;
			var frame = unlocked ? '${i + 2}' : "1";
			var x = headX + (i % 2) * 15;
			var y = headY + Std.int(i / 2) * 16;
			var mc = attach("mcMisHead", frame, "invMcMisHead", 'misHead$i', x, y);
			mc.scale.set(0.5);
			if (unlocked)
				setHintTip(mc, Texts.texts.get('inv_missile_head_${i}_title'), Texts.texts.get('inv_missile_head_${i}_desc'));
		}

		var options = [ShopInfo.LATERAL, ShopInfo.COOLER, ShopInfo.MISSILE_GENERATOR];
		var optX = 347.0;
		var optY = 5.0;
		for (i in 0...options.length) {
			var owned = Cs.pi.shopItems[options[i]] == 1;
			var frame = owned ? '${i + 1}' : '${i + 1}_slot';
			var mc = attach("mcMissileOpt", frame, "invMcMissileOpt", 'missileOpt$i', optX + i * 35, optY);
			mc.scale.set(0.85);
			if (owned)
				setHintTip(mc, Texts.texts.get('inv_missile_opt_${i}_title'), Texts.texts.get('inv_missile_opt_${i}_desc'));
		}

		var line = 7;
		var ammoX = 318.0;
		var ammoY = 57.0;
		for (i in 0...49) {
			var unlocked = i < Cs.pi.missileMax;
			var frame = unlocked ? '${1 + type}' : "1";
			var x = ammoX + (i % line) * 8;
			var y = ammoY + Std.int(i / line) * 11;
			var mc = attach("mcMissile", frame, "invMcMissile", 'missile$i', x, y);
			mc.scale.set(0.6);
			if (unlocked) {
				mc.filters = [new PixiGlowFilter({distance: 2, outerStrength: 2, color: 0x000044, quality: 0.3})];
				if (i >= Cs.pi.missile)
					mc.alpha = 0.2;
			}
		}
	}

	static function setHint(sprite:ASprite, html:String) {
		sprite.onRollOver = () -> mt.js.Tip.show(viewEl, html, null);
		sprite.onRollOut = () -> mt.js.Tip.hide();
	}


	static function setHintTip(sprite:ASprite, title:String, desc:String) {
		var html = '<strong>$title</strong><em>$desc</em>';
		sprite.onRollOver = () -> mt.js.Tip.show(viewEl, html, null);
		sprite.onRollOut = () -> mt.js.Tip.hide();
	}

	static function attach(folder:String, frame:String, sizeKey:String, instanceName:String, x:Float = 0, y:Float = 0):ASprite {
		var data = SpriteData.data.get(sizeKey);
		if (data == null)
			throw 'Unknown inventory sprite size "$sizeKey"';

		var a = new ASprite(data);
		a._name = instanceName;
		a._x = x;
		a._y = y;
		root.addChild(a);

		(untyped Texture).fromURL('images_inv/$folder/$frame.png?v=${SpriteData.spriteVersion}').then((texture:Texture) -> {
			a.load(texture);
		});

		return a;
	}
}
