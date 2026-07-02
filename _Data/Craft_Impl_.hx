// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Craft_Impl_ {

  static function get_categoryId(this: other): <none> {
    return this.category;
  }

  static function get_lootLevel(this: other): other {
    return this.lootLevel;
  }

  static function get_unlockType(this: other): Int {
    return this.unlockType;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_outputs(this: other): hl.types.ArrayObj {
    return this.outputs;
  }

  static function get_category(this: other): other {
    if (this.category == null) {
      return null;
    }
    // resolve@551
    return $Data.itemType.resolve(this.category, null, null);
  }

  static function get_note(this: other): <none> {
    return this.note;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function get_inputs(this: other): hl.types.ArrayObj {
    return this.inputs;
  }

  static function get_where(this: other): other {
    // resolve@551
    return $Data.itemTag.resolve(this.where, null, null);
  }

  static function get_index(this: other): Int {
    return this.index;
  }

  static function get_whereId(this: other): <none> {
    return this.where;
  }

  static function get_props(this: other): other {
    return this.props;
  }
}

