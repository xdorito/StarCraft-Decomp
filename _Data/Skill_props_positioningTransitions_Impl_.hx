// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Skill_props_positioningTransitions_Impl_ {

  static function get_values(this: other): hl.types.ArrayObj {
    return this.values;
  }

  static function get_currentState(this: other): Int {
    return this.currentState;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_onlyIfTargeting(this: other): other {
    return this.onlyIfTargeting;
  }
}

