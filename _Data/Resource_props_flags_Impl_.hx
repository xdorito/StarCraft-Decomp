// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_props_flags_Impl_ {
  static var HideAtProximity: Int;
  static var DiscoveredByDefault: Int;
  static var ShowAtDistance: Int;
  static var NoDiscoveryPoint: Int;
  static var UseProximityRadar: Int;
  static var NoEncyclopedia: Int;
  static var FirstPerson: Int;
  static var FirstPersonCore: Int;
  static var RemoveOnCollect: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$Resource_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_props_flags_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Resource_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_props_flags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

