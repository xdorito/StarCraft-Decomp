// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Mission_steps_props_Impl_ {

  static function get_showCompleted(this: other): other {
    return this.showCompleted;
  }

  static function get_ignoreTarget(this: other): other {
    return this.ignoreTarget;
  }

  static function get_endText(this: other): <none> {
    return this.endText;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_endId(this: other): <none> {
    return this.end;
  }

  static function get_npcId(this: other): <none> {
    return this.npc;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_intercomId(this: other): <none> {
    return this.intercom;
  }

  static function get_showInShipEditor(this: other): other {
    return this.showInShipEditor;
  }

  static function get_lookupItems(this: other): hl.types.ArrayObj {
    return this.lookupItems;
  }

  static function get_subGoal(this: other): other {
    return this.subGoal;
  }
}

