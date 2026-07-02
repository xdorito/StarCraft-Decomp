// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Contract_props_missions_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_missionId(this: other): <none> {
    return this.mission;
  }

  static function get_mission(this: other): other {
    if (this.mission == null) {
      return null;
    }
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }
}

