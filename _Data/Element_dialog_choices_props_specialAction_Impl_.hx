// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Element_dialog_choices_props_specialAction_Impl_ {
  static var StartMission: Int;
  static var CompleteMission: Int;
  static var EventMission: Int;
  static var RepairShip: Int;
  static var RefillFTL: Int;
  static var PayTowing: Int;
  static var RestoreShipDebt: Int;
  static var CostGain: Int;
  static var UpgradeStorage: Int;
  static var FillFTLBottles: Int;
  static var SetShipReturnSpot: Int;
  static var LocateInstance: Int;
  static var LocateAbandonedBase: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toString(this: Int): <none> {
    if (_Data.$Element_dialog_choices_props_specialAction_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_dialog_choices_props_specialAction_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Element_dialog_choices_props_specialAction_Impl_.NAMES.length <= this) {
    }
    return _Data.$Element_dialog_choices_props_specialAction_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

