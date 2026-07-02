// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.MiningBureau_Impl_ {

  static function get_resourceId(this: other): <none> {
    return this.resource;
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_item(this: other): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_index(this: other): Int {
    return this.index;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_level(this: other): Int {
    return this.level;
  }

  static function get_resource(this: other): other {
    if (this.resource == null) {
      return null;
    }
    // resolve@551
    return $Data.resource.resolve(this.resource, null, null);
  }
}

