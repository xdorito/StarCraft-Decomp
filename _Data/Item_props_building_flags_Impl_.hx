// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_building_flags_Impl_ {
  static var HasRegularUpdate: Int;
  static var PreventDismantle: Int;
  static var DronePathTarget: Int;
  static var RequiresEnergy: Int;
  static var NoFoundation: Int;
  static var CanKeepDeploy: Int;
  static var Connector: Int;
  static var ConnectFromElement: Int;
  static var DismantleFoundation: Int;
  static var GiveTechXP: Int;
  static var AllowBuildOn: Int;
  static var PlaceAtAim: Int;
  static var CorpoAccess: Int;
  static var OpenCloseAnim: Int;
  static var CorpoBuilding: Int;
  static var UniqueInCorpo: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Item_props_building_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_building_flags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Item_props_building_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_building_flags_Impl_.NAMES.array[this];
  }
}

