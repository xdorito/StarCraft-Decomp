// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Element_dialog_props_flags_Impl_ {
  static var NoLeave: Int;
  static var AdminOnly: Int;
  static var ForceLeave: Int;
  static var IsIntercom: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Element_dialog_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_dialog_props_flags_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Element_dialog_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_dialog_props_flags_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

