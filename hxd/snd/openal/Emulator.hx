// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.openal.$Buffer extends hl.Class {
  var ID: Int;
  var all: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.samples = 0;
    this.frequency = 1;
    hxd.snd.openal.$Buffer.ID++;
    hxd.snd.openal.$Buffer.ID = hxd.snd.openal.$Buffer.ID;
    this.id = hxd.snd.openal.$Buffer.ID;
    // set@2579
    hxd.snd.openal.$Buffer.all.set(this.id, this);
  }

  dynamic function ofInt(): hxd.snd.openal.Buffer {
    // get@2580
    return hxd.snd.openal.$Buffer.all.get(i);
  }
}

class hxd.snd.openal.Buffer {
  var id: Int;
  var data: hl.types.ArrayBytes_Float;
  var frequency: Int;
  var samples: Int;
  static var ID: Int;
  static var all: haxe.ds.IntMap;

  static function __constructor__(_: hxd.snd.openal.Buffer) {
    this.samples = 0;
    this.frequency = 1;
    hxd.snd.openal.$Buffer.ID++;
    hxd.snd.openal.$Buffer.ID = hxd.snd.openal.$Buffer.ID;
    this.id = hxd.snd.openal.$Buffer.ID;
    // set@2579
    hxd.snd.openal.$Buffer.all.set(this.id, this);
  }

  static function ofInt(i: Int): hxd.snd.openal.Buffer {
    // get@2580
    return hxd.snd.openal.$Buffer.all.get(i);
  }

  function dispose() {
    this.data = null;
    // remove@2582
    this.id = 0;
  }

  function alloc(_: Int): hl.types.ArrayBytes_Float {
    if (this.data != null) {
    }
    if (this.data.length != size) {
      // alloc_bytes@14396
      // allocF64@57
      if (size > 0) {
        if (allocF64(alloc_bytes(0), 0).length <= size - 1) {
          // __expand@196
          allocF64(alloc_bytes(0), 0).__expand(size - 1);
        }
        allocF64(alloc_bytes(0), 0).bytes[size - 1 << 3] = null;
      }
      this.data = allocF64(alloc_bytes(0), 0);
    }
    return this.data;
  }

  function toInt(): Int {
    return this.id;
  }
}

class hxd.snd.openal.$Source extends hl.Class {
  var STOP_DELAY: Int;
  var CHANNEL_BUFSIZE: Int;
  var ID: Int;
  var all: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.volume = 1;
    this.loop = false;
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    this.currentSample = 0;
    this.playedTime = 0;
    hxd.snd.openal.$Source.ID++;
    hxd.snd.openal.$Source.ID = hxd.snd.openal.$Source.ID;
    this.id = hxd.snd.openal.$Source.ID;
    // set@2579
    hxd.snd.openal.$Source.all.set(this.id, this);
  }

  dynamic function ofInt(): hxd.snd.openal.Source {
    // get@2580
    return hxd.snd.openal.$Source.all.get(i);
  }
}

class hxd.snd.openal.Source {
  var id: Int;
  var chan: hxd.snd.NativeChannel;
  var playedTime: Float;
  var currentSample: Int;
  var buffers: hl.types.ArrayObj;
  var loop: Bool;
  var volume: Float;
  var duration: Float;
  var frequency: Int;
  static var STOP_DELAY: Int;
  static var CHANNEL_BUFSIZE: Int;
  static var ID: Int;
  static var all: haxe.ds.IntMap;

  static function __constructor__(_: hxd.snd.openal.Source) {
    this.volume = 1;
    this.loop = false;
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
    this.currentSample = 0;
    this.playedTime = 0;
    hxd.snd.openal.$Source.ID++;
    hxd.snd.openal.$Source.ID = hxd.snd.openal.$Source.ID;
    this.id = hxd.snd.openal.$Source.ID;
    // set@2579
    hxd.snd.openal.$Source.all.set(this.id, this);
  }

  static function ofInt(i: Int): hxd.snd.openal.Source {
    // get@2580
    return hxd.snd.openal.$Source.all.get(i);
  }

  function updateDuration() {
    if (this.buffers.length == 0) {
    } else {
      if (this.buffers.length <= 0) {
      }
    }
    this.frequency = this.buffers.array[0].frequency;
    this.duration = 0;
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      this.duration = this.duration + b.samples / b.frequency;
    }
  }

  function get_playing(): Bool {
    if (this.chan != null) {
    }
    return false;
  }

  function play() {
    if (this.chan == null) {
      this.playedTime = sys_time() - this.currentSample / this.frequency;
      this.chan = new hxd.snd.openal._Emulator.Channel@31269(this, hxd.snd.openal.$Source.CHANNEL_BUFSIZE);
    }
  }

  function stop(_: other) {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    if (this.chan != null) {
      // stop@20349
      this.chan.stop();
      this.chan = null;
    }
  }

  function dispose() {
    // stop@20345
    this.stop(null);
    // remove@2582
    this.id = 0;
  }

  function toInt(): Int {
    return this.id;
  }
}

class hxd.snd.openal.$Device extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.snd.openal.$Context extends hl.Class {

  dynamic function __constructor__(_: hxd.snd.openal.Device) {
    this.device = d;
  }
}

class hxd.snd.openal._Emulator.$Channel extends hl.Class {
  var FADE_START: Int;

  dynamic function __constructor__(samples: hxd.snd.openal.Source, _: Int) {
    this.startup = 0;
    this.source = source;
    // __constructor__@20350
    __constructor__(this, samples);
  }
}

class hxd.snd.openal.$Emulator extends hl.Class {
  var CACHED_FREQ: other;
  var FORMAT_MONOF32: Int;
  var FORMAT_STEREOF32: Int;
  var NONE: Int;
  var FALSE: Int;
  var TRUE: Int;
  var SOURCE_RELATIVE: Int;
  var CONE_INNER_ANGLE: Int;
  var CONE_OUTER_ANGLE: Int;
  var PITCH: Int;
  var POSITION: Int;
  var DIRECTION: Int;
  var VELOCITY: Int;
  var LOOPING: Int;
  var BUFFER: Int;
  var GAIN: Int;
  var MIN_GAIN: Int;
  var MAX_GAIN: Int;
  var ORIENTATION: Int;
  var SOURCE_STATE: Int;
  var INITIAL: Int;
  var PLAYING: Int;
  var PAUSED: Int;
  var STOPPED: Int;
  var BUFFERS_QUEUED: Int;
  var BUFFERS_PROCESSED: Int;
  var REFERENCE_DISTANCE: Int;
  var ROLLOFF_FACTOR: Int;
  var CONE_OUTER_GAIN: Int;
  var MAX_DISTANCE: Int;
  var SEC_OFFSET: Int;
  var SAMPLE_OFFSET: Int;
  var BYTE_OFFSET: Int;
  var SOURCE_TYPE: Int;
  var STATIC: Int;
  var STREAMING: Int;
  var UNDETERMINED: Int;
  var FORMAT_MONO8: Int;
  var FORMAT_MONO16: Int;
  var FORMAT_STEREO8: Int;
  var FORMAT_STEREO16: Int;
  var FREQUENCY: Int;
  var BITS: Int;
  var CHANNELS: Int;
  var SIZE: Int;
  var UNUSED: Int;
  var PENDING: Int;
  var PROCESSED: Int;
  var NO_ERROR: Int;
  var INVALID_NAME: Int;
  var INVALID_ENUM: Int;
  var INVALID_VALUE: Int;
  var INVALID_OPERATION: Int;
  var OUT_OF_MEMORY: Int;
  var VENDOR: Int;
  var VERSION: Int;
  var RENDERER: Int;
  var EXTENSIONS: Int;
  var DOPPLER_FACTOR: Int;
  var DOPPLER_VELOCITY: Int;
  var SPEED_OF_SOUND: Int;
  var DISTANCE_MODEL: Int;
  var INVERSE_DISTANCE: Int;
  var INVERSE_DISTANCE_CLAMPED: Int;
  var LINEAR_DISTANCE: Int;
  var LINEAR_DISTANCE_CLAMPED: Int;
  var EXPONENT_DISTANCE: Int;
  var EXPONENT_DISTANCE_CLAMPED: Int;

  dynamic function getBufferf(param: Int): Float {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function bufferi(param: Int, value: Int) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function enable() {}

  dynamic function getIntegerv(values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function get_NATIVE_FREQ(): Int {
    if (hxd.snd.openal.$Emulator.CACHED_FREQ == null) {
      hxd.snd.openal.$Emulator.CACHED_FREQ = 44100;
    }
    return hxd.snd.openal.$Emulator.CACHED_FREQ;
  }

  dynamic function getListeneri(): Int {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function dopplerFactor() {}

  dynamic function sourceQueueBuffers(nb: Int, buffers: haxe.io.Bytes) {
    while (nb > 0) {
      var i = 0;
      i++;
      // getInt32@361
      // get@2580
      var b = hxd.snd.openal.$Buffer.all.get(buffers.getInt32(i * 4));
      if (b == null) {
        // thrown@23
        throw thrown("assert")
      }
      // push@64
    }
    // updateDuration@20342
    source.updateDuration();
  }

  dynamic function distanceModel() {}

  dynamic function sourcef(param: Int, value: Float) {
    if (4099 != param) {
    }
    if (4106 != param) {
    }
    if (4128 != param) {
      if (4129 != param) {
        if (4131 != param) {
        }
      }
    }
    if (4132 != param) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
    } else {
      source.volume = value;
      if (source.buffers.length == 0) {
      }
      source.currentSample = value * source.frequency;
      if (source.chan != null) {
        // stop@20345
        source.stop(true);
        // play@20344
        source.play();
      }
    }
  }

  dynamic function dopplerVelocity() {}

  dynamic function deleteBuffers(buffers: haxe.io.Bytes) {
    while (n > 0) {
      var i = 0;
      i++;
      // getInt32@361
      // get@2580
      // dispose@20332
      hxd.snd.openal.$Buffer.all.get(buffers.getInt32(i << 2)).dispose();
    }
  }

  dynamic function genBuffers(buffers: haxe.io.Bytes) {
    while (n > 0) {
      var i = 0;
      i++;
      // setInt32@363
      buffers.setInt32(i << 2, new hxd.snd.openal.Buffer@4149().id);
    }
  }

  dynamic function bufferData(format: Int, data: haxe.io.Bytes, size: Int, freq: Int) {
    if (freq != get_NATIVE_FREQ()) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Unsupported frequency value: " + freq + " should be " + get_NATIVE_FREQ())
    }
    if (4352 != format) {
    }
    if (4353 != format) {
    }
    if (4354 != format) {
    }
    if (4355 != format) {
    }
    if (4368 != format) {
    }
    if (4369 != format) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Format not supported 0x" + hex(format, null))
      // alloc@20333
      var bdata = buffer.alloc(size * 2);
      while (size > 0) {
        var i = 0;
        i++;
        // get@351
        var v = data.get(i) / 255;
        if (bdata.length <= i << 1) {
          // __expand@196
          bdata.__expand(i << 1);
        }
        bdata.bytes[i << 1 << 3] = v;
        if (bdata.length <= i << 1 || 1) {
          // __expand@196
          bdata.__expand(i << 1 || 1);
        }
        bdata.bytes[i << 1 || 1 << 3] = v;
      }
    } else {
      // alloc@20333
      bdata = buffer.alloc(reg7);
      while (reg7 >> 1 > 0) {
        i = 0;
        i++;
        if (data.length <= i << 1 + 1) {
        }
        if (reg20 && 32768 == 0) {
        }
        v = reg21 || -65536 / 32768;
        if (bdata.length <= i << 1) {
          // __expand@196
          bdata.__expand(i << 1);
        }
        bdata.bytes[i << 1 << 3] = v;
        if (bdata.length <= i << 1 || 1) {
          // __expand@196
          bdata.__expand(i << 1 || 1);
        }
        bdata.bytes[i << 1 || 1 << 3] = v;
      }
      // alloc@20333
      bdata = buffer.alloc(reg7);
      while (reg7 > 0) {
        i = 0;
        i++;
        // get@351
        v = data.get(i) / 255;
        if (bdata.length <= i) {
          // __expand@196
          bdata.__expand(i);
        }
        bdata.bytes[i << 3] = v;
      }
      // alloc@20333
      bdata = buffer.alloc(reg7 >> 1);
      while (reg7 >> 1 > 0) {
        i = 0;
        i++;
        if (data.length <= i << 1 + 1) {
        }
        if (reg20 && 32768 == 0) {
        }
        v = reg21 || -65536 / 32768;
        if (bdata.length <= i) {
          // __expand@196
          bdata.__expand(i);
        }
        bdata.bytes[i << 3] = v;
      }
      // alloc@20333
      bdata = buffer.alloc(reg7 >> 1);
      while (reg7 >> 2 > 0) {
        i = 0;
        i++;
        // getFloat@358
        var f = data.getFloat(i << 2);
        if (bdata.length <= i << 1) {
          // __expand@196
          bdata.__expand(i << 1);
        }
        bdata.bytes[i << 1 << 3] = f;
        if (bdata.length <= i << 1 || 1) {
          // __expand@196
          bdata.__expand(i << 1 || 1);
        }
        bdata.bytes[i << 1 || 1 << 3] = f;
      }
      // alloc@20333
      bdata = buffer.alloc(reg7 >> 2);
      while (reg7 >> 2 > 0) {
        i = 0;
        i++;
        // getFloat@358
        if (buffer.data.length <= i) {
          // __expand@196
          buffer.data.__expand(i);
        }
        buffer.data.bytes[i << 3] = data.getFloat(i << 2);
      }
    }
    buffer.samples = buffer.data.length >> 1;
    buffer.frequency = reg6;
  }

  dynamic function getInteger(): Int {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function sourcePausev(sources: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function bufferf(param: Int, value: Float) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function sourceRewind() {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function listeneriv(values: haxe.io.Bytes) {}

  dynamic function getBufferi(param: Int): Int {
    if (8194 != param) {
    }
    if (8195 != param) {
    }
    if (8196 != param) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
      return 32;
      return 2;
    }
    return buffer.data.length * 4;
  }

  dynamic function getListenerf(): Float {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function buffer3f(param: Int, value1: Float, value2: Float, value3: Float) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function getSourcefv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function listenerf(value: Float) {}

  dynamic function sourceStop() {
    // stop@20345
    source.stop(null);
    source.currentSample = 0;
  }

  dynamic function getBufferfv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function bufferiv(param: Int, values: haxe.io.Bytes) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function getDoublev(values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getBufferiv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function sourceUnqueueBuffers(nb: Int, buffers: haxe.io.Bytes) {
    while (nb > 0) {
      var i = 0;
      i++;
      // getInt32@361
      // get@2580
      var b = hxd.snd.openal.$Buffer.all.get(buffers.getInt32(i * 4));
      if (source.buffers.length <= 0) {
      }
      if (b != source.buffers.array[0]) {
        // thrown@23
        throw thrown("assert")
      }
      if (source.chan != null) {
        if (b.samples > source.currentSample) {
          // thrown@23
          throw thrown("assert")
        }
        // shift@66
        source.currentSample = source.currentSample - b.samples;
        source.playedTime = source.playedTime + b.samples / b.frequency;
      }
      // shift@66
      // updateDuration@20342
      source.updateDuration();
    }
  }

  dynamic function bufferfv(param: Int, values: haxe.io.Bytes) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function getError(): Int {
    return 0;
  }

  dynamic function isExtensionPresent(): Bool {
    return false;
  }

  dynamic function listener3f(value1: Float, value2: Float, value3: Float) {}

  dynamic function getSourcei(param: Int): Int {
    if (4112 != param) {
    }
    if (4118 != param) {
    }
    if (4133 != param) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
      if (source.chan != null) {
        if (source.buffers.length != 0) {
        }
      }
      if (!source.loop) {
        return 4116;
      }
      return 4114;
      if (source.loop) {
        return 0;
      }
      var count = 0;
      var cur = source.currentSample;
      while (source.buffers.length > 0) {
        if (source.buffers.length <= 0) {
          var b = null;
        }
        b = source.buffers.array[0];
        0++;
        if (b.samples <= cur) {
          cur = cur - b.samples;
          count++;
        }
        break;
      }
      return count;
    }
    // getSourcef@36787
    return getSourcef(source, 4132) * source.frequency;
  }

  dynamic function deleteSources(sources: haxe.io.Bytes) {
    while (n > 0) {
      var i = 0;
      i++;
      // getInt32@361
      // get@2580
      // dispose@20346
      hxd.snd.openal.$Source.all.get(sources.getInt32(i << 2)).dispose();
    }
  }

  dynamic function sourceStopv(sources: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function loadExtensions() {}

  dynamic function getEnumValue(): Int {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getSource3i(param: Int, values: hl.types.ArrayBytes_Int) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getSource3f(param: Int, values: hl.types.ArrayBytes_Float) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function sourcePlay() {
    // play@20344
    source.play();
  }

  dynamic function buffer3i(param: Int, value1: Int, value2: Int, value3: Int) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function sourceRewindv(sources: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getListener3i(values: hl.types.ArrayBytes_Int) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getFloatv(values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function sourcei(param: Int, value: Int) {
    if (514 != param) {
    }
    if (4103 != param) {
    }
    if (4105 != param) {
    }
    if (4133 != param) {
    }
    if (131077 != param) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
    } else {
      if (value != 0) {
      }
      source.loop = false;
      // get@2580
      var b = hxd.snd.openal.$Buffer.all.get(value);
      if (b == null) {
        // alloc_array@333
        // <none>@334
      } else {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = b;
        // <none>@334
      }
      source.buffers = <none>(alloc_array([missing expr], 1));
      // updateDuration@20342
      source.updateDuration();
      source.currentSample = 0;
      // getSourcef@36787
      source.currentSample = getSourcef(source, 4132) / source.frequency;
      if (source.chan != null) {
        // stop@20345
        source.stop(true);
        // play@20344
        source.play();
      }
    }
  }

  dynamic function getBuffer3i(param: Int, values: hl.types.ArrayBytes_Int) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getBoolean(): Bool {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function genSources(sources: haxe.io.Bytes) {
    while (n > 0) {
      var i = 0;
      i++;
      // setInt32@363
      sources.setInt32(i << 2, new hxd.snd.openal.Source@4155().id);
    }
  }

  dynamic function listeneri(value: Int) {}

  dynamic function getSourcef(param: Int): Float {
    if (param == 4132) {
      if (source.buffers.length == 0) {
        return 0;
      }
      var now = sys_time();
      var t = now - source.playedTime;
      var maxT = source.duration;
      if (source.loop) {
        while ([no condition]) {
          t = t - maxT;
          source.playedTime = source.playedTime + maxT;
        }
      } else {
        t = maxT;
      }
      return t;
    }
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function isBuffer(): Bool {
    if (buffer != null) {
    }
    return false;
  }

  dynamic function getBooleanv(values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function sourceiv(param: Int, values: haxe.io.Bytes) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function disable() {}

  dynamic function getDouble(): Float {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function listenerfv(values: haxe.io.Bytes) {}

  dynamic function speedOfSound() {}

  dynamic function listener3i(value1: Int, value2: Int, value3: Int) {}

  dynamic function isSource(): Bool {
    if (source != null) {
    }
    return false;
  }

  dynamic function getString(): haxe.io.Bytes {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function source3f(param: Int, value1: Float, value2: Float, value3: Float) {
    if (4100 != param) {
      if (4101 != param) {
        if (4102 != param) {
          // hex@16273
          // __add__@21
          // thrown@23
          throw thrown("Unsupported param 0x" + hex(param, null))
        }
      }
    }
  }

  dynamic function getListenerfv(values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function sourcefv(param: Int, values: haxe.io.Bytes) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function sourcePlayv(sources: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getListeneriv(values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getSourceiv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getListener3f(values: hl.types.ArrayBytes_Float) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getBuffer3f(param: Int, values: hl.types.ArrayBytes_Float) {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function sourcePause() {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getFloat(): Float {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function source3i(param: Int, value1: Int, value2: Int, value3: Int) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  dynamic function isEnabled(): Bool {
    return false;
  }
}

class hxd.snd.openal.$ALC extends hl.Class {
  var ctx: hxd.snd.openal.Context;
  var FALSE: Int;
  var TRUE: Int;
  var FREQUENCY: Int;
  var REFRESH: Int;
  var SYNC: Int;
  var MONO_SOURCES: Int;
  var STEREO_SOURCES: Int;
  var NO_ERROR: Int;
  var INVALID_DEVICE: Int;
  var INVALID_CONTEXT: Int;
  var INVALID_ENUM: Int;
  var INVALID_VALUE: Int;
  var OUT_OF_MEMORY: Int;
  var MAJOR_VERSION: Int;
  var MINOR_VERSION: Int;
  var ATTRIBUTES_SIZE: Int;
  var ALL_ATTRIBUTES: Int;
  var DEFAULT_DEVICE_SPECIFIER: Int;
  var DEVICE_SPECIFIER: Int;
  var EXTENSIONS: Int;
  var EXT_CAPTURE: Int;
  var CAPTURE_DEVICE_SPECIFIER: Int;
  var CAPTURE_DEFAULT_DEVICE_SPECIFIER: Int;
  var CAPTURE_SAMPLES: Int;
  var ENUMERATE_ALL_EXT: Int;
  var DEFAULT_ALL_DEVICES_SPECIFIER: Int;
  var ALL_DEVICES_SPECIFIER: Int;

  dynamic function loadExtensions() {}

  dynamic function openDevice(): hxd.snd.openal.Device {
    return new hxd.snd.openal.Device@6959();
  }

  dynamic function getString(param: Int): haxe.io.Bytes {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function getEnumValue(enumname: haxe.io.Bytes): Int {
    // thrown@23
    throw thrown("TODO")
  }

  dynamic function destroyContext() {}

  dynamic function createContext(attrlist: haxe.io.Bytes): hxd.snd.openal.Context {
    return new hxd.snd.openal.Context@6958(device);
  }

  dynamic function makeContextCurrent(): Bool {
    hxd.snd.openal.$ALC.ctx = context;
    return true;
  }

  dynamic function processContext() {}

  dynamic function getContextsDevice(): hxd.snd.openal.Device {
    return hxd.snd.openal.$ALC.ctx.device;
  }

  dynamic function suspendContext() {}

  dynamic function isExtensionPresent(extname: haxe.io.Bytes): Bool {
    return false;
  }

  dynamic function closeDevice(): Bool {
    return true;
  }

  dynamic function getError(): Int {
    return 0;
  }

  dynamic function getCurrentContext(): hxd.snd.openal.Context {
    return hxd.snd.openal.$ALC.ctx;
  }

  dynamic function getIntegerv(param: Int, size: Int, values: haxe.io.Bytes) {
    if (param != 131075) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
    }
  }
}

// <failed to decompile class hxd.snd.openal._Emulator.Channel>

class hxd.snd.openal.Emulator {
  static var CACHED_FREQ: other;
  static var FORMAT_MONOF32: Int;
  static var FORMAT_STEREOF32: Int;
  static var NONE: Int;
  static var FALSE: Int;
  static var TRUE: Int;
  static var SOURCE_RELATIVE: Int;
  static var CONE_INNER_ANGLE: Int;
  static var CONE_OUTER_ANGLE: Int;
  static var PITCH: Int;
  static var POSITION: Int;
  static var DIRECTION: Int;
  static var VELOCITY: Int;
  static var LOOPING: Int;
  static var BUFFER: Int;
  static var GAIN: Int;
  static var MIN_GAIN: Int;
  static var MAX_GAIN: Int;
  static var ORIENTATION: Int;
  static var SOURCE_STATE: Int;
  static var INITIAL: Int;
  static var PLAYING: Int;
  static var PAUSED: Int;
  static var STOPPED: Int;
  static var BUFFERS_QUEUED: Int;
  static var BUFFERS_PROCESSED: Int;
  static var REFERENCE_DISTANCE: Int;
  static var ROLLOFF_FACTOR: Int;
  static var CONE_OUTER_GAIN: Int;
  static var MAX_DISTANCE: Int;
  static var SEC_OFFSET: Int;
  static var SAMPLE_OFFSET: Int;
  static var BYTE_OFFSET: Int;
  static var SOURCE_TYPE: Int;
  static var STATIC: Int;
  static var STREAMING: Int;
  static var UNDETERMINED: Int;
  static var FORMAT_MONO8: Int;
  static var FORMAT_MONO16: Int;
  static var FORMAT_STEREO8: Int;
  static var FORMAT_STEREO16: Int;
  static var FREQUENCY: Int;
  static var BITS: Int;
  static var CHANNELS: Int;
  static var SIZE: Int;
  static var UNUSED: Int;
  static var PENDING: Int;
  static var PROCESSED: Int;
  static var NO_ERROR: Int;
  static var INVALID_NAME: Int;
  static var INVALID_ENUM: Int;
  static var INVALID_VALUE: Int;
  static var INVALID_OPERATION: Int;
  static var OUT_OF_MEMORY: Int;
  static var VENDOR: Int;
  static var VERSION: Int;
  static var RENDERER: Int;
  static var EXTENSIONS: Int;
  static var DOPPLER_FACTOR: Int;
  static var DOPPLER_VELOCITY: Int;
  static var SPEED_OF_SOUND: Int;
  static var DISTANCE_MODEL: Int;
  static var INVERSE_DISTANCE: Int;
  static var INVERSE_DISTANCE_CLAMPED: Int;
  static var LINEAR_DISTANCE: Int;
  static var LINEAR_DISTANCE_CLAMPED: Int;
  static var EXPONENT_DISTANCE: Int;
  static var EXPONENT_DISTANCE_CLAMPED: Int;

  static function getBufferf(buffer: hxd.snd.openal.Buffer, param: Int): Float {
    // thrown@23
    throw thrown("TODO")
  }

  static function bufferi(buffer: hxd.snd.openal.Buffer, param: Int, value: Int) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function enable(capability: Int) {}

  static function getIntegerv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function get_NATIVE_FREQ(): Int {
    if (hxd.snd.openal.$Emulator.CACHED_FREQ == null) {
      hxd.snd.openal.$Emulator.CACHED_FREQ = 44100;
    }
    return hxd.snd.openal.$Emulator.CACHED_FREQ;
  }

  static function getListeneri(param: Int): Int {
    // thrown@23
    throw thrown("TODO")
  }

  static function dopplerFactor(value: Float) {}

  static function sourceQueueBuffers(source: hxd.snd.openal.Source, nb: Int, buffers: haxe.io.Bytes) {
    while (nb > 0) {
      var i = 0;
      i++;
      // getInt32@361
      // get@2580
      var b = hxd.snd.openal.$Buffer.all.get(buffers.getInt32(i * 4));
      if (b == null) {
        // thrown@23
        throw thrown("assert")
      }
      // push@64
    }
    // updateDuration@20342
    source.updateDuration();
  }

  static function distanceModel(distanceModel: Int) {}

  static function sourcef(source: hxd.snd.openal.Source, param: Int, value: Float) {
    if (4099 != param) {
    }
    if (4106 != param) {
    }
    if (4128 != param) {
      if (4129 != param) {
        if (4131 != param) {
        }
      }
    }
    if (4132 != param) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
    } else {
      source.volume = value;
      if (source.buffers.length == 0) {
      }
      source.currentSample = value * source.frequency;
      if (source.chan != null) {
        // stop@20345
        source.stop(true);
        // play@20344
        source.play();
      }
    }
  }

  static function dopplerVelocity(value: Float) {}

  static function deleteBuffers(n: Int, buffers: haxe.io.Bytes) {
    while (n > 0) {
      var i = 0;
      i++;
      // getInt32@361
      // get@2580
      // dispose@20332
      hxd.snd.openal.$Buffer.all.get(buffers.getInt32(i << 2)).dispose();
    }
  }

  static function genBuffers(n: Int, buffers: haxe.io.Bytes) {
    while (n > 0) {
      var i = 0;
      i++;
      // setInt32@363
      buffers.setInt32(i << 2, new hxd.snd.openal.Buffer@4149().id);
    }
  }

  static function bufferData(buffer: hxd.snd.openal.Buffer, format: Int, data: haxe.io.Bytes, size: Int, freq: Int) {
    if (freq != get_NATIVE_FREQ()) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Unsupported frequency value: " + freq + " should be " + get_NATIVE_FREQ())
    }
    if (4352 != format) {
    }
    if (4353 != format) {
    }
    if (4354 != format) {
    }
    if (4355 != format) {
    }
    if (4368 != format) {
    }
    if (4369 != format) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Format not supported 0x" + hex(format, null))
      // alloc@20333
      var bdata = buffer.alloc(size * 2);
      while (size > 0) {
        var i = 0;
        i++;
        // get@351
        var v = data.get(i) / 255;
        if (bdata.length <= i << 1) {
          // __expand@196
          bdata.__expand(i << 1);
        }
        bdata.bytes[i << 1 << 3] = v;
        if (bdata.length <= i << 1 || 1) {
          // __expand@196
          bdata.__expand(i << 1 || 1);
        }
        bdata.bytes[i << 1 || 1 << 3] = v;
      }
    } else {
      // alloc@20333
      bdata = buffer.alloc(reg7);
      while (reg7 >> 1 > 0) {
        i = 0;
        i++;
        if (data.length <= i << 1 + 1) {
        }
        if (reg20 && 32768 == 0) {
        }
        v = reg21 || -65536 / 32768;
        if (bdata.length <= i << 1) {
          // __expand@196
          bdata.__expand(i << 1);
        }
        bdata.bytes[i << 1 << 3] = v;
        if (bdata.length <= i << 1 || 1) {
          // __expand@196
          bdata.__expand(i << 1 || 1);
        }
        bdata.bytes[i << 1 || 1 << 3] = v;
      }
      // alloc@20333
      bdata = buffer.alloc(reg7);
      while (reg7 > 0) {
        i = 0;
        i++;
        // get@351
        v = data.get(i) / 255;
        if (bdata.length <= i) {
          // __expand@196
          bdata.__expand(i);
        }
        bdata.bytes[i << 3] = v;
      }
      // alloc@20333
      bdata = buffer.alloc(reg7 >> 1);
      while (reg7 >> 1 > 0) {
        i = 0;
        i++;
        if (data.length <= i << 1 + 1) {
        }
        if (reg20 && 32768 == 0) {
        }
        v = reg21 || -65536 / 32768;
        if (bdata.length <= i) {
          // __expand@196
          bdata.__expand(i);
        }
        bdata.bytes[i << 3] = v;
      }
      // alloc@20333
      bdata = buffer.alloc(reg7 >> 1);
      while (reg7 >> 2 > 0) {
        i = 0;
        i++;
        // getFloat@358
        var f = data.getFloat(i << 2);
        if (bdata.length <= i << 1) {
          // __expand@196
          bdata.__expand(i << 1);
        }
        bdata.bytes[i << 1 << 3] = f;
        if (bdata.length <= i << 1 || 1) {
          // __expand@196
          bdata.__expand(i << 1 || 1);
        }
        bdata.bytes[i << 1 || 1 << 3] = f;
      }
      // alloc@20333
      bdata = buffer.alloc(reg7 >> 2);
      while (reg7 >> 2 > 0) {
        i = 0;
        i++;
        // getFloat@358
        if (buffer.data.length <= i) {
          // __expand@196
          buffer.data.__expand(i);
        }
        buffer.data.bytes[i << 3] = data.getFloat(i << 2);
      }
    }
    buffer.samples = buffer.data.length >> 1;
    buffer.frequency = reg6;
  }

  static function getInteger(param: Int): Int {
    // thrown@23
    throw thrown("TODO")
  }

  static function sourcePausev(n: Int, sources: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function bufferf(buffer: hxd.snd.openal.Buffer, param: Int, value: Float) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function sourceRewind(source: hxd.snd.openal.Source) {
    // thrown@23
    throw thrown("TODO")
  }

  static function listeneriv(param: Int, values: haxe.io.Bytes) {}

  static function getBufferi(buffer: hxd.snd.openal.Buffer, param: Int): Int {
    if (8194 != param) {
    }
    if (8195 != param) {
    }
    if (8196 != param) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
      return 32;
      return 2;
    }
    return buffer.data.length * 4;
  }

  static function getListenerf(param: Int): Float {
    // thrown@23
    throw thrown("TODO")
  }

  static function buffer3f(buffer: hxd.snd.openal.Buffer, param: Int, value1: Float, value2: Float, value3: Float) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function getSourcefv(source: hxd.snd.openal.Source, param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function listenerf(param: Int, value: Float) {}

  static function sourceStop(source: hxd.snd.openal.Source) {
    // stop@20345
    source.stop(null);
    source.currentSample = 0;
  }

  static function getBufferfv(buffer: hxd.snd.openal.Buffer, param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function bufferiv(buffer: hxd.snd.openal.Buffer, param: Int, values: haxe.io.Bytes) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function getDoublev(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getBufferiv(buffer: hxd.snd.openal.Buffer, param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function sourceUnqueueBuffers(source: hxd.snd.openal.Source, nb: Int, buffers: haxe.io.Bytes) {
    while (nb > 0) {
      var i = 0;
      i++;
      // getInt32@361
      // get@2580
      var b = hxd.snd.openal.$Buffer.all.get(buffers.getInt32(i * 4));
      if (source.buffers.length <= 0) {
      }
      if (b != source.buffers.array[0]) {
        // thrown@23
        throw thrown("assert")
      }
      if (source.chan != null) {
        if (b.samples > source.currentSample) {
          // thrown@23
          throw thrown("assert")
        }
        // shift@66
        source.currentSample = source.currentSample - b.samples;
        source.playedTime = source.playedTime + b.samples / b.frequency;
      }
      // shift@66
      // updateDuration@20342
      source.updateDuration();
    }
  }

  static function bufferfv(buffer: hxd.snd.openal.Buffer, param: Int, values: haxe.io.Bytes) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function getError(): Int {
    return 0;
  }

  static function isExtensionPresent(extname: haxe.io.Bytes): Bool {
    return false;
  }

  static function listener3f(param: Int, value1: Float, value2: Float, value3: Float) {}

  static function getSourcei(source: hxd.snd.openal.Source, param: Int): Int {
    if (4112 != param) {
    }
    if (4118 != param) {
    }
    if (4133 != param) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
      if (source.chan != null) {
        if (source.buffers.length != 0) {
        }
      }
      if (!source.loop) {
        return 4116;
      }
      return 4114;
      if (source.loop) {
        return 0;
      }
      var count = 0;
      var cur = source.currentSample;
      while (source.buffers.length > 0) {
        if (source.buffers.length <= 0) {
          var b = null;
        }
        b = source.buffers.array[0];
        0++;
        if (b.samples <= cur) {
          cur = cur - b.samples;
          count++;
        }
        break;
      }
      return count;
    }
    // getSourcef@36787
    return getSourcef(source, 4132) * source.frequency;
  }

  static function deleteSources(n: Int, sources: haxe.io.Bytes) {
    while (n > 0) {
      var i = 0;
      i++;
      // getInt32@361
      // get@2580
      // dispose@20346
      hxd.snd.openal.$Source.all.get(sources.getInt32(i << 2)).dispose();
    }
  }

  static function sourceStopv(n: Int, sources: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function loadExtensions() {}

  static function getEnumValue(ename: haxe.io.Bytes): Int {
    // thrown@23
    throw thrown("TODO")
  }

  static function getSource3i(source: hxd.snd.openal.Source, param: Int, values: hl.types.ArrayBytes_Int) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getSource3f(source: hxd.snd.openal.Source, param: Int, values: hl.types.ArrayBytes_Float) {
    // thrown@23
    throw thrown("TODO")
  }

  static function sourcePlay(source: hxd.snd.openal.Source) {
    // play@20344
    source.play();
  }

  static function buffer3i(buffer: hxd.snd.openal.Buffer, param: Int, value1: Int, value2: Int, value3: Int) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function sourceRewindv(n: Int, sources: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getListener3i(param: Int, values: hl.types.ArrayBytes_Int) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getFloatv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function sourcei(source: hxd.snd.openal.Source, param: Int, value: Int) {
    if (514 != param) {
    }
    if (4103 != param) {
    }
    if (4105 != param) {
    }
    if (4133 != param) {
    }
    if (131077 != param) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
    } else {
      if (value != 0) {
      }
      source.loop = false;
      // get@2580
      var b = hxd.snd.openal.$Buffer.all.get(value);
      if (b == null) {
        // alloc_array@333
        // <none>@334
      } else {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = b;
        // <none>@334
      }
      source.buffers = <none>(alloc_array([missing expr], 1));
      // updateDuration@20342
      source.updateDuration();
      source.currentSample = 0;
      // getSourcef@36787
      source.currentSample = getSourcef(source, 4132) / source.frequency;
      if (source.chan != null) {
        // stop@20345
        source.stop(true);
        // play@20344
        source.play();
      }
    }
  }

  static function getBuffer3i(buffer: hxd.snd.openal.Buffer, param: Int, values: hl.types.ArrayBytes_Int) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getBoolean(param: Int): Bool {
    // thrown@23
    throw thrown("TODO")
  }

  static function genSources(n: Int, sources: haxe.io.Bytes) {
    while (n > 0) {
      var i = 0;
      i++;
      // setInt32@363
      sources.setInt32(i << 2, new hxd.snd.openal.Source@4155().id);
    }
  }

  static function listeneri(param: Int, value: Int) {}

  static function getSourcef(source: hxd.snd.openal.Source, param: Int): Float {
    if (param == 4132) {
      if (source.buffers.length == 0) {
        return 0;
      }
      var now = sys_time();
      var t = now - source.playedTime;
      var maxT = source.duration;
      if (source.loop) {
        while ([no condition]) {
          t = t - maxT;
          source.playedTime = source.playedTime + maxT;
        }
      } else {
        t = maxT;
      }
      return t;
    }
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function isBuffer(buffer: hxd.snd.openal.Buffer): Bool {
    if (buffer != null) {
    }
    return false;
  }

  static function getBooleanv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function sourceiv(source: hxd.snd.openal.Source, param: Int, values: haxe.io.Bytes) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function disable(capability: Int) {}

  static function getDouble(param: Int): Float {
    // thrown@23
    throw thrown("TODO")
  }

  static function listenerfv(param: Int, values: haxe.io.Bytes) {}

  static function speedOfSound(value: Float) {}

  static function listener3i(param: Int, value1: Int, value2: Int, value3: Int) {}

  static function isSource(source: hxd.snd.openal.Source): Bool {
    if (source != null) {
    }
    return false;
  }

  static function getString(param: Int): haxe.io.Bytes {
    // thrown@23
    throw thrown("TODO")
  }

  static function source3f(source: hxd.snd.openal.Source, param: Int, value1: Float, value2: Float, value3: Float) {
    if (4100 != param) {
      if (4101 != param) {
        if (4102 != param) {
          // hex@16273
          // __add__@21
          // thrown@23
          throw thrown("Unsupported param 0x" + hex(param, null))
        }
      }
    }
  }

  static function getListenerfv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function sourcefv(source: hxd.snd.openal.Source, param: Int, values: haxe.io.Bytes) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function sourcePlayv(n: Int, sources: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getListeneriv(param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getSourceiv(source: hxd.snd.openal.Source, param: Int, values: haxe.io.Bytes) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getListener3f(param: Int, values: hl.types.ArrayBytes_Float) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getBuffer3f(buffer: hxd.snd.openal.Buffer, param: Int, values: hl.types.ArrayBytes_Float) {
    // thrown@23
    throw thrown("TODO")
  }

  static function sourcePause(source: hxd.snd.openal.Source) {
    // thrown@23
    throw thrown("TODO")
  }

  static function getFloat(param: Int): Float {
    // thrown@23
    throw thrown("TODO")
  }

  static function source3i(source: hxd.snd.openal.Source, param: Int, value1: Int, value2: Int, value3: Int) {
    // hex@16273
    // __add__@21
    // thrown@23
    throw thrown("Unsupported param 0x" + hex(param, null))
  }

  static function isEnabled(capability: Int): Bool {
    return false;
  }
}

