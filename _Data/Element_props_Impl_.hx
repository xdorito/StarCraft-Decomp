// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Element_props_Impl_ {

  static function get_content(this: other): hl.types.ArrayObj {
    return this.content;
  }

  static function get_lootId(this: other): <none> {
    return this.loot;
  }

  static function get_scriptItem(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.scriptItem, null, null);
  }

  static function get_contractsDrawnPerLevel(this: other): other {
    return this.contractsDrawnPerLevel;
  }

  static function get_actionMaxDistance(this: other): other {
    return this.actionMaxDistance;
  }

  static function get_loot(this: other): other {
    // resolve@551
    return $Data.loot.resolve(this.loot, null, null);
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_womanSoundLines(this: other): <none> {
    return this.womanSoundLines;
  }

  static function get_manSoundLines(this: other): <none> {
    return this.manSoundLines;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function get_vars(this: other): Dynamic {
    return this.vars;
  }

  static function get_scriptItemId(this: other): <none> {
    return this.scriptItem;
  }

  static function get_holdType(this: other): other {
    return this.holdType;
  }

  static function get_scriptElementId(this: other): <none> {
    return this.scriptElement;
  }

  static function get_baseElementId(this: other): <none> {
    return this.baseElement;
  }

  static function get_actionId(this: other): <none> {
    return this.action;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_classType(this: other): <none> {
    return this.classType;
  }

  static function get_actionError(this: other): <none> {
    return this.actionError;
  }

  static function get_actionDetails(this: other): <none> {
    return this.actionDetails;
  }

  static function get_hideCycleInfoInContractList(this: other): other {
    return this.hideCycleInfoInContractList;
  }

  static function get_npcNameTag(this: other): <none> {
    return this.npcNameTag;
  }

  static function get_action(this: other): other {
    // resolve@551
    return $Data.icon.resolve(this.action, null, null);
  }

  static function get_job(this: other): <none> {
    return this.job;
  }

  static function get_contractsDrawn(this: other): hl.types.ArrayObj {
    return this.contractsDrawn;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

