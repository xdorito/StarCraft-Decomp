// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpaceObject_Impl_ {

  static function get_building(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.building, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_region(this: other): other {
    return this.region;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_ownerId(this: other): <none> {
    return this.owner;
  }

  static function get_buildingId(this: other): <none> {
    return this.building;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function get_owner(this: other): other {
    // resolve@551
    return $Data.faction.resolve(this.owner, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }
}

