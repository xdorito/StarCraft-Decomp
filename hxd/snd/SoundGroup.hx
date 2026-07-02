// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$SoundGroup extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.name = name;
    this.maxAudible = -1;
    this.volume = 1;
    this.mono = false;
  }
}

class hxd.snd.SoundGroup {
  var name: <none>;
  var volume: Float;
  var maxAudible: Int;
  var mono: Bool;
  var numAudible: Int;
  var lastUpdate: Float;

  static function __constructor__(name: hxd.snd.SoundGroup, _: <none>) {
    this.name = name;
    this.maxAudible = -1;
    this.volume = 1;
    this.mono = false;
  }
}

