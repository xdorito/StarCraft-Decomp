// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpecialProps_props_Impl_ {

  static function get_obj(this: other): other {
    // resolve@551
    return $Data.spaceObject.resolve(this.obj, null, null);
  }

  static function get_roamingId(this: other): <none> {
    return this.roaming;
  }

  static function get_index(this: other): other {
    return this.index;
  }

  static function get_planetId(this: other): <none> {
    return this.planet;
  }

  static function get_system(this: other): other {
    // resolve@551
    return $Data.system.resolve(this.system, null, null);
  }

  static function get_droneAccess(this: other): other {
    return this.droneAccess;
  }

  static function get_planet(this: other): other {
    // resolve@551
    return $Data.planet.resolve(this.planet, null, null);
  }

  static function get_objId(this: other): <none> {
    return this.obj;
  }

  static function get_roaming(this: other): other {
    // resolve@551
    return $Data.roaming.resolve(this.roaming, null, null);
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_size(this: other): other {
    return this.size;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_systemId(this: other): <none> {
    return this.system;
  }
}

