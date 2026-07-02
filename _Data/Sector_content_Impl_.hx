// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sector_content_Impl_ {

  static function get_system(this: other): other {
    // resolve@551
    return $Data.system.resolve(this.system, null, null);
  }

  static function get_instance(this: other): other {
    // resolve@551
    return $Data.instance.resolve(this.instance, null, null);
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_planetId(this: other): <none> {
    return this.planet;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_planet(this: other): other {
    // resolve@551
    return $Data.planet.resolve(this.planet, null, null);
  }

  static function get_object(this: other): other {
    // resolve@551
    return $Data.spaceObject.resolve(this.object, null, null);
  }

  static function get_instanceId(this: other): <none> {
    return this.instance;
  }

  static function get_objectId(this: other): <none> {
    return this.object;
  }

  static function get_systemId(this: other): <none> {
    return this.system;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

