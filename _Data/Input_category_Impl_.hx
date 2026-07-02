// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Input_category_Impl_ {
  static var General: Int;
  static var Persona: Int;
  static var Ship: Int;
  static var ShipEditor: Int;
  static var SkillBar: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Input_category_Impl_.NAMES.length <= this) {
    }
    return _Data.$Input_category_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Input_category_Impl_.NAMES.length <= this) {
    }
    return _Data.$Input_category_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

