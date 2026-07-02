// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Element_props_flags_Impl_ {
  static var Hidden: Int;
  static var ActionShip: Int;
  static var IsAbstract: Int;
  static var IdOverride: Int;
  static var MustFaceToInteract: Int;
  static var IsShop: Int;
  static var KeepWhenAbandoned: Int;
  static var MustStandToInteract: Int;
  static var IsClientOnly: Int;
  static var Transparent: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Element_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_props_flags_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Element_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_props_flags_Impl_.NAMES.array[this];
  }
}

