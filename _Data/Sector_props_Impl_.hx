// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sector_props_Impl_ {

  static function get_enterMissionId(this: other): <none> {
    return this.enterMission;
  }

  static function get_maxLootLevel(this: other): other {
    return this.maxLootLevel;
  }

  static function get_outlineColor(this: other): other {
    return this.outlineColor;
  }

  static function get_resourceRegenTimeMultiplier(this: other): other {
    return this.resourceRegenTimeMultiplier;
  }

  static function get_enterMission(this: other): other {
    // resolve@551
    return $Data.mission.resolve(this.enterMission, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_genLevel(this: other): Int {
    return this.genLevel;
  }

  static function get_lootMaterial(this: other): hl.types.ArrayObj {
    return this.lootMaterial;
  }

  static function get_requirements(this: other): hl.types.ArrayObj {
    return this.requirements;
  }
}

