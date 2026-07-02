// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_Impl_ {

  static function get_tagId(this: other): <none> {
    return this.tag;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_compatibleBuildings(this: other): hl.types.ArrayObj {
    return this.compatibleBuildings;
  }

  static function get_uxType(this: other): other {
    return this.uxType;
  }

  static function get_tags(this: other): hl.types.ArrayObj {
    return this.tags;
  }

  static function get_mustNotHave(this: other): hl.types.ArrayObj {
    return this.mustNotHave;
  }

  static function get_stationMassInnerRay(this: other): other {
    return this.stationMassInnerRay;
  }

  static function get_stationMassRay(this: other): other {
    return this.stationMassRay;
  }

  static function get_compatibleSkills(this: other): hl.types.ArrayObj {
    return this.compatibleSkills;
  }

  static function get_tag(this: other): other {
    // resolve@551
    return $Data.itemTag.resolve(this.tag, null, null);
  }

  static function get_deleteInstanceId(this: other): <none> {
    return this.deleteInstance;
  }

  static function get_skills(this: other): hl.types.ArrayObj {
    return this.skills;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_craft(this: other): other {
    // resolve@551
    return $Data.craft.resolve(this.craft, null, null);
  }

  static function get_craftId(this: other): <none> {
    return this.craft;
  }

  static function get_refKnowledgeId(this: other): <none> {
    return this.refKnowledge;
  }

  static function get_stationDockingSpeedScale(this: other): other {
    return this.stationDockingSpeedScale;
  }

  static function get_mustHaveAnyOf(this: other): hl.types.ArrayObj {
    return this.mustHaveAnyOf;
  }

  static function get_deleteInstance(this: other): other {
    // resolve@551
    return $Data.instance.resolve(this.deleteInstance, null, null);
  }

  static function get_lootMaterial(this: other): hl.types.ArrayObj {
    return this.lootMaterial;
  }

  static function get_stationSpeedLimit(this: other): other {
    return this.stationSpeedLimit;
  }

  static function get_effects(this: other): hl.types.ArrayObj {
    return this.effects;
  }

  static function get_iconLevel(this: other): other {
    return this.iconLevel;
  }

  static function get_refDesc(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.refDesc, null, null);
  }

  static function get_building(this: other): other {
    return this.building;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_refDescId(this: other): <none> {
    return this.refDesc;
  }

  static function get_refKnowledge(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.refKnowledge, null, null);
  }
}

