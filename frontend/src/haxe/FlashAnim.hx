class FlashAnim {
	public static inline var SWF_FPS = 40;

	static var clips:Array<display.ASprite> = [];
	static var voltClips:Array<display.ASprite> = [];
	static var acc:Float = 0;

	public static function frames():Float {
		var dt = mt.Timer.deltaT;
		if (dt < 0 || Math.isNaN(dt))
			return 0;
		return Math.min(dt * SWF_FPS, SWF_FPS * 0.5);
	}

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
			mc.stop();
			for (s in 0...steps) {
				if (mc.parent == null)
					break;
				mc.nextFrame();
				if (voltClips.indexOf(mc) >= 0 && mc._currentframe == mc._totalframes)
					mc._rotation = Std.random(360);
			}
			i++;
		}
	}
}
