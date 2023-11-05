import navi.menu.Shop.PixiGlowFilter;
import mt.bumdum.Lib.Filt;
import pixi.core.graphics.Graphics;
import pixi.core.utils.Utils;

class TestFilt {
	static function main() {
		Utils.skipHello();

		var view = cast js.Browser.document.getElementById("main");
		var app = new pixi.core.Application({width: Cs.mcw, height: Cs.mch, view: view});

		// INIT
		var root = new ASprite();
		app.stage.addChild(root);

		var graphics = new Graphics();
		graphics.beginFill(0x555555);
		graphics.drawRect(0, 0, Cs.mcw, Cs.mch);

		var squares = new Graphics();
		squares.beginFill(0x300000);
		squares.drawRect(10, 10, 20, 20);
		/*squares.drawRect(10, 35, 20, 20);
			squares.drawRect(10, 60, 20, 20);
			squares.drawRect(10, 85, 20, 20); */

		squares.filters = [
			new PixiGlowFilter({
				distance: 8,
				outerStrength: 2,
				innerStrength: 0,
				color: 0xAA00FF
			})
		];
		root.addChild(graphics);
		root.addChild(squares);
	}
}
