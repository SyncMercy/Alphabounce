// Playback timing for MovieClips that the original game.swf played on its own
// timeline. The SWF runs at 40 fps, while this port advances ASprite animations
// once per requestAnimationFrame, so on a 60 Hz (or faster) display those clips
// play too fast. Clips registered here are stopped and advanced by elapsed real
// time at the original 40 fps instead.
class FlashAnim {
	public static inline var SWF_FPS = 40;

	static var clips:Array<display.ASprite> = [];
	static var voltClips:Array<display.ASprite> = [];
	static var acc:Float = 0;

	// Original SWF frames elapsed during the last display frame.
	public static function frames():Float {
		var dt = mt.Timer.deltaT;
		if (dt < 0 || Math.isNaN(dt))
			return 0;
		// Guard against a huge first/stalled frame.
		return Math.min(dt * SWF_FPS, SWF_FPS * 0.5);
	}

	// Take a clip off the per-display-frame ASprite playback.
	public static function control(mc:display.ASprite) {
		if (mc == null)
			return;
		mc.stop();
		if (clips.indexOf(mc) < 0)
			clips.push(mc);
	}

	public static function controlVolt(mc:display.ASprite) {
		control(mc);
		if (mc != null && voltClips.indexOf(mc) < 0)
			voltClips.push(mc);
	}

	public static function update() {
		acc += frames();
		var steps = Math.floor(acc);
		acc -= steps;
		var i = 0;
		while (i < clips.length) {
			var mc = clips[i];
			if (mc.parent == null) {
				clips.splice(i, 1);
				voltClips.remove(mc);
				continue;
			}
			// Keep it off the per-display-frame playback.
			mc.stop();
			for (s in 0...steps) {
				if (mc.parent == null)
					break;
				mc.nextFrame();
				// The Volt ball clip (game.swf sprite 1355) runs
				// "_rotation = random(360);" when it reaches its last frame, then loops.
				if (voltClips.indexOf(mc) >= 0 && mc._currentframe == mc._totalframes)
					mc._rotation = Std.random(360);
			}
			i++;
		}
	}
}
