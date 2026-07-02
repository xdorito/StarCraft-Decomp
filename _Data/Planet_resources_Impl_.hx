// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Planet_resources_Impl_ {

  static function get_group(this: other): other {
    if (this.group == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.group, null, null);
  }

  static function get_poiIndex(this: other): other {
    return this.poiIndex;
  }

  static function get_resource(this: other): other {
    // resolve@551
    return $Data.resGroup.resolve(this.resource, null, null);
  }

  static function get_resourceId(this: other): <none> {
    return this.resource;
  }

  static function get_groupId(this: other): <none> {
    return this.group;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }
}

