// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Skill_props_flags_Impl_ {
  static var ShipService: Int;
  static var Stackable: Int;
  static var Hidden: Int;
  static var Admin: Int;
  static var HoldToActivate: Int;
  static var Toggle: Int;
  static var AutoExecute: Int;
  static var AutoClose: Int;
  static var DontEquipTool: Int;
  static var CombatStance: Int;
  static var HideCompatibleItem: Int;
  static var NoOverweight: Int;
  static var NoCancelWhenNoPower: Int;
  static var CanCancelWhileInProgress: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Skill_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_flags_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Skill_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Skill_props_flags_Impl_.NAMES.array[this];
  }
}

