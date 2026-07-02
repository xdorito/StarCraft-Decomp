// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Skill_props_allowedLocations_Impl_ {
  static var PlanetWalk: Int;
  static var Hub: Int;
  static var GameplayInstance: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Skill_props_allowedLocations_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_allowedLocations_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Skill_props_allowedLocations_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_allowedLocations_Impl_.NAMES.array[this];
  }
}

