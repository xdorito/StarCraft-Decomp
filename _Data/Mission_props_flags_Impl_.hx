// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Mission_props_flags_Impl_ {
  static var ManualPin: Int;
  static var Tuto: Int;
  static var SkipNotifyEnd: Int;
  static var IsMainQuest: Int;
  static var IsSideQuest: Int;
  static var DoNotListAsCompleted: Int;
  static var CanBeFailedWithReqs: Int;
  static var DisableOffline: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Mission_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Mission_props_flags_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Mission_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Mission_props_flags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

