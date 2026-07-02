// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpaceObject_props_buyout_props_Impl_ {

  static function get_missionId(this: other): <none> {
    return this.mission;
  }

  static function get_mission(this: other): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  static function get_requiredEventId(this: other): <none> {
    return this.requiredEvent;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

