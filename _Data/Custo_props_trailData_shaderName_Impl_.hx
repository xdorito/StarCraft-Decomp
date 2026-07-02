// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Custo_props_trailData_shaderName_Impl_ {
  static var Trail_Gradient: Int;
  static var ReactorPlasma_Gradient: Int;
  static var SpaceDust_Gradient: Int;
  static var Flames_Color: Int;
  static var Flare_Gradient: Int;
  static var Flare_Gradient_Center: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Custo_props_trailData_shaderName_Impl_.NAMES.length <= this) {
    }
    return _Data.$Custo_props_trailData_shaderName_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Custo_props_trailData_shaderName_Impl_.NAMES.length <= this) {
    }
    return _Data.$Custo_props_trailData_shaderName_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

