// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ResGen_resources_props_flags_Impl_ {
  static var DensityIsFlatCount: Int;
  static var OnEveryPOI: Int;
  static var OnlyOnPOI: Int;
  static var NotOnPOI: Int;
  static var HasPersonality: Int;
  static var NotOnAsteroid: Int;
  static var OnlyOnAsteroid: Int;
  static var AllowedUnderwater: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$ResGen_resources_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ResGen_resources_props_flags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$ResGen_resources_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ResGen_resources_props_flags_Impl_.NAMES.array[this];
  }
}

