// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Contract_props_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_creditFactor(this: other): other {
    return this.creditFactor;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_missions(this: other): hl.types.ArrayObj {
    return this.missions;
  }

  static function get_maxLevel(this: other): other {
    return this.maxLevel;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_maxCompletionsPerCycle(this: other): other {
    return this.maxCompletionsPerCycle;
  }
}

