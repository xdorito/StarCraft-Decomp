// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Mission_values_Impl_ {

  static function get_permit(this: other): other {
    // resolve@551
    return $Data.permit.resolve(this.permit, null, null);
  }

  static function get_loot(this: other): other {
    // resolve@551
    return $Data.loot.resolve(this.loot, null, null);
  }

  static function get_reward(this: other): other {
    return this.reward;
  }

  static function get_rewardCustoId(this: other): <none> {
    return this.rewardCusto;
  }

  static function get_count(this: other): other {
    return this.count;
  }

  static function get_rewardAttr(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.rewardAttr, null, null);
  }

  static function get_resource(this: other): other {
    // resolve@551
    return $Data.resource.resolve(this.resource, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_targetId(this: other): <none> {
    return this.target;
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }

  static function get_rewardNXT(this: other): other {
    return this.rewardNXT;
  }

  static function get_permitId(this: other): <none> {
    return this.permit;
  }

  static function get_systemId(this: other): <none> {
    return this.system;
  }

  static function get_rewardXP(this: other): other {
    return this.rewardXP;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_lootId(this: other): <none> {
    return this.loot;
  }

  static function get_phReward(this: other): <none> {
    return this.phReward;
  }

  static function get_rewardAttrId(this: other): <none> {
    return this.rewardAttr;
  }

  static function get_targetObj(this: other): other {
    // resolve@551
    return $Data.spaceObject.resolve(this.targetObj, null, null);
  }

  static function get_target(this: other): other {
    // resolve@551
    return $Data.planet.resolve(this.target, null, null);
  }

  static function get_item2Id(this: other): <none> {
    return this.item2;
  }

  static function get_system(this: other): other {
    // resolve@551
    return $Data.system.resolve(this.system, null, null);
  }

  static function get_resourceId(this: other): <none> {
    return this.resource;
  }

  static function get_poiIndex(this: other): other {
    return this.poiIndex;
  }

  static function get_item(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function get_count2(this: other): other {
    return this.count2;
  }

  static function get_item2(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.item2, null, null);
  }

  static function get_targetObjId(this: other): <none> {
    return this.targetObj;
  }

  static function get_vars(this: other): Dynamic {
    return this.vars;
  }

  static function get_rewardCusto(this: other): other {
    // resolve@551
    return $Data.custo.resolve(this.rewardCusto, null, null);
  }
}

