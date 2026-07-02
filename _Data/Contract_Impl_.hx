// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Contract_Impl_ {

  static function get_items(this: other): hl.types.ArrayObj {
    return this.items;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_level(this: other): Int {
    return this.level;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_client(this: other): other {
    if (this.client == null) {
      return null;
    }
    // resolve@551
    return $Data.faction.resolve(this.client, null, null);
  }

  static function get_duration(this: other): Float {
    return this.duration;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_title(this: other): <none> {
    return this.title;
  }

  static function get_clientId(this: other): <none> {
    return this.client;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function get_npcId(this: other): <none> {
    return this.npc;
  }

  static function get_creditFormula(this: other): Float {
    return this.creditFormula;
  }

  static function get_rewards(this: other): hl.types.ArrayObj {
    return this.rewards;
  }

  static function get_props(this: other): other {
    return this.props;
  }
}

