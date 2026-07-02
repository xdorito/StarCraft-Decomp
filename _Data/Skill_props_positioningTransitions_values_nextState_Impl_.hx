// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Skill_props_positioningTransitions_values_nextState_Impl_ {
  static var LongRange: Int;
  static var Flank: Int;
  static var TailgatingFront: Int;
  static var TailgatingBack: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Skill_props_positioningTransitions_values_nextState_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_positioningTransitions_values_nextState_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Skill_props_positioningTransitions_values_nextState_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_positioningTransitions_values_nextState_Impl_.NAMES.array[this];
  }
}

