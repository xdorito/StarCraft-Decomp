// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit._CssParser.PseudoClass_Impl_ {
  static var None: Int;
  static var Hover: Int;
  static var FirstChild: Int;
  static var LastChild: Int;
  static var Odd: Int;
  static var Even: Int;
  static var Active: Int;
  static var Disabled: Int;
  static var Focus: Int;
  static var NotImportant: Int;
  static var NeedChildren: Int;

  static function _hx_new(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function has(this: Int, c: Int): Bool {
    if (this && c != 0) {
    }
    return false;
  }

  static function or(this: Int, v: Int): Int {
    return this || v;
  }
}

