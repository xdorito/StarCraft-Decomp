// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_compatibleSkills_Impl_ {

  static function get_attributes(this: other): hl.types.ArrayObj {
    return this.attributes;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_skillId(this: other): <none> {
    return this.skill;
  }

  static function get_skill(this: other): other {
    if (this.skill == null) {
      return null;
    }
    // resolve@551
    return $Data.skill.resolve(this.skill, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }
}

