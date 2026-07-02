// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit._Identifier.$Identifier_Impl_ extends hl.Class {
  var _UID: Int;
  var _CACHE: haxe.ds.StringMap;
  var _RCACHE: hl.types.ArrayObj;

  dynamic function isDefined(): Bool {
    if (this != 0) {
    }
    return false;
  }

  dynamic function _hx_new(): Int {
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

  dynamic function toString(): <none> {
    if (domkit._Identifier.$Identifier_Impl_._RCACHE.length <= this) {
    }
    return domkit._Identifier.$Identifier_Impl_._RCACHE.array[this];
  }
}

