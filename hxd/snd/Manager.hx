// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$Buffer extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.end = 0;
    this.handle = driver.createBuffer();
    this.refs = 0;
    this.lastStop = sys_time();
  }
}

class hxd.snd.$Source extends hl.Class {
  var ID: Int;

  dynamic function __constructor__(_: other) {
    this.start = 0;
    this.playing = false;
    this.volume = -1;
    reg6++;
    hxd.snd.$Source.ID = reg6;
    this.id = hxd.snd.$Source.ID;
    this.handle = driver.createSource();
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
  }
}

class hxd.snd.$Manager extends hl.Class {
  var STREAM_DURATION: Float;
  var STREAM_BUFFER_SAMPLE_COUNT: Int;
  var BUFFER_QUEUE_LENGTH: Int;
  var MAX_SOURCES: Int;
  var SOUND_BUFFER_CACHE_SIZE: Int;
  var VIRTUAL_VOLUME_THRESHOLD: Float;
  var BUFFER_STREAM_SPLIT: Int;
  var instance: hxd.snd.Manager;

  dynamic function __constructor__() {
    this.suspended = false;
    this.timeOffset = 0;
    try {
      if (new hxd.snd.openal.Driver@31212() == null) {
      } else {
        if (new hxd.snd.openal.Driver@31212(). == null) {
          new hxd.snd.openal.Driver@31212(). = new hxd.snd.openal.Driver@31212();
        }
      }
      this.driver = new hxd.snd.openal.Driver@31212();
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), $String)) {
      this.driver = null;
    } else {
      throw [missing expr]
    }
    this.masterVolume = 1;
    if (this.driver == null) {
    }
    this.hasMasterVolume = this.driver.hasFeature([unknown enum variant]);
    this.masterSoundGroup = new hxd.snd.SoundGroup@4168("master");
    this.masterChannelGroup = new hxd.snd.ChannelGroup@4171("master");
    this.listener = new hxd.snd.Listener@4172();
    this.soundBufferMap = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.soundBufferKeys = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.freeStreamBuffers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.effectGC = <none>(alloc_array([missing expr], 0));
    this.soundBufferCount = 0;
    if (this.driver != null) {
      // alloc_array@333
      // <none>@334
      this.sources = <none>(alloc_array([missing expr], 0));
      var i = 0;
      while (hxd.snd.$Manager.MAX_SOURCES > i) {
        i++;
        // push@64
      }
    }
    // alloc@350
    this.cachedBytes = alloc(24);
    // alloc@350
    this.resampleBytes = alloc(hxd.snd.$Manager.STREAM_BUFFER_SAMPLE_COUNT * 2);
  }

  dynamic function get(): hxd.snd.Manager {
    if (hxd.snd.$Manager.instance == null) {
      hxd.snd.$Manager.instance = new hxd.snd.Manager@4167();
      // closure : update@20365
      // add@16267
      hxd.snd.$Manager.instance.updateEvent = add(hxd.snd.$Manager.instance.update, null);
      hxd.snd.$Manager.instance.updateEvent.isBlocking = false;
    }
    return hxd.snd.$Manager.instance;
  }

  dynamic function regEffect(e: hxd.snd.Effect): hxd.snd.Effect {
    var l = list;
    while (l != null) {
      if (l == e) {
        return l;
      }
      l = l.next;
    }
    e.next = l;
    return e;
  }
}

// <failed to decompile class hxd.snd.Manager>

class hxd.snd.Source {
  var id: Int;
  var handle: hxd.snd.openal.SourceHandle;
  var channel: hxd.snd.Channel;
  var buffers: hl.types.ArrayObj;
  var volume: Float;
  var playing: Bool;
  var start: Int;
  var streamSound: hxd.res.Sound;
  var streamBuffer: haxe.io.Bytes;
  var streamStart: Int;
  var streamPos: Int;
  static var ID: Int;

  static function __constructor__(driver: hxd.snd.Source, _: other) {
    this.start = 0;
    this.playing = false;
    this.volume = -1;
    reg6++;
    hxd.snd.$Source.ID = reg6;
    this.id = hxd.snd.$Source.ID;
    this.handle = driver.createSource();
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
  }

  function dispose() {}
}

class hxd.snd.Buffer {
  var handle: hxd.snd.openal.BufferHandle;
  var sound: hxd.res.Sound;
  var isEnd: Bool;
  var isStream: Bool;
  var refs: Int;
  var lastStop: Float;
  var start: Int;
  var end: Int;
  var samples: Int;
  var sampleRate: Int;

  static function __constructor__(driver: hxd.snd.Buffer, _: other) {
    this.end = 0;
    this.handle = driver.createBuffer();
    this.refs = 0;
    this.lastStop = sys_time();
  }

  function dispose() {}
}

static function <none>(_: other) {
  // fillSoundBuffer@20374
  reg0.3.fillSoundBuffer(reg0.2, reg0.0, reg0.1);
}

