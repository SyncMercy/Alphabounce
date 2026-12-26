import pixi.core.textures.Texture;

class HiResSprite {
	public static function attach(parent:display.ASprite, identifier:String, ?newName:String = "smc", ?depth:Int = 0, ?file:String = "sprite_3x.png"):display.ASprite {
		var data = SpriteData.data.get(identifier);
		if (data == null)
			throw 'Trying to load an unknown sprite "$identifier"';
		var a = new display.ASprite(data);
		var t:js.lib.Promise<Texture> = (untyped Texture).fromURL(
			'images/$identifier/$file?v=${SpriteData.spriteVersion}',
			{resolution: 3}
		);
		t.then((texture) -> {
			if (a.parent != null) {
				a.load(texture);
				a.emit("complete");
			}
		});
		parent.addChild(a);
		a.anchor.set(0.5, 0.5);
		a._name = newName;
		untyped a._zIndex = depth;
		untyped a.zsort();
		return a;
	}

	public static function attachDM(dm:mt.DepthManager, identifier:String, plan:Int):display.ASprite {
		var a = attach(dm.getMC(), identifier, identifier + "@" + Std.random(1000000), plan * 1000);
		return a;
	}
}
