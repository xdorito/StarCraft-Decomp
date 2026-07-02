// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_uxType_Impl_ {
  static var Radar: Int;
  static var Scanner: Int;
  static var MiningTool: Int;
  static var Laser: Int;
  static var MissileLauncher: Int;
  static var Booster: Int;
  static var Thruster: Int;
  static var FluidCollector: Int;
  static var Radiator: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Item_props_uxType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_uxType_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Item_props_uxType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_uxType_Impl_.NAMES.array[this];
  }
}

