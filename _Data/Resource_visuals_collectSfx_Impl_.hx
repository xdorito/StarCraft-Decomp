// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_visuals_collectSfx_Impl_ {
  static var Default: Int;
  static var Mineral: Int;
  static var Vegetal: Int;
  static var Shipwreck: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toString(this: Int): <none> {
    if (_Data.$Resource_visuals_collectSfx_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_visuals_collectSfx_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Resource_visuals_collectSfx_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_visuals_collectSfx_Impl_.NAMES.array[this];
  }
}

