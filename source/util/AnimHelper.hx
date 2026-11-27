package util;

import flixel.graphics.frames.FlxAtlasFrames;

typedef AnimData =
{
	var anim:String;
	@:optional {
		var frames:String;
	}
	var name:String;
	var fps:Int;
	var loop:Bool;
	var indices:Array<Int>;
	var offsets:Array<Float>;
};

class AnimHelper
{
	static function setupframes(sprite:Dynamic, animData:Array<AnimData>)
	{
		var frames:FlxAtlasFrames;
		for (anim in animData)
		{
			if (anim.frames != null)
			{
				var atlas = FlxAtlasFrames.fromSparrow(anim.frames);
				frames.addAtlas(atlas);
			}
		}
		sprite.frames = frames;
	}

	static function addAnimData(sprite:Dynamic, animData:Array<AnimData>)
	{
		for (anim in animData)
		{
			var animAnim:String = '' + anim.anim;
			var animName:String = '' + anim.name;
			var animFps:Int = anim.fps;
			var animLoop:Bool = !!anim.loop; // Bruh
			var animIndices:Array<Int> = anim.indices;

			if (animIndices != null && animIndices.length > 0)
			{
				sprite.animation.addByIndices(animAnim, animName, animIndices, "", animFps, animLoop, false, false,);
			}
			else
			{
				animation.addByPrefix(animAnim, animName, animFps, animLoop);
			}
		}
	}
}
