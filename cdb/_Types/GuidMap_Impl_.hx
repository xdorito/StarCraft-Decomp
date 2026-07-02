// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.GuidMap_Impl_ {

  static function _hx_new(): haxe.ds.Int64Map {
    return new haxe.ds.Int64Map@156();
  }

  static function get(this: haxe.ds.Int64Map, key: other): Dynamic {
    // get@595
    return this.get(key);
  }

  static function keys(this: haxe.ds.Int64Map): other {
    // keys@598
    return this.keys();
  }

  static function set(this: haxe.ds.Int64Map, key: other, value: Dynamic) {
    // set@594
    this.set(key, value);
  }
}

