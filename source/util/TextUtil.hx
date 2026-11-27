package util;

import Paths;
#if sys
import sys.FileSystem;
import sys.io.File;
#end

class TextUtil
{
	static public function getTextFromFile(key:String, library:String = '', ?ignoreMods:Bool = false):String
	{
		var fullpath = library != '' ? library + '/' + key : key;
		#if sys
		if (!ignoreMods && FileSystem.exists(Paths.checkmods(fullpath)))
			return File.getContent(Paths.checkmods(fullpath));

		if (FileSystem.exists('assets' + fullpath))
			return File.getContent('assets' + fullpath);
		#end
	}
}
