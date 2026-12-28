import pixi.core.Application;
import pixi.core.Pixi;
import pixi.core.textures.Texture;
import pixi.core.graphics.Graphics;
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

		// Lower the max chord length for Graphics arcs/circles: the default (10px)
		// looks visibly faceted on the small planet fog circles
		Pixi.GRAPHICS_CURVES.maxLength = 2;

		viewEl = js.Browser.document.getElementById("inventory");
		var view = cast viewEl;
		// The page zooms the 460x320 canvas (up to 1.5x) and the screen may use a
		// device pixel ratio above 1. Render at the physical pixel density so the
		// browser does not upscale a 1x bitmap, which blurred every icon.
		// autoDensity keeps the canvas laid out at 460x320 CSS px.
		appliedResolution = targetResolution();
		app = new pixi.core.Application({
			width: 460,
			height: 320,
			view: view,
			preserveDrawingBuffer: true,
			antialias: true,
			resolution: appliedResolution,
			autoDensity: true
		});
		watchScale();

		root = new ASprite();
		app.stage.addChild(root);

		attach("mcBg", "1", "invMcBg", "bg");
		attach("cadres", "1", "invCadres", "cadres");
		attach("mcShade", "1", "invMcShade", "shade", 5, 2.5);

		initPad();
		initBalls();
		initGenerator();
		initRadar();
		initLandingPods();
		initSurfaceReactor();
		initMaps();
		initDrones();
		initCenter();
		initEarthMap();
		initStars();
		initMissiles();
		initPassengers();
		initGadgets();
		initPlanets();
		sharpenDetails(root, appliedResolution);
	}

	static function initPad() {
		var padCenterX = 53.5;
		var padTopY = 2.0;

		// Inventory-only pad scale: each owned envelope extension fills one notch of mcShade.
		// Gameplay pad width stays on Cs.pi.getRay().
		var extensions = 0;
		if (Cs.pi.gotItem(MissionInfo.EXTENSION))
			extensions++;
		if (Cs.pi.gotItem(MissionInfo.EXTENSION_2))
			extensions++;
		if (Cs.pi.gotItem(MissionInfo.EXTENSION_3))
			extensions++;
		var sr = [29, 35, 42, 50][extensions];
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
		var lifeHint = life + (life == 1 ? Text.get.WEB_TEXTS.get("inv_extra_life") : Text.get.WEB_TEXTS.get("inv_extra_lifes"));
		for (i in 0...4) {
			var frame = i < life ? "1" : "slot";
			var mc = attach("mcMiniPad", frame, "invMcMiniPad", 'miniPad$i', miniPadStartX + i * miniPadPitch, miniPadY);
			if (i < life)
				setHint(mc, lifeHint);
		}
	}

	static var BALL_GLOW_COLORS = [0xffcc00, 0x68f906, 0x9933ff, 0x33ffff];
	static var BALL_GLOW_STRENGTHS = [1.3, 3.0, 5.0, 4.0];
	static var BALL_GLOW_DISTANCES = [8.0, 8.0, 8.0, 10.0];

	static function initBalls() {
		var max = 0;
		if (Cs.pi.gotItem(MissionInfo.BALL_DRILL))
			max = 1;
		if (Cs.pi.gotItem(MissionInfo.BALL_SOLDAT))
			max = 2;
		if (Cs.pi.gotItem(MissionInfo.BALL_POWER))
			max = 3;
		if (Cs.pi.gotItem(MissionInfo.BALL_BLACK))
			max = 4;

		var startX = 6.0;
		var startY = 46.0;
		var line = 2;
		var pitch = 15.0;

		for (i in 0...4) {
			var x = startX + pitch * (i % line);
			var y = startY + pitch * Std.int(i / line);
			var owned = i < max;
			var frame = owned ? (i == 3 ? "core_dark" : "core") : "slot";

			var mc = attach("mcBall", frame, "invMcBall", 'ball$i', x, y);
			mc.scale.set(0.85);
			if (owned) {
				mc.filters = [
					new PixiGlowFilter({
						distance: BALL_GLOW_DISTANCES[i],
						outerStrength: BALL_GLOW_STRENGTHS[i],
						innerStrength: 0,
						color: BALL_GLOW_COLORS[i],
						quality: 0.5
					})
				];
				setHintTip(mc, Text.get.WEB_TEXTS.get('inv_ball_${i}_title'), Text.get.WEB_TEXTS.get('inv_ball_${i}_desc'));
			}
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

			var desc = StringTools.replace(Text.get.WEB_TEXTS.get("inv_generator_desc"), "::n::", Std.string(Cs.pi.engine));
			setHintTip(mc, Text.get.WEB_TEXTS.get("inv_generator_title"), desc);
		}
	}

	static function initRadar() {
		var radarX = 43.0;
		var radarY = 42.0;

		var textOffsetX = 3.5;
		var textOffsetY = 18;

		var unlocked = Cs.pi.radar > 1;
		var mc = attach("mcGenerator", unlocked ? "radar" : "radar_slot", "invMcRadar", "radar", radarX, radarY);

		if (unlocked) {
			mc.filters = [new PixiGlowFilter({distance: 2, outerStrength: 1.5, innerStrength: 0, color: 0x384561, quality: 0.5})];

			var field = root.initTextField("radarField",
				{x: Std.int(radarX + textOffsetX), y: Std.int(radarY + textOffsetY), size: 10, color: 0xf7f700, bold: true});
			field.text = Std.string(Cs.pi.radar - 1);

			var desc = StringTools.replace(Text.get.WEB_TEXTS.get("inv_radar_desc"), "::n::", Std.string(Cs.pi.radar));
			setHintTip(mc, Text.get.WEB_TEXTS.get("inv_radar_title"), desc);
		}
	}

	static function initLandingPods() {
		var podX = 85.0;
		var podY = 45.0;

		var owned = Cs.pi.shopItems[ShopInfo.PODS] == 1;
		var n = 1;
		if (owned)
			for (i in 0...3)
				if (Cs.pi.shopItems[ShopInfo.PODS_EXTEND_0 + i] == 1)
					n++;

		var mc = attach("mcPod", owned ? '$n' : "slot", "invMcPod", "pod", podX, podY);

		if (owned) {
			var desc = StringTools.replace(Text.get.WEB_TEXTS.get("inv_pod_desc"), "::n::", Std.string(n * 2));
			setHintTip(mc, Text.get.WEB_TEXTS.get("inv_pod_title"), desc);
		}
	}

	static function initSurfaceReactor() {
		var reactorX = 114.0;
		var reactorY = 42.0;

		var textOffsetX = 3;
		var textOffsetY = 18;

		var unlocked = Cs.pi.gotItem(MissionInfo.LANDER_REACTOR);
		var mc = attach("mcGenerator", unlocked ? "reactor" : "reactor_slot", "invMcReactor", "reactor", reactorX, reactorY);

		if (unlocked) {
			var reactor = 1;
			for (i in 0...3)
				if (Cs.pi.shopItems[ShopInfo.LANDER_REACTOR_0 + i] == 1)
					reactor++;

			var field = root.initTextField("reactorField",
				{x: Std.int(reactorX + textOffsetX), y: Std.int(reactorY + textOffsetY), size: 10, color: 0xf7f700, bold: true});
			field.text = Std.string(reactor);

			var desc = StringTools.replace(Text.get.WEB_TEXTS.get("inv_reactor_desc"), "::n::", Std.string(reactor));
			setHintTip(mc, Text.get.WEB_TEXTS.get("inv_reactor_title"), desc);
		}
	}

	static function initMaps() {
		var startX = 14.0;
		var startY = 87.0;
		var pitch = 43.0;

		var owned = [Cs.pi.gotItem(MissionInfo.MAP_SHOP), Cs.pi.shopItems[ShopInfo.MISSILE_MAP] == 1, false];
		var frames = ["shop", "missile", "slot"];

		for (i in 0...3) {
			var x = startX + pitch * i;
			var mc = attach("mcMap", owned[i] ? frames[i] : "slot", "invMcMap", 'map$i', x, startY);

			if (owned[i])
				setHintTip(mc, Text.get.WEB_TEXTS.get('inv_map_${i}_title'), Text.get.WEB_TEXTS.get('inv_map_${i}_desc'));
		}
	}

	static function initDrones() {
		var droneX = 18.0;
		var droneY = 138.0;

		var mc = attach("mcDrone", Cs.pi.drone > 0 ? "2" : "1", "invMcDrone", "drone", droneX, droneY);
		mc.scale.set(0.77);
		if (Cs.pi.drone > 0)
			setHintTip(mc, Text.get.WEB_TEXTS.get("inv_drone_title"), Text.get.WEB_TEXTS.get("inv_drone_desc"));

		var miniStartX = 6.0;
		var miniStartY = 189.0;
		var miniPitchX = 16.0;
		var miniPitchY = 15.0;
		var miniCols = 5;

		for (i in 0...10) {
			var x = miniStartX + miniPitchX * (i % miniCols);
			var y = miniStartY + miniPitchY * Std.int(i / miniCols);
			var owned = i < Cs.pi.drone;
			attach("mcDrone", owned ? "2_mini" : "1_mini", "invMcDroneMini", 'droneMini$i', x, y);
		}

		var options = [ShopInfo.DRONE_PERFO, ShopInfo.DRONE_SPEED, ShopInfo.DRONE_CONVERTER, ShopInfo.DRONE_COLLECTOR];
		var capsuleX = 101.0;
		var capsuleStartY = 134.0;
		var capsulePitchY = 20.0;

		for (i in 0...options.length) {
			var owned = Cs.pi.shopItems[options[i]] == 1;
			var frame = owned ? '${i * 2 + 2}' : '${i * 2 + 1}';
			var mc3 = attach("mcDroneCapsule", frame, "invMcDroneCapsule", 'droneCapsule$i', capsuleX, capsuleStartY + capsulePitchY * i);
			if (owned)
				setHintTip(mc3, Text.get.WEB_TEXTS.get('inv_drone_opt_${i}_title'), Text.get.WEB_TEXTS.get('inv_drone_opt_${i}_desc'));
		}
	}

	static function initCenter() {
		var cx = 228.0;
		var cy = 79.0;

		var passRay = 50.6 * 0.6;
		for (i in 0...3) {
			var a = i / 3 * 6.28 - 1.57 + 0.04;
			var x = cx + Math.cos(a) * passRay;
			var y = cy + Math.sin(a) * passRay;
			var owned = Cs.pi.gotItem(MissionInfo.CARD_RED + i);
			var frame = owned ? '${2 + i}' : "1";
			var mc = attach("mcCirclePass", frame, "invMcCirclePass", 'circlePass$i', x - 14, y - 12);
			if (owned)
				setHintTip(mc, Text.get.WEB_TEXTS.get('inv_pass_${i}_title'), Text.get.WEB_TEXTS.get("inv_pass_desc"));
		}

		var tabletRay = 60.0;
		for (i in 0...12) {
			var a = (i - 0.5) / 12 * 6.28;
			var x = cx + Math.cos(a) * tabletRay;
			var y = cy + Math.sin(a) * tabletRay;
			var owned = Cs.pi.gotItem(MissionInfo.TBL_0 + i);
			var mc = attach("mcTablet", owned ? 'glyph${i + 1}' : "slot", "invMcTablet", 'tablet$i', x - 9, y - 10.5);
			if (owned) {
				setHintTip(mc, Text.get.WEB_TEXTS.get("inv_tablet_title"), Text.get.WEB_TEXTS.get("inv_tablet_desc"));
			}
		}
	}

	static function initEarthMap() {
		var mapX = 159.0;
		var mapY = 167.0;
		var xmax = 7;
		var ymax = 6;
		var cs = 8;

		attach("mcEarthMap", "1", "invMcEarthMap", "earthMapBg", mapX, mapY);

		var n = 0;
		var grid = [for (x in 0...xmax) [for (y in 0...ymax) false]];
		for (i in 0...xmax * ymax) {
			var flag = Cs.pi.gotItem(MissionInfo.EMAP_0 + i);
			grid[i % xmax][Std.int(i / xmax)] = flag;
			if (flag)
				n++;
		}

		if (n == 0)
			return;

		var max = xmax * ymax;
		var flCoord = n == max;

		// Shuffle parts display
		var seed = new mt.Rand(456);
		for (i in 0...100) {
			var ax = seed.random(xmax);
			var ay = seed.random(ymax);
			var bx = seed.random(xmax);
			var by = seed.random(ymax);
			var aval = grid[ax][ay];
			var bval = grid[bx][by];
			grid[ax][ay] = bval;
			grid[bx][by] = aval;
		}

		var ghost = attach("mcEarthMap", "2", "invMcEarthMap", "earthMapGhost", mapX, mapY);
		ghost.alpha = 0.2;

		var revealed = attach("mcEarthMap", "2", "invMcEarthMap", "earthMapRevealed", mapX, mapY);
		revealed.filters = [new PixiGlowFilter({distance: 2, outerStrength: 2, innerStrength: 0, color: 0x00ff00, quality: 0.3})];

		var maskG = new Graphics();
		maskG.beginFill(0xffffff);
		for (x in 0...xmax)
			for (y in 0...ymax)
				if (grid[x][y])
					maskG.drawRect(mapX + x * cs, mapY + y * cs, cs, cs);
		maskG.endFill();
		root.addChild(maskG);
		revealed.mask = maskG;

		if (!flCoord) {
			var desc = StringTools.replace(Text.get.WEB_TEXTS.get("inv_earthmap_desc"), "::n::", Std.string(max - n));
			setHintTip(revealed, Text.get.WEB_TEXTS.get("inv_earthmap_title"), desc);
			return;
		}

		// Same formula/seed as the real Earth placement in navi/Map.hx's
		// setInfos()
		// TODO factor this code into a common function
		// The original inventory SWF never shifts the seed in Nightmare mode, so the
		// completed PID map keeps showing the same coordinates as in Normal mode.
		var coordSeed = new mt.Rand(Std.parseInt(Cs.pi.pid));
		var ray = 1500 + coordSeed.random(500);
		var ex = coordSeed.random(ray) * (coordSeed.random(2) * 2 - 1);
		var ey = (ray - Std.int(Math.abs(ex))) * (coordSeed.random(2) * 2 - 1);

		var textOpts = {
			x: Std.int(mapX + xmax * cs / 2),
			y: Std.int(mapY + 12),
			size: 12,
			font: "monospace",
			color: 0x000000,
			bold: true,
			align: "center"
		};
		var field = root.initTextField("earthMapField", textOpts);
		field.style.stroke = 0x00f900;
		field.style.strokeThickness = 2;
		field.text = '[$ex]';

		var textOpts2 = {
			x: Std.int(mapX + xmax * cs / 2),
			y: Std.int(mapY + 26),
			size: 12,
			font: "monospace",
			color: 0x000000,
			bold: true,
			align: "center"
		};
		var field2 = root.initTextField("earthMapField2", textOpts2);
		field2.style.stroke = 0x00f900;
		field2.style.strokeThickness = 2;
		field2.text = '[$ey]';

		setHintTip(revealed, Text.get.WEB_TEXTS.get("inv_earthmap_complete_title"), Text.get.WEB_TEXTS.get("inv_earthmap_complete_desc"));
	}

	static var STARS = [
		MissionInfo.STAR_RED,
		MissionInfo.STAR_ORANGE,
		MissionInfo.STAR_YELLOW,
		MissionInfo.STAR_GREEN,
		MissionInfo.STAR_SKY,
		MissionInfo.STAR_BLUE,
		MissionInfo.STAR_PURPLE
	];

	static function initStars() {
		var cx = 271.0;
		var cy = 190.0;
		var w = 26.0;
		var h = 19.0;
		var dx = 24.0;
		var dy = 17.0;

		for (i in 0...7) {
			var x = cx;
			var y = cy;
			if (i < 2) {
				x += (i * 2 - 1) * dx * 0.5;
				y -= dy;
			} else if (i < 5) {
				x += (i - 3) * dx;
			} else {
				x += ((i - 5) * 2 - 1) * dx * 0.5;
				y += dy;
			}

			var owned = Cs.pi.gotItem(STARS[i]);
			var frame = owned ? '${2 + i}' : "1";
			var mc = attach("mcStar", frame, "invMcStar", 'star$i', x - w / 2, y - h / 2);
			if (owned)
				setHint(mc, Text.get.WEB_TEXTS.get('inv_star_$i'));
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
				setHintTip(mc, Text.get.WEB_TEXTS.get('inv_missile_head_${i}_title'), Text.get.WEB_TEXTS.get('inv_missile_head_${i}_desc'));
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
				setHintTip(mc, Text.get.WEB_TEXTS.get('inv_missile_opt_${i}_title'), Text.get.WEB_TEXTS.get('inv_missile_opt_${i}_desc'));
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

	static function initPassengers() {
		var list = [];
		if (Cs.pi.gotItem(MissionInfo.DOUGLAS))
			list.push("Douglas");
		if (Cs.pi.gotItem(MissionInfo.SALMEEN))
			list.push("Salmeen");
		for (tr in Cs.pi.travel)
			list.push(tr._name);

		var x = 392.0;
		var y = 0;
		for (name in list) {
			var mc = attach("mcPassenger", "1", "invMcPassenger", 'passenger$y', x, 55 + y * 13);
			var field = mc.initTextField("field", {x: 9, y: -1, size: 10, color: 0xffffff});
			field.text = name;

			mc.filters = [
				new PixiGlowFilter({
					distance: 2,
					outerStrength: 2,
					innerStrength: 0,
					color: 0x283541,
					quality: 0.3
				})
			];

			y++;
			if (y == 6)
				return;
		}
	}

	// sid==0: always attempt to show (special-cased below); sid>0: ShopInfo id; sid<0: -MissionInfo id
	static var GADGET_UNLOCK = [
		ShopInfo.SUNGLASSES, // 0
		0, // 1 medal
		ShopInfo.ANTENNA, // 2
		0, // 3 antimatter
		-MissionInfo.SUPER_RADAR, // 4
		-MissionInfo.SYNTROGEN, // 5
		-MissionInfo.RETROFUSER, // 6
		-MissionInfo.COMBINAISON, // 7
		-MissionInfo.MINES, // 8 mine
		0, // 9 lycans/spignysos/AR57 fusion
		-MissionInfo.GENERATOR, // 10
		0, // 11 crystal
		-MissionInfo.BALL_DOUBLE // 12
	];

	static var GADGET_POS_ADJUST = [
		[0, -2], // 0 sunglasses
		[0, -3], // 1 medal
		[0, -2], // 2 antenna
		[0, 0], // 3 antimatter
		[0, -2], // 4 ambro-x
		[0, -2], // 5 syntrogen
		[0, -2], // 6 retrofuser
		[0, -1], // 7 combinaison
		[0, 0], // 8 mine
		[0, -2], // 9 lycans/spignysos/AR57
		[0, -2], // 10 genemill
		[0, -3], // 11 crystal
		[0, -2] // 12 jumeleur
	];

	static function initGadgets() {
		var startX = 314.0;
		var startY = 146.0;
		var line = 5;

		for (i in 0...15) {
			var x = startX + (i % line) * 28;
			var y = startY + Std.int(i / line) * 25;
			attach("mcGadgetSlot", "1", "invMcGadgetSlot", 'gadgetSlot$i', x, y);

			if (i >= GADGET_UNLOCK.length)
				continue;

			var sid = GADGET_UNLOCK[i];
			var unlocked = sid == 0 || (sid > 0 && Cs.pi.shopItems[sid] == 1) || (sid < 0 && Cs.pi.gotItem(-sid));
			if (!unlocked)
				continue;

			var frame = '$i';
			var title = Text.get.WEB_TEXTS.get('inv_gadget_${i}_title');
			var desc = Text.get.WEB_TEXTS.get('inv_gadget_${i}_desc');
			var visible = true;

			switch (i) {
				case 1:
					if (Cs.pi.gotItem(MissionInfo.MEDAL)) {
						frame = "1_complete";
						title = Text.get.WEB_TEXTS.get("inv_gadget_medal_title");
						desc = Text.get.WEB_TEXTS.get("inv_gadget_medal_desc");
					} else {
						// Each of the 3 medal shards is its own piece, shown independently
						var pieces = ["1_p0", "1_p1", "1_p2"];
						var adj = GADGET_POS_ADJUST[i];
						var hintTarget:ASprite = null;
						for (k in 0...3) {
							if (Cs.pi.gotItem(MissionInfo.MEDAL_0 + k)) {
								var p = attach("mcGadget", pieces[k], "invMcGadget", 'gadget${i}_p$k', x + adj[0], y + adj[1]);
								p.filters = [new PixiGlowFilter({distance: 2, outerStrength: 2, innerStrength: 0, color: 0xffffff, quality: 0.3})];
								hintTarget = p;
							}
						}
						if (hintTarget != null)
							setHintTip(hintTarget, Text.get.WEB_TEXTS.get("inv_gadget_medal_incomplete_title"), Text.get.WEB_TEXTS.get("inv_gadget_medal_incomplete_desc"));
						continue;
					}
				case 3:
					var fr = 0;
					for (k in 0...4)
						if (Cs.pi.gotItem(MissionInfo.ANTIMAT_0 + k))
							fr++;
					visible = fr > 0;
					if (visible) {
						frame = '3_$fr';
						title = Text.get.WEB_TEXTS.get("inv_gadget_antimat_title");
						desc = StringTools.replace(Text.get.WEB_TEXTS.get("inv_gadget_antimat_desc"), "::n::", Std.string(fr));
					}
				case 8:
					var fr = 1;
					if (Cs.pi.shopItems[ShopInfo.MINE_0] == 1)
						fr++;
					if (Cs.pi.shopItems[ShopInfo.MINE_1] == 1)
						fr++;
					if (Cs.pi.shopItems[ShopInfo.MINE_2] == 1)
						fr++;
					frame = '8_$fr';
					title = Text.get.WEB_TEXTS.get("inv_gadget_mine_title");
					desc = StringTools.replace(Text.get.WEB_TEXTS.get("inv_gadget_mine_desc"), "::n::", Std.string(fr));
				case 9:
					var fr = 0;
					if (Cs.pi.gotItem(MissionInfo.STONE_LYCANS))
						fr += 1;
					if (Cs.pi.gotItem(MissionInfo.STONE_SPIGNYSOS))
						fr += 2;
					visible = fr > 0;
					if (visible) {
						frame = '9_$fr';
						title = Text.get.WEB_TEXTS.get("inv_gadget_lycans_title");
						desc = Text.get.WEB_TEXTS.get("inv_gadget_lycans_desc");
						if (fr == 2) {
							title = Text.get.WEB_TEXTS.get("inv_gadget_spignysos_title");
							desc = Text.get.WEB_TEXTS.get("inv_gadget_spignysos_desc");
						}
						if (fr == 3) {
							title = Text.get.WEB_TEXTS.get("inv_gadget_ar57_title");
							desc = Text.get.WEB_TEXTS.get("inv_gadget_ar57_desc");
						}
					}
				case 11:
					var fr = 0;
					for (k in 0...5)
						if (Cs.pi.gotItem(MissionInfo.CRYSTAL_0 + k))
							fr++;
					visible = fr > 0;
					if (visible) {
						frame = '11_$fr';
						title = Text.get.WEB_TEXTS.get("inv_gadget_crystal_title");
						desc = StringTools.replace(Text.get.WEB_TEXTS.get("inv_gadget_crystal_desc"), "::n::", Std.string(fr));
					}
				default:
			}

			if (!visible)
				continue;

			var adj = GADGET_POS_ADJUST[i];
			var mc = attach("mcGadget", frame, "invMcGadget", 'gadget$i', x + adj[0], y + adj[1]);
			mc.filters = [new PixiGlowFilter({distance: 2, outerStrength: 2, innerStrength: 0, color: 0xffffff, quality: 0.3})];
			if (title != null)
				setHintTip(mc, title, desc);
		}
	}

	static var PLANET_RADIUS = 19.0;
	static var UNEXPLORED_COLOR = 0x1f2a4a;

	static function initPlanets() {
		var startX = 36.0;
		var startY = 244.0;
		var colPitch = 59.5;
		var rowPitch = 27.5;

		var xi = 0;
		var y = startY;
		var sens = -1;

		for (i in 0...ZoneInfo.list.length) {
			if (i == ZoneInfo.ASTEROBELT)
				continue;

			var cx = startX + sens * 14.5 + xi * colPitch;
			var cy = y;
			xi++;
			if (i == 7 || i == 15) {
				y += rowPitch;
				sens *= -1;
				xi = 0;
			}

			var squares = ZoneInfo.getSquares(i).length;
			var explored = Cs.pi.comp[i] != null ? Cs.pi.comp[i] : 0;
			var comp = squares > 0 ? Math.round(explored / squares * 100) : 0;

			var zone = attach("mcZone", '$i', "invMcZone", 'zone$i', cx, cy);
			zone.anchor.set(0.5, 0.5);
			zone.scale.set(0.35);

			// Unexplored portion of the planet
			var startAngle = -Math.PI / 2 + (comp / 100) * Math.PI * 2;
			var endAngle = -Math.PI / 2 + Math.PI * 2;

			var fog = new Graphics();
			fog.beginFill(UNEXPLORED_COLOR);
			fog.moveTo(cx, cy);
			fog.arc(cx, cy, PLANET_RADIUS, startAngle, endAngle);
			fog.lineTo(cx, cy);
			fog.endFill();
			root.addChild(fog);

			if (comp > 0 && comp < 100) {
				var field = root.initTextField('planetField$i',
					{x: Std.int(cx), y: Std.int(cy - 10), size: 15, color: 0xffffff, bold: true, align: "center", font: "Impact"});
				field.style.stroke = 0x000000;
				field.style.strokeThickness = 2;
				field.style.lineJoin = "round";
				field.resolution = 2;
				field.text = '$comp%';
			}

			if (comp > 0) {
				var desc = comp == 100 ? Text.get.WEB_TEXTS.get('inv_planet_lore_$i') : Text.get.WEB_TEXTS.get("inv_exploring");
				if (desc == null)
					desc = "";
				setHintTip(zone, ZoneInfo.list[i].name, desc);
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

	static var appliedResolution:Float = 1;
	static var watchingScale = false;

	/** Physical pixels per inventory pixel: page zoom times device pixel ratio. */
	static function targetResolution():Float {
		var px = js.Browser.window.devicePixelRatio;
		if (px == null || !(px >= 1))
			px = 1;
		var scale = 1.0;
		var attr = js.Browser.document.documentElement.getAttribute("data-ab-scale");
		if (attr != null) {
			var parsed = Std.parseFloat(attr);
			if (!Math.isNaN(parsed) && parsed > 0)
				scale = parsed;
		}
		// Below 1x the canvas is shrunk by the browser, so native resolution is enough.
		return Math.max(1, scale * px);
	}

	/** Re-render the inventory when the zoom or pixel density changes. */
	static function watchScale() {
		if (watchingScale)
			return;
		watchingScale = true;
		var refresh = function() {
			// responsive.js updates data-ab-scale on the next animation frame.
			js.Browser.window.requestAnimationFrame(function(_) {
				js.Browser.window.requestAnimationFrame(function(_) {
					if (app == null || viewEl == null)
						return;
					// The section was rebuilt and replaced the canvas.
					if (app.view != viewEl || !js.Browser.document.body.contains(cast viewEl))
						return;
					var res = targetResolution();
					if (Math.abs(res - appliedResolution) > 0.01) {
						// Resize the existing renderer instead of rebuilding it, so the
						// canvas, sprites and pointer handlers stay in place.
						appliedResolution = res;
						var renderer:Dynamic = app.renderer;
						renderer.resolution = res;
						renderer.resize(460, 320);
						// The interaction manager keeps the resolution it was created with,
						// so sync it or hover hit-testing drifts after a resolution change.
						if (renderer.plugins != null && renderer.plugins.interaction != null)
							renderer.plugins.interaction.resolution = res;
						// Pixi rounds the backing store to whole pixels and derives the CSS
						// size from it, which can drift by a fraction of a pixel. Pin the
						// layout size so pointer mapping stays exact.
						app.view.style.width = "460px";
						app.view.style.height = "320px";
						sharpenDetails(root, res);
					}
				});
			});
		};
		js.Browser.window.addEventListener("resize", function(_) refresh());
		var vv:Dynamic = (untyped js.Browser.window).visualViewport;
		if (vv != null)
			vv.addEventListener("resize", function(_) refresh());
	}

	/**
	 * Text glyphs and glow filters are rasterized into their own textures at
	 * resolution 1 by default, so match them to the renderer resolution.
	 */
	static function sharpenDetails(node:pixi.core.display.DisplayObject, res:Float) {
		if (Std.isOfType(node, pixi.core.text.Text)) {
			var t:pixi.core.text.Text = cast node;
			if (t.resolution < res)
				t.resolution = res;
		}
		if (node.filters != null) {
			for (f in node.filters)
				f.resolution = res;
		}
		var c = Std.downcast(node, pixi.core.display.Container);
		if (c != null) {
			for (child in c.children)
				sharpenDetails(child, res);
		}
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

		// Inventory PNGs are rasterized from the original Flash vectors at 3x so
		// they stay crisp under 1.5x page zoom and HiDPI displays.
		(untyped Texture).fromURL('images_inv/$folder/$frame.png?v=${SpriteData.spriteVersion}', {resolution: 3}).then((texture:Texture) -> {
			a.load(texture);
		});

		return a;
	}
}
