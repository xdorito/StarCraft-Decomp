// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Instance_props_soundTheme_Impl_ {
  static var StationDock: Int;
  static var Laboratory: Int;
  static var Station_Transition: Int;
  static var Shipyard: Int;
  static var DockTerminus: Int;
  static var DockJustice: Int;
  static var DockThreshold: Int;
  static var DockHorizon: Int;
  static var DockCairn: Int;
  static var MarketplaceTerminus: Int;
  static var MarketplaceHorizon: Int;
  static var MiningBureau: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$Instance_props_soundTheme_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_props_soundTheme_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Instance_props_soundTheme_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_props_soundTheme_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

