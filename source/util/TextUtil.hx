package util;

class TextUtil
{
	static public function getTextFromFile(key:String, ?ignoreMods:Bool = false):String
	{
		#if sys
		if (!ignoreMods && FileSystem.exists(modFolders(key)))
			return File.getContent(modFolders(key));

		var resolvedPreload = resolveAssetPath(getPreloadPath(key));
		if (FileSystem.exists(resolvedPreload))
			return File.getContent(resolvedPreload);
		#end

		var levelPath = getLibraryPathForce(key);
		if (FileSystem.exists(levelPath))
			return File.getContent(levelPath);
		return Assets.getText(getPath(key, TEXT));
	}
}
