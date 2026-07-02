// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Skill_props_Impl_ {

  static function get_action(this: other): <none> {
    return this.action;
  }

  static function get_tags(this: other): hl.types.ArrayObj {
    return this.tags;
  }

  static function get_positioningTransitions(this: other): hl.types.ArrayObj {
    return this.positioningTransitions;
  }

  static function get_affinity(this: other): other {
    // resolve@551
    return $Data.affinity.resolve(this.affinity, null, null);
  }

  static function get_attachmentTypeText(this: other): <none> {
    return this.attachmentTypeText;
  }

  static function get_displayAttributes(this: other): hl.types.ArrayObj {
    return this.displayAttributes;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_affinityId(this: other): <none> {
    return this.affinity;
  }

  static function get_allowedLocations(this: other): other {
    return this.allowedLocations;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_isCombatSkill(this: other): other {
    return this.isCombatSkill;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_tag(this: other): other {
    // resolve@551
    return $Data.itemTag.resolve(this.tag, null, null);
  }

  static function get_context(this: other): other {
    return this.context;
  }

  static function get_tagId(this: other): <none> {
    return this.tag;
  }
}

