// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Custo_group_Impl_ {
  static var SkinNpc: Int;
  static var DecalPack: Int;
  static var Buildings: Int;
  static var Material: Int;
  static var ShipDecorative: Int;
  static var ShipTrail: Int;
  static var SoftShop: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Custo_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Custo_group_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Custo_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Custo_group_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

