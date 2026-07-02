// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Roaming_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_faction(this: other): other {
    if (this.faction == null) {
      return null;
    }
    // resolve@551
    return $Data.faction.resolve(this.faction, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_factionId(this: other): <none> {
    return this.faction;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function get_attributes(this: other): hl.types.ArrayObj {
    return this.attributes;
  }

  static function get_props(this: other): other {
    return this.props;
  }
}

