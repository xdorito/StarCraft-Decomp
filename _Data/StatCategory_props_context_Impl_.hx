// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.StatCategory_props_context_Impl_ {
  static var ShipView: Int;
  static var ShipEditor: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$StatCategory_props_context_Impl_.NAMES.length <= this) {
    }
    return _Data.$StatCategory_props_context_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$StatCategory_props_context_Impl_.NAMES.length <= this) {
    }
    return _Data.$StatCategory_props_context_Impl_.NAMES.array[this];
  }
}

