package util;

class Paths
{
	static public var modlist:Array<String> = []; // this needs a way to manualy reorginize the list

	static function Sound(name:String, library:String = ''):String
	{
		if (library != '')
		{
			library = library + "/";
		}
		return checkmods(library + "sounds/" + name);
	}

	static function Image(name:String, library:String = ''):String
	{
		if (library != '')
		{
			library = library + "/";
		}
		var path = library + "images/" + name;
		return checkmods(path);
	}

	static function Font(name:String, library:String = ''):String
	{
		if (library != '')
		{
			library = library + "/";
		}
		return checkmods(library + "fonts/" + name);
	}

	static function checkmods(path:String):String
	{
		for (mod in modlist)
		{
			var modPath = "mods/" + mod + "/" + path;
			if (FileSystem.exists(modPath))
			{
				return modPath;
			}
		}

		return 'assets/' + path;
	}
}
