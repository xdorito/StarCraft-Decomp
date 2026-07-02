// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$ChannelBase extends hl.Class {

  dynamic function __constructor__() {
    this.volume = 1;
    // alloc_array@333
    // <none>@334
    this.bindedEffects = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.effects = <none>(alloc_array([missing expr], 0));
    this.mute = false;
    this.priority = 0;
  }
}

class hxd.snd.ChannelBase {
  var priority: Float;
  var mute: Bool;
  var effects: hl.types.ArrayObj;
  var bindedEffects: hl.types.ArrayObj;
  var volume: Float;
  var currentFade: other;
  var currentVolume: Float;

  static function __constructor__(_: hxd.snd.ChannelBase) {
    this.volume = 1;
    // alloc_array@333
    // <none>@334
    this.bindedEffects = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.effects = <none>(alloc_array([missing expr], 0));
    this.mute = false;
    this.priority = 0;
  }

  function getEffect(_: hl.Class): hxd.snd.Effect {
    if (this.effects == null) {
      return null;
    }
    while (this.effects.length > 0) {
      if (this.effects.length <= 0) {
        var e = null;
      }
      e = this.effects.array[0];
      0++;
      // check@14
      if (etype.check(e)) {
        e = e;
      }
      e = null;
      if (e != null) {
        return e;
      }
    }
    return null;
  }

  function set_volume(_: Float): Float {
    this.currentFade = null;
    this.volume = v;
    return v;
  }

  function fadeTo(time: Float, onEnd: other, _: Function) {
    if (time == null) {
    }
    this.currentFade = {duration: 1, onEnd: onEnd, start: sys_time(), startVolume: this.volume, targetVolume: volume};
  }

  function updateCurrentVolume(_: Float) {
    if (this.currentFade != null) {
      var f = this.currentFade;
      var dt = now - f.start;
      // set_volume@20314
      if (f.onEnd != null) {
        f.onEnd();
      }
    } else {
      // set_volume@20314
      this.currentFade = f;
    }
    this.currentVolume = this.volume;
  }

  function addEffect(_: hxd.snd.Effect): hxd.snd.Effect {
    if (e == null) {
      // thrown@23
      throw thrown("Can't add null effect")
    }
    // indexOf@75
    if (0 <= this.effects.indexOf(e, null)) {
      // thrown@23
      throw thrown("effect already added on this channel")
    }
    // push@64
    return e;
  }

  function removeEffect(_: hxd.snd.Effect) {
    // remove@74
  }
}

