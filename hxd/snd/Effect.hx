// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$Effect extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.refs = 0;
    this.priority = 0;
    this.retainTime = 0;
    this.lastStamp = 0;
    var managerDriver = get().driver;
    if (managerDriver != null) {
      this.driver = managerDriver.getEffectDriver(type);
    }
  }
}

class hxd.snd.Effect {
  var next: hxd.snd.Effect;
  var refs: Int;
  var retainTime: Float;
  var lastStamp: Float;
  var driver: hxd.snd.EffectDriver;
  var priority: Int;

  static function __constructor__(type: hxd.snd.Effect, _: <none>) {
    this.refs = 0;
    this.priority = 0;
    this.retainTime = 0;
    this.lastStamp = 0;
    var managerDriver = get().driver;
    if (managerDriver != null) {
      this.driver = managerDriver.getEffectDriver(type);
    }
  }

  function applyAudibleVolumeModifier(_: Float): Float {
    return v;
  }

  function getVolumeModifier(): Float {
    return 1;
  }
}

