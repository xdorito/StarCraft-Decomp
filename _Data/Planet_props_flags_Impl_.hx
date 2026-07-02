// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Planet_props_flags_Impl_ {
  static var DiscoveredByDefault: Int;
  static var ForcePOIsInLight: Int;
  static var ForcePOIsInDark: Int;
  static var IsAsteroid: Int;
  static var AdditionalResources: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toString(this: Int): <none> {
    if (_Data.$Planet_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Planet_props_flags_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Planet_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Planet_props_flags_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

