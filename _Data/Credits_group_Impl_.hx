// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Credits_group_Impl_ {
  static var Root: Int;
  static var Shiro: Int;
  static var Sections: Int;
  static var Localization: Int;
  static var Light_Fader: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Credits_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Credits_group_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Credits_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Credits_group_Impl_.NAMES.array[this];
  }
}

