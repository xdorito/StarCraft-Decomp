// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Attribute_props_flags_Impl_ {
  static var Hidden: Int;
  static var DisplayInt: Int;
  static var DisplayBonus: Int;
  static var DisplayNegative: Int;
  static var DisplayMultiplicative: Int;
  static var DisplayFlag: Int;
  static var DisplayAverage: Int;
  static var DisplayMoreIsBad: Int;
  static var NoValueDisplay: Int;
  static var HideWhenZero: Int;
  static var AggregateByMax: Int;
  static var AggregateByPriority: Int;
  static var IsPercent: Int;
  static var IsPowerContributor: Int;
  static var DisplayBase100: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$Attribute_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Attribute_props_flags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Attribute_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Attribute_props_flags_Impl_.NAMES.array[this];
  }
}

