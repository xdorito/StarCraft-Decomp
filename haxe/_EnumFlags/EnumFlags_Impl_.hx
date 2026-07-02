// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe._EnumFlags.EnumFlags_Impl_ {

  static function from(e: Dynamic): Int {
    // enumIndex@16379
    return 1 << enumIndex(e);
  }
}

