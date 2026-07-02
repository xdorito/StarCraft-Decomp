// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.PlanetGen_files_kind_Impl_ {
  static var Default: Int;
  static var Gradient: Int;
  static var Flat: Int;
  static var Eroded: Int;
  static var Slope: Int;
  static var Grass: Int;
  static var LiquidProps: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$PlanetGen_files_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_files_kind_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$PlanetGen_files_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_files_kind_Impl_.NAMES.array[this];
  }
}

