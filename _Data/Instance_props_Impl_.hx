// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Instance_props_Impl_ {

  static function get_finishedInstance(this: other): other {
    // resolve@551
    return $Data.instance.resolve(this.finishedInstance, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_autoMissionId(this: other): <none> {
    return this.autoMission;
  }

  static function get_finishedInstanceId(this: other): <none> {
    return this.finishedInstance;
  }

  static function get_musicThemeId(this: other): <none> {
    return this.musicTheme;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_soundTheme(this: other): other {
    return this.soundTheme;
  }

  static function get_entrance(this: other): <none> {
    return this.entrance;
  }

  static function get_prefab(this: other): <none> {
    return this.prefab;
  }

  static function get_musicTheme(this: other): other {
    // resolve@551
    return $Data.sound.resolve(this.musicTheme, null, null);
  }

  static function get_ambiance(this: other): <none> {
    return this.ambiance;
  }

  static function get_autoMission(this: other): other {
    // resolve@551
    return $Data.mission.resolve(this.autoMission, null, null);
  }
}

