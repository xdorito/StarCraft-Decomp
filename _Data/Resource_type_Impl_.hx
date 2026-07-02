// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_type_Impl_ {
  static var Default: Int;
  static var Gravite: Int;
  static var Node: Int;
  static var Deposit: Int;
  static var Shell: Int;
  static var Geyser: Int;
  static var Pool: Int;
  static var ShipWreck: Int;
  static var ShipWreckPart: Int;
  static var Biological: Int;
  static var BiologicalRoot: Int;
  static var Deco: Int;
  static var Decal: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$Resource_type_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_type_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Resource_type_Impl_.NAMES.length <= this) {
    }
    return _Data.$Resource_type_Impl_.NAMES.array[this];
  }
}

