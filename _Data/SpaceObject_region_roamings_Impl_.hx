// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpaceObject_region_roamings_Impl_ {

  static function get_roamingId(this: other): <none> {
    return this.roaming;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_count(this: other): Int {
    return this.count;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_roaming(this: other): other {
    if (this.roaming == null) {
      return null;
    }
    // resolve@551
    return $Data.roaming.resolve(this.roaming, null, null);
  }
}

