// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.Channel extends hxd.snd.ChannelBase {
  var next: hxd.snd.Channel;
  var manager: hxd.snd.Manager;
  var source: hxd.snd.Source;
  var id: Int;
  var sound: hxd.res.Sound;
  var duration: Float;
  var soundGroup: hxd.snd.SoundGroup;
  var channelGroup: hxd.snd.ChannelGroup;
  var position: Float;
  var pause: Bool;
  var loop: Bool;
  var allowVirtual: Bool;
  var audibleVolume: Float;
  var lastStamp: Float;
  var isVirtual: Bool;
  var isLoading: Bool;
  var positionChanged: Bool;
  var queue: hl.types.ArrayObj;
  static var ID: Int;

  dynamic function onEnd() {}

  static function __constructor__(_: hxd.snd.Channel) {
    if (this.onEnd == null) {
      // closure : onEnd@20320
      this.onEnd = this.onEnd;
    }
    // alloc_array@333
    // <none>@334
    this.queue = <none>(alloc_array([missing expr], 0));
    this.positionChanged = false;
    this.isLoading = false;
    this.isVirtual = false;
    this.lastStamp = 0;
    this.audibleVolume = 1;
    this.allowVirtual = true;
    this.loop = false;
    this.pause = false;
    this.position = 0;
    // __constructor__@20319
    __constructor__(this);
    reg11++;
    hxd.snd.$Channel.ID = reg11;
    this.id = hxd.snd.$Channel.ID;
  }

  function set_position(_: Float): Float {
    this.lastStamp = sys_time();
    this.positionChanged = true;
    v = this.duration;
    v = 0;
    this.position = v;
    return v;
  }

  function set_pause(_: Bool): Bool {
    if (!v) {
      this.lastStamp = sys_time();
    }
    this.pause = v;
    return v;
  }

  function updateCurrentVolume(_: Float) {
    if (this.pause) {
      if (this.currentFade != null) {
        var f = this.currentFade;
        this.currentFade = null;
        // updateCurrentVolume@20323
        this.updateCurrentVolume(now);
        this.currentFade = f;
      }
    }
    // updateCurrentVolume@20316
    this.updateCurrentVolume(now);
    // updateCurrentVolume@20316
    this.channelGroup.updateCurrentVolume(now);
    this.currentVolume = this.currentVolume * this.channelGroup.currentVolume * this.soundGroup.volume;
    if (this.manager != null) {
      while (this.channelGroup.effects.length > 0) {
        if (this.channelGroup.effects.length <= 0) {
          var e = null;
        }
        e = this.channelGroup.effects.array[0];
        0++;
        // getVolumeModifier@20380
        this.currentVolume = this.currentVolume * e.getVolumeModifier();
      }
      while (this.effects.length > 0) {
        if (this.effects.length <= 0) {
          e = null;
        }
        e = this.effects.array[0];
        0++;
        // getVolumeModifier@20380
        this.currentVolume = this.currentVolume * e.getVolumeModifier();
      }
    }
  }

  function calcAudibleVolume(_: Float) {
    // updateCurrentVolume@20323
    this.updateCurrentVolume(now);
    this.audibleVolume = this.currentVolume;
    if (this.manager != null) {
      while (this.channelGroup.effects.length > 0) {
        if (this.channelGroup.effects.length <= 0) {
          var e = null;
        }
        e = this.channelGroup.effects.array[0];
        0++;
        // applyAudibleVolumeModifier@20379
        this.audibleVolume = e.applyAudibleVolumeModifier(this.audibleVolume);
      }
      while (this.effects.length > 0) {
        if (this.effects.length <= 0) {
          e = null;
        }
        e = this.effects.array[0];
        0++;
        // applyAudibleVolumeModifier@20379
        this.audibleVolume = e.applyAudibleVolumeModifier(this.audibleVolume);
      }
    }
  }

  function queueSound(_: hxd.res.Sound) {
    // push@64
  }

  function stop() {
    if (this.manager != null) {
      // releaseChannel@20378
      this.manager.releaseChannel(this);
    }
  }

  function isReleased(): Bool {
    if (this.manager == null) {
    }
    return false;
  }
}

class hxd.snd.$Channel extends hl.Class {
  var ID: Int;

  dynamic function __constructor__() {
    if (this.onEnd == null) {
      // closure : onEnd@20320
      this.onEnd = this.onEnd;
    }
    // alloc_array@333
    // <none>@334
    this.queue = <none>(alloc_array([missing expr], 0));
    this.positionChanged = false;
    this.isLoading = false;
    this.isVirtual = false;
    this.lastStamp = 0;
    this.audibleVolume = 1;
    this.allowVirtual = true;
    this.loop = false;
    this.pause = false;
    this.position = 0;
    // __constructor__@20319
    __constructor__(this);
    reg11++;
    hxd.snd.$Channel.ID = reg11;
    this.id = hxd.snd.$Channel.ID;
  }
}

