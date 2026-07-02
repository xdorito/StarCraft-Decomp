// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Farm_props_bioTag_Impl_ {
  static var Invasive: Int;
  static var Reclusive: Int;
  static var Putrescent: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$Farm_props_bioTag_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_props_bioTag_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Farm_props_bioTag_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_props_bioTag_Impl_.NAMES.array[this];
  }
}

