// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpaceObject_region_Impl_ {

  static function get_patrolType(this: other): other {
    return this.patrolType;
  }

  static function get_roamings(this: other): hl.types.ArrayObj {
    return this.roamings;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_orbitalRange(this: other): other {
    return this.orbitalRange;
  }

  static function get_range(this: other): other {
    return this.range;
  }
}

