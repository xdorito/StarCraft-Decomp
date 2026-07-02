// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.PlanetGen_group_Impl_ {
  static var Params: Int;
  static var Height: Int;
  static var GlobalMask: Int;
  static var Material: Int;
  static var Props: Int;
  static var POI: Int;
  static var Liquid: Int;
  static var PostProcess: Int;
  static var Grass: Int;
  static var Star: Int;
  static var Clouds: Int;
  static var Particles: Int;
  static var BlendingShader: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$PlanetGen_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_group_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$PlanetGen_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$PlanetGen_group_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

