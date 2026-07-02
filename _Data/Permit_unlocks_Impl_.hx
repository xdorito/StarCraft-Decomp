// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Permit_unlocks_Impl_ {

  static function get_item(this: other): hl.types.ArrayObj {
    return this.item;
  }

  static function get_mission(this: other): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_attributes(this: other): hl.types.ArrayObj {
    return this.attributes;
  }

  static function get_craft(this: other): hl.types.ArrayObj {
    return this.craft;
  }

  static function get_plantId(this: other): <none> {
    return this.plant;
  }

  static function get_custo(this: other): other {
    // resolve@551
    return $Data.custo.resolve(this.custo, null, null);
  }

  static function get_missionId(this: other): <none> {
    return this.mission;
  }

  static function get_plant(this: other): other {
    // resolve@551
    return $Data.farm.resolve(this.plant, null, null);
  }

  static function get_custoId(this: other): <none> {
    return this.custo;
  }
}

