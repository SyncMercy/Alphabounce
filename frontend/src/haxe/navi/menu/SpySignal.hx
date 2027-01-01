package navi.menu;

import pixi.core.Pixi.BlendModes;
import pixi.core.graphics.Graphics;

class SpySignal extends navi.Menu {
	var panel:display.ASprite;
	var mcButs:display.ASprite;
	var buts:Array<display.ASprite>;
	var sent:Bool;

	override function init() {
		super.init();
		sent = false;

		var panelWidth = 340;
		var panelHeight = 190;
		var panelX = Std.int((Cs.mcw - panelWidth) * 0.5);
		var panelY = Std.int((Cs.mch - panelHeight) * 0.5);

		panel = dm.empty(1);
		panel._x = panelX;
		panel._y = panelY;

		var bg = new Graphics();
		bg.lineStyle(2, 0x00CC00, 1.0);
		bg.beginFill(0x143318, 0.95);
		bg.drawRect(0, 0, panelWidth, panelHeight);
		bg.endFill();
		bg.lineStyle(1, 0x00AA00, 0.6);
		bg.moveTo(14, 42);
		bg.lineTo(panelWidth - 14, 42);
		panel.addChild(bg);

		panel.initTextField("title", {
			x: Std.int(panelWidth * 0.5),
			y: 22,
			align: "center",
			font: "GAU_font_cube_B",
			size: 16,
			color: 0x00FF00,
		});
		var titleField:pixi.core.text.Text = (cast panel).title;
		titleField.anchor.set(0.5, 0.5);
		titleField.text = Text.get.SPY_SIGNAL_TITLE;

		panel.initTextField("desc", {
			x: Std.int(panelWidth * 0.5),
			y: 88,
			align: "center",
			font: "Verdana",
			wordWrap: panelWidth - 36,
			size: 12,
			color: 0x00FF00,
		});
		var descField:pixi.core.text.Text = (cast panel).desc;
		descField.anchor.set(0.5, 0.5);
		descField.text = Text.get.SPY_SIGNAL_DESC;

		mcButs = dm.empty(2);
		mcButs._y = panelY + panelHeight - 46;
		buts = [];
		var buttonDm = new mt.DepthManager(mcButs);

		addBut(buttonDm, Text.get.SPY_SIGNAL_CONFIRM, onConfirm);
		addBut(buttonDm, Text.get.SPY_SIGNAL_CANCEL, quit);
		layoutButs();
	}

	function addBut(buttonDm:mt.DepthManager, label:String, onPress:Void->Void) {
		var mc = buttonDm.attach("mcButPeople", 0);
		mc.anchor.set(0, 0);
		mc.initTextField("field", {
			x: 50,
			y: 14,
			align: "center",
			font: "GAU_font_cube_B",
			size: 14,
			color: 0xFFFFFF,
		});
		var field:pixi.core.text.Text = (cast mc).field;
		field.anchor.set(0.5, 0.5);
		field.text = label;
		if (field.width > 90) {
			var scale = 90.0 / field.width;
			field.scale.set(scale, scale);
		}
		mc.onPress = onPress;
		mc.onRollOver = function() {
			mc.blendMode = BlendModes.ADD;
		};
		mc.onRollOut = function() {
			mc.blendMode = BlendModes.NORMAL;
		};
		buts.push(mc);
	}

	function layoutButs() {
		var gap = 16.0;
		var x = 0.0;
		for (mc in buts) {
			mc._x = x;
			x += mc._width + gap;
		}
		var total = x - gap;
		if (total < 0)
			total = 0;
		mcButs._x = (Cs.mcw - total) * 0.5;
	}

	function onConfirm() {
		if (sent)
			return;
		sent = true;
		kill();
		map.initConnexion();
		Api.spySignal();
	}
}
