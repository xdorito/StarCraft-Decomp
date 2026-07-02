// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Attribute_group_Impl_ {
  static var Attribute: Int;
  static var Ship: Int;
  static var Corpo: Int;
  static var CorpoRights: Int;
  static var Tools: Int;
  static var Shield: Int;
  static var Skills: Int;
  static var Combat: Int;
  static var Unlock: Int;
  static var Building: Int;
  static var Farm: Int;
  static var Player: Int;
  static var PlayerLevels: Int;
  static var Skill_Requirements: Int;
  static var Level_Reduction: Int;
  static var UnitStats: Int;
  static var Planet: Int;
  static var Asteroid: Int;
  static var System: Int;
  static var Link: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Attribute_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Attribute_group_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Attribute_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Attribute_group_Impl_.NAMES.array[this];
  }
}

