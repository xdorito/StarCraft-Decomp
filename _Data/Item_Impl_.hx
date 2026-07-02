// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_Impl_ {

  static function get_storage(this: other): Float {
    return this.storage;
  }

  static function get_visual(this: other): other {
    return this.visual;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function get_lootLevel(this: other): other {
    return this.lootLevel;
  }

  static function get_desc(this: other): <none> {
    return this.desc;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_price(this: other): other {
    return this.price;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_typeId(this: other): <none> {
    return this.type;
  }

  static function get_type(this: other): other {
    if (this.type == null) {
      return null;
    }
    // resolve@551
    return $Data.itemType.resolve(this.type, null, null);
  }

  static function get_color(this: other): other {
    return this.color;
  }

  static function get_icon(this: other): other {
    return this.icon;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_artToDo(this: other): Bool {
    return this.artToDo;
  }

  static function get_attributes(this: other): hl.types.ArrayObj {
    return this.attributes;
  }

  static function get_props(this: other): other {
    return this.props;
  }
}

