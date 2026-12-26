package lander;

import pixi.core.math.Matrix;
import mt.bumdum.Lib;
import mt.bumdum.Phys;

enum Scenario {
	Casino;
	Traveler;
	Seller;
	Swapper;
	Empty;
	Locked;
	Treasure;
	Furi;
	Info;
	ItemGiver(id:Int);
}

class House { // }
	var game:lander.Game;

	public var sx:Int;
	public var x:Int;
	public var y:Int;
	public var type:Int;
	public var alienBehaviour:Int;

	public var scn:Scenario;

	public var seed:mt.OldRandom;
	public var eventSeed:mt.OldRandom;

	static var maskPx:PixelHelper;
	static var shellPx:PixelHelper;
	static inline var MASK_W = 234;
	static inline var MASK_H = 168;
	static inline var ANCHOR_X = 88;
	static inline var ANCHOR_Y = 84;

	public var mask:display.ASprite;
	public var mcAlien:display.ASprite;
	var cutTex:pixi.core.textures.Texture;

	static function getShellPx():PixelHelper {
		if (shellPx == null) {
			var rt = pixi.core.textures.RenderTexture.create(MASK_W, MASK_H);
			var mc = BmpTextureHelper.getASprite("mcHouse");
			mc.anchor.set(0, 0);
			mc.gotoAndStop(1);
			rt.draw(mc, new Matrix());
			shellPx = rt.extract();
			rt.destroy(true);
			mc.removeMovieClip();
		}
		return shellPx;
	}

	static function getMaskPx():PixelHelper {
		if (maskPx == null) {
			var rt = pixi.core.textures.RenderTexture.create(MASK_W, MASK_H);
			var mc = BmpTextureHelper.getASprite("mcHouse");
			mc.anchor.set(0, 0);
			mc.gotoAndStop(4);
			rt.draw(mc, new Matrix());
			maskPx = rt.extract();
			rt.destroy(true);
			mc.removeMovieClip();
		}
		return maskPx;
	}

	public function new(rnd, scn) {
		game = lander.Game.me;
		game.houses.push(this);
		seed = new mt.OldRandom(rnd);

		// SCN
		this.scn = scn;

		// POSITION
		var ma = 100;
		var mc = BmpTextureHelper.getASprite("mcHouse");
		mc.anchor.set(88 / 234, 0.5);
		x = Std.int(ma + seed.rand() * (lander.Game.WIDTH - ma * 2));
		y = game.getGround(x);

		//

		// TYPE
		type = 0;

		// Y
		var my = y - (lander.Game.HEIGHT - game.currentPlanet.dMax);

		// SX
		var a = [];
		for (n in 0...2) {
			var rx = x + (n * 2 - 1) * 80;
			var gy = game.getGround(rx);
			a.push(gy);
		}
		var dx = a[1] - a[0];
		sx = Std.int(dx / Math.abs(dx));
		if (dx == 0)
			sx = 1;

		// DRAW
		var m = new Matrix();
		m.scale(sx, 1);
		m.translate(x, my);
		game.bmpForeground.draw(mc, m);

		var fr = 3;
		if (scn == Locked)
			fr = 2;

		mc.gotoAndStop(fr);
		game.bmpDecor.draw(mc, m);

		mc.removeMovieClip();

		// SCENARIO
	}

	public function dig() {
		if (game.bmpGroundPx == null)
			return;
		var mp = getMaskPx();
		var gPixels = game.bmpGroundPx.getPixels();
		var gw = game.bmpGroundPx.width;
		var gh = game.bmpGroundPx.height;
		var gyBase = y - (lander.Game.HEIGHT - game.currentPlanet.gMax);
		for (v in 0...MASK_H) {
			var gy = gyBase + (v - ANCHOR_Y);
			if (gy < 0 || gy >= gh)
				continue;
			for (u in 0...MASK_W) {
				if (mp.getPixelAlpha(u, v) < 20)
					continue;
				var gx = x + sx * (u - ANCHOR_X);
				if (gx < 0 || gx >= gw)
					continue;
				var idx = (gy * gw + gx) * 4;
				gPixels[idx] = 0;
				gPixels[idx + 1] = 0;
				gPixels[idx + 2] = 0;
				gPixels[idx + 3] = 0;
			}
		}
	}

	//
	public function update() {
		// TODO FADE IN DU MASK
		var h = lander.Game.me.hero;

		switch (alienBehaviour) {
			case 0:
				var c = 0.5;
				var dx = h.x - mcAlien._x;
				var dy = h.y - mcAlien._y;
				var dist = Math.sqrt(dx * dx + dy * dy);
				var a = Math.atan2(dy, dx);
				var d = 3 + Math.sqrt(h.vx * h.vx + h.vy * h.vy);
				mcAlien._x += Math.cos(a) * d;
				mcAlien._y += Math.sin(a) * d;
				mcAlien._alpha = Num.mm(0, dist * 5, 100);
				if (dist < 6) {
					alienBehaviour = null;
					mcAlien.removeMovieClip();
				}
		}
	}

	//
	public function active() {
		eventSeed = seed.clone();

		switch (scn) {
			case Empty:

			case Locked:
				trace('Locked !');
				lander.Game.me.hero.setIcon("lock");
				return;

			case Treasure:
				var min = new lander.Mineral(seed);
				min.setValue(100 + seed.random(Std.int(lander.Game.me.level.dst * 5)));
				min.root._x = x + (eventSeed.rand() * 2 - 1) * 10;
				min.dropToSurface();
				mark();

			default:
				initAlien();
		}

		// MASK: erase the house exterior cutout from the foreground texture so interior + hero + alien are visible
		if (cutTex == null && game.bmpForegroundPx != null && game.bmpForegroundSprite != null) {
			var mp = getMaskPx();
			var shellCut = getShellPx();
			var fw = game.bmpForegroundPx.width;
			var fh = game.bmpForegroundPx.height;
			var cutPixels = new js.lib.Uint8Array(game.bmpForegroundPx.getPixels());
			var fyBase = y - (lander.Game.HEIGHT - game.currentPlanet.dMax);
			for (v in 0...MASK_H) {
				var fy = fyBase + (v - ANCHOR_Y);
				if (fy < 0 || fy >= fh)
					continue;
				for (u in 0...MASK_W) {
					if (mp.getPixelAlpha(u, v) < 20)
						continue;
					// Frame 4's mask sticks out past the shell on the entrance side
					// (a diagonal wedge over the grass). Erasing those foreground pixels
					// cuts the grass, and the foreground glow draws that diagonal edge black.
					if (shellCut.getPixelAlpha(u, v) < 20)
						continue;
					var fx = x + sx * (u - ANCHOR_X);
					if (fx < 0 || fx >= fw)
						continue;
					var idx = (fy * fw + fx) * 4;
					cutPixels[idx] = 0;
					cutPixels[idx + 1] = 0;
					cutPixels[idx + 2] = 0;
					cutPixels[idx + 3] = 0;
				}
			}
			// Ground is composited over the house shell, so the buried back-wall ends disappear.
			// When inside, paint the shell (down to the interior floor) back on top of the ground.
			var sp = getShellPx();
			var shellPixels = sp.getPixels();
			for (v in 0...MASK_H) {
				if (v > ANCHOR_Y + 4)
					continue;
				var fy = fyBase + (v - ANCHOR_Y);
				if (fy < 0 || fy >= fh)
					continue;
				for (u in 0...MASK_W) {
					// Only the buried back wall (sprite left). The entrance sill is on the right
					// and painting the shell there leaves a cream rectangle under the doorway.
					if (u >= ANCHOR_X)
						continue;
					var si = (v * MASK_W + u) * 4;
					if (shellPixels[si + 3] < 20)
						continue;
					if (mp.getPixelAlpha(u, v) >= 20)
						continue;
					var fx = x + sx * (u - ANCHOR_X);
					if (fx < 0 || fx >= fw)
						continue;
					var idx = (fy * fw + fx) * 4;
					var sa = shellPixels[si + 3] / 255;
					cutPixels[idx] = Std.int(shellPixels[si] * sa + cutPixels[idx] * (1 - sa));
					cutPixels[idx + 1] = Std.int(shellPixels[si + 1] * sa + cutPixels[idx + 1] * (1 - sa));
					cutPixels[idx + 2] = Std.int(shellPixels[si + 2] * sa + cutPixels[idx + 2] * (1 - sa));
					cutPixels[idx + 3] = Std.int(Math.max(cutPixels[idx + 3], shellPixels[si + 3]));
				}
			}
			cutTex = new PixelHelper(cutPixels, fw, fh).getTexture();
			game.bmpForegroundSprite.texture = cutTex;
			fillEntranceNotch();
		}
	}


	function fillEntranceNotch() {
		// The interior art has a rectangular notch at the bottom of the entrance wall
		// (rows 84-87, columns 156-163). The cutout mask does not cover it, so the ground
		// stored in the decor bitmap shows through as a step. Paint the notch on the decor,
		// behind the erased foreground, so the foreground glow does not outline a patch.
		if (game.bmpDecor == null)
			return;
		var decor = BmpTextureHelper.getASprite("mcHouse");
		decor.anchor.set(0, 0);
		decor.gotoAndStop(3);
		var drt = pixi.core.textures.RenderTexture.create(MASK_W, MASK_H);
		drt.draw(decor, new Matrix());
		var decorPx = drt.extract();
		drt.destroy(true);
		decor.removeMovieClip();

		var gfx = new pixi.core.graphics.Graphics();
		gfx.beginFill(0x7A4B1F);
		gfx.drawRect(0, 0, 1, 1);
		var fyBase = y - (lander.Game.HEIGHT - game.currentPlanet.dMax);
		for (v in 84...88) {
			var fy = fyBase + (v - ANCHOR_Y);
			for (u in 156...164) {
				if (decorPx.getPixelAlpha(u, v) >= 200)
					continue;
				var fx = x + sx * (u - ANCHOR_X);
				var m = new Matrix();
				m.translate(fx, fy);
				PixelHelper.draw(game.bmpDecor, gfx, m);
			}
		}
		gfx.destroy();
		coverEntranceGlow();
	}

	var entranceCover:display.ASprite;

	function coverEntranceGlow() {
		// The foreground glow darkens the vertical cut edge at the bottom of the right entrance.
		// Cover that 1px glow line with interior brown on a layer above the foreground.
		if (entranceCover != null)
			return;
		var gfx2 = new pixi.core.graphics.Graphics();
		gfx2.beginFill(0x7A4B1F);
		gfx2.drawRect(0, 0, 2, 4);
		var rt = pixi.core.textures.RenderTexture.create(2, 4);
		PixelHelper.draw(rt, gfx2, new Matrix());
		gfx2.destroy();
		var spr = new pixi.core.sprites.Sprite(rt);
		entranceCover = game.bdm.empty(lander.Game.DP_DRONES);
		entranceCover.addChild(spr);
		// Black glow line sits at the inner corner of the entrance step.
		var u = 155;
		var v = 85;
		entranceCover._x = x + sx * (u - ANCHOR_X);
		if (sx < 0)
			entranceCover._x -= 2;
		entranceCover._y = y + (v - ANCHOR_Y);
	}


	public function unactive() {
		if (entranceCover != null) {
			entranceCover.removeMovieClip();
			entranceCover = null;
		}
		if (cutTex != null) {
			if (game.bmpForegroundSprite != null && game.bmpForegroundBaseTex != null)
				game.bmpForegroundSprite.texture = game.bmpForegroundBaseTex;
			cutTex.destroy(true);
			cutTex = null;
		}
		if (mask != null) {
			mask.removeMovieClip();
			mask = null;
		}

		if (mcAlien != null) {
			mcAlien.removeMovieClip();
			mcAlien = null;
			navi.Map.me.removeMenu(0);
		}
	}

	//
	public function mark() {
		scn = Empty;
		navi.Map.me.removeMenu(0);
		lander.Game.me.flMarkHouse = true;
	}

	// SCENARIO
	static var SCN_STATS = [
		{scn: Casino, w: 0}, {scn: Swapper, w: 0}, {scn: Treasure, w: 6}, {scn: Traveler, w: 15}, {scn: Furi, w: 10}, {scn: Seller, w: 7}, {scn: Info, w: 8},
		{scn: Empty, w: 10}, {scn: Locked, w: 10}, {scn: Locked, w: 10},
	];

	static public function getScenario(zid, seed:mt.OldRandom) {
		// GIVE ITEM
		var a = [
			MissionInfo.SALMEEN_COUSIN,
			MissionInfo.BADGE_FURI,
			MissionInfo.BALL_DOUBLE,
			MissionInfo.RETROFUSER,
			MissionInfo.KARBONITE,
			MissionInfo.COMBINAISON,
		];
		for (i in 0...12)
			a.push(MissionInfo.TBL_0 + i);
		for (i in 0...42)
			a.push(MissionInfo.EMAP_0 + i);

		for (n in a) {
			var p = MissionInfo.ITEMS[n];
			if (Cs.pi.x == p.x && Cs.pi.y == p.y) {
				return navi.menu.ItemGiver.getScn(n);
			}
		}

		// ALREADY DONE
		// for( p in Cs.pi.houseDone )	if( Cs.pi.x == p[0] && Cs.pi.y == p[1] ) 	return Empty;
		if (lander.Game.me.flHouseVisited)
			return Empty;

		// DESERT
		if (lander.Game.me.currentPlanet.pop * seed.rand() < 1)
			return null;

		// INHABITE
		if (lander.Game.me.currentPlanet.pop == null)
			return null;

		//
		var sum = 0;
		for (o in SCN_STATS)
			sum += o.w;
		var rnd = seed.random(sum);
		sum = 0;
		var id = 0;
		var scn = null;
		for (o in SCN_STATS) {
			sum += o.w;
			if (sum > rnd) {
				scn = o.scn;
				break;
			}
			id++;
		}

		/*
			// CHECK ALREADY DONE
			switch(scn){
				case Traveler:
					for( o in Cs.pi.travel ) 	if( Cs.pi.x == o._sx && Cs.pi.y == o._sy ) 	return Empty;
				default:
			}
		 */

		return scn;
	}

	public function initAlien() {
		// Never stack a second NPC or a second dialog button if the house is activated again.
		if (mcAlien != null)
			return;
		mcAlien = game.bdm.attach("landerAlien", lander.Game.DP_HERO);
		mcAlien.anchor.set(0.5, 1);
		navi.menu.Shop.initAlien(mcAlien, seed.clone());
		mcAlien._x = x + (eventSeed.rand() * 2 - 1) * 30;
		// Stand on the dug interior floor (same level as the hero's feet), not the pre-dig ground line.
		mcAlien._y = game.getGround(Std.int(mcAlien._x));
		mcAlien._xscale = sx * 100;
		navi.Map.me.removeMenu(0);
		navi.Map.me.newMenu(0, launchScreen, seed.clone());
	}

	public function launchScreen() {
		var x = mcAlien._x + lander.Game.me.base._x - (mcAlien._width + 16) * 0.5;
		var y = mcAlien._y + lander.Game.me.base._y - (mcAlien._height + 16) * 0.5;

		switch (scn) {
			case Casino:
				navi.Map.me.menu = new navi.menu.World(x, y);

			case Traveler:
				navi.Map.me.menu = new navi.menu.Traveler(x, y, seed.clone());

			case Seller:
				navi.Map.me.menu = new navi.menu.Shop(x, y, seed.clone());

			case Swapper:
				navi.Map.me.menu = new navi.menu.World(x, y, seed.clone());

			case ItemGiver(id):
				navi.Map.me.menu = new navi.menu.ItemGiver(x, y, seed.clone(), id);

			case Furi:
				navi.Map.me.menu = new navi.menu.Furi(x, y, seed.clone());

			case Info:
				navi.Map.me.menu = new navi.menu.Info(x, y, seed.clone());

			default:
		}
	}

	// {
}
