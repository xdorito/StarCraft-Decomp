// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Affinity_values_state_Impl_ {
  static var LongRangeFront: Int;
  static var LongRangeFlank: Int;
  static var LongRangeBack: Int;
  static var ShortRangeFront: Int;
  static var ShortRangeFlank: Int;
  static var ShortRangeBack: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toString(this: Int): <none> {
    if (_Data.$Affinity_values_state_Impl_.NAMES.length <= this) {
    }
    return _Data.$Affinity_values_state_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Affinity_values_state_Impl_.NAMES.length <= this) {
    }
    return _Data.$Affinity_values_state_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

