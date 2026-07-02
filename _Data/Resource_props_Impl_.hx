// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_props_Impl_ {

  static function get_depositItem(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.depositItem, null, null);
  }

  static function get_gainAttribute(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.gainAttribute, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_heat(this: other): other {
    return this.heat;
  }

  static function get_itemTypeId(this: other): <none> {
    return this.itemType;
  }

  static function get_persistance(this: other): other {
    return this.persistance;
  }

  static function get_groundType(this: other): <none> {
    return this.groundType;
  }

  static function get_detectMission(this: other): other {
    // resolve@551
    return $Data.mission.resolve(this.detectMission, null, null);
  }

  static function get_rangeScale(this: other): other {
    return this.rangeScale;
  }

  static function get_radar(this: other): other {
    return this.radar;
  }

  static function get_geyser(this: other): other {
    return this.geyser;
  }

  static function get_linkedResourceId(this: other): <none> {
    return this.linkedResource;
  }

  static function get_maxRadioactivity(this: other): other {
    return this.maxRadioactivity;
  }

  static function get_depositItemId(this: other): <none> {
    return this.depositItem;
  }

  static function get_scanRangeSize(this: other): other {
    return this.scanRangeSize;
  }

  static function get_loot(this: other): hl.types.ArrayObj {
    return this.loot;
  }

  static function get_detectMissionId(this: other): <none> {
    return this.detectMission;
  }

  static function get_category(this: other): other {
    // resolve@551
    return $Data.resource.resolve(this.category, null, null);
  }

  static function get_gainAttributeId(this: other): <none> {
    return this.gainAttribute;
  }

  static function get_itemType(this: other): other {
    // resolve@551
    return $Data.itemType.resolve(this.itemType, null, null);
  }

  static function get_gainAttributeValue(this: other): other {
    return this.gainAttributeValue;
  }

  static function get_categoryId(this: other): <none> {
    return this.category;
  }

  static function get_resGroupSpawnId(this: other): <none> {
    return this.resGroupSpawn;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_linkedResource(this: other): other {
    // resolve@551
    return $Data.resource.resolve(this.linkedResource, null, null);
  }

  static function get_resGroupSpawn(this: other): other {
    // resolve@551
    return $Data.resGroup.resolve(this.resGroupSpawn, null, null);
  }
}

