// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Custo_Impl_ {

  static function toDef(this: other): other {
    return this;
  }

  static function get_itemType(this: other): other {
    // resolve@551
    return $Data.itemType.resolve(this.itemType, null, null);
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function get_item(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }

  static function get_group(this: other): Int {
    return this.group;
  }

  static function get_content(this: other): hl.types.ArrayObj {
    return this.content;
  }

  static function get_desc(this: other): <none> {
    return this.desc;
  }

  static function get_itemTypeId(this: other): <none> {
    return this.itemType;
  }

  static function get_prefab(this: other): <none> {
    return this.prefab;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_decals(this: other): hl.types.ArrayObj {
    return this.decals;
  }
}

