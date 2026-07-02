// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Element_dialog_choices_props_Impl_ {

  static function get_isHighlight(this: other): other {
    return this.isHighlight;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_eventRepeat(this: other): other {
    return this.eventRepeat;
  }

  static function get_missionId(this: other): <none> {
    return this.mission;
  }

  static function get_mission(this: other): other {
    // resolve@551
    return $Data.mission.resolve(this.mission, null, null);
  }

  static function get_cost(this: other): hl.types.ArrayObj {
    return this.cost;
  }

  static function get_eventId(this: other): <none> {
    return this.event;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_subText(this: other): <none> {
    return this.subText;
  }

  static function get_gain(this: other): hl.types.ArrayObj {
    return this.gain;
  }

  static function get_isWarning(this: other): other {
    return this.isWarning;
  }

  static function get_specialAction(this: other): other {
    return this.specialAction;
  }

  static function get_isDanger(this: other): other {
    return this.isDanger;
  }

  static function get_confirmText(this: other): <none> {
    return this.confirmText;
  }
}

