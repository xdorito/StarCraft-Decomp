// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.online.gamenews._Data.Data_Fields_ {

  static function deleteUnusedCache(usedCache: hl.types.ArrayObj) {
    // readDirectory@451
    var files = readDirectory("cache/");
    while (files.length > 0) {
      if (files.length <= 0) {
        var f = null;
      }
      f = files.array[0];
      0++;
      // __add__@21
      // contains@73
      if (!usedCache.contains("cache/" + f)) {
        // __add__@21
        // deleteFile@447
        deleteFile("cache/" + f);
        // __add__@21
        new dynobj@10325()["fileName"] = "shiro/online/gamenews/Data.hx";
        new dynobj@10325()["lineNumber"] = 35;
        new dynobj@10325()["className"] = "shiro.online.gamenews._Data.Data_Fields_";
        new dynobj@10325()["methodName"] = "deleteUnusedCache";
        trace("Deleted unused cache: " + f);
      }
    }
  }
}

