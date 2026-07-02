// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpaceObject_props_floors_Impl_ {

  static function get_props(this: other): other {
    return this.props;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_instance(this: other): other {
    if (this.instance == null) {
      return null;
    }
    // resolve@551
    return $Data.instance.resolve(this.instance, null, null);
  }

  static function get_instanceId(this: other): <none> {
    return this.instance;
  }
}

