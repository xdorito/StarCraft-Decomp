// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Element_dialog_props_Impl_ {

  static function get_altTextId(this: other): <none> {
    return this.altText;
  }

  static function get_emote(this: other): <none> {
    return this.emote;
  }

  static function get_pose(this: other): <none> {
    return this.pose;
  }

  static function get_useChoicesId(this: other): <none> {
    return this.useChoices;
  }

  static function get_missionId(this: other): <none> {
    return this.mission;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_mission(this: other): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  static function get_face(this: other): <none> {
    return this.face;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

