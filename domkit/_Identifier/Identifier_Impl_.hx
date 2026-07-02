// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit._Identifier.Identifier_Impl_ {
  static var _UID: Int;
  static var _CACHE: haxe.ds.StringMap;
  static var _RCACHE: hl.types.ArrayObj;

  static function isDefined(this: Int): Bool {
    if (this != 0) {
    }
    return false;
  }

  static function _hx_new(name: <none>): Int {
    // get@532
    if (domkit._Identifier.$Identifier_Impl_._CACHE.get(name) == 0) {
      domkit._Identifier.$Identifier_Impl_._UID++;
      domkit._Identifier.$Identifier_Impl_._UID = domkit._Identifier.$Identifier_Impl_._UID;
      // set@533
      domkit._Identifier.$Identifier_Impl_._CACHE.set(name, reg5);
      // push@64
    }
    return domkit._Identifier.$Identifier_Impl_._UID;
  }

  static function toString(this: Int): <none> {
    if (domkit._Identifier.$Identifier_Impl_._RCACHE.length <= this) {
    }
    return domkit._Identifier.$Identifier_Impl_._RCACHE.array[this];
  }
}

