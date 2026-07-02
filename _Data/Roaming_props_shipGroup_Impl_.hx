// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Roaming_props_shipGroup_Impl_ {

  static function get_model(this: other): other {
    // resolve@551
    return $Data.shipModel.resolve(this.model, null, null);
  }

  static function get_stanceId(this: other): <none> {
    return this.stance;
  }

  static function get_stance(this: other): other {
    if (this.stance == null) {
      return null;
    }
    // resolve@551
    return $Data.skill.resolve(this.stance, null, null);
  }

  static function get_reaction(this: other): other {
    return this.reaction;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_modelId(this: other): <none> {
    return this.model;
  }

  static function get_count(this: other): other {
    return this.count;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

