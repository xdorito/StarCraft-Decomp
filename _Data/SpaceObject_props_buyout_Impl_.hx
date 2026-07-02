// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpaceObject_props_buyout_Impl_ {

  static function get_value(this: other): Float {
    return this.value;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_elementId(this: other): <none> {
    return this.element;
  }

  static function get_item(this: other): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }
}

