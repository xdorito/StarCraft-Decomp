// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_mustHaveAnyOf_Impl_ {

  static function get_lessThan(this: other): other {
    return this.lessThan;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_skill(this: other): other {
    // resolve@551
    return $Data.skill.resolve(this.skill, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_attribute(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  static function get_skillId(this: other): <none> {
    return this.skill;
  }

  static function get_attributeId(this: other): <none> {
    return this.attribute;
  }
}

