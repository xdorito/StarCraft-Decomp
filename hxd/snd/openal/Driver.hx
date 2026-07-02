// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.openal.$Driver extends hl.Class {

  dynamic function __constructor__() {
    // alloc@350
    this.tmpBytes = alloc(24);
    // openDevice@36728
    this.device = openDevice(null);
    // createContext@36729
    this.context = createContext(this.device, null);
    // makeContextCurrent@36730
    // loadExtensions@36731
    loadExtensions(this.device);
    loadExtensions();
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(4);
    // getIntegerv@36733
    getIntegerv(this.device, 131075, 1, bytes);
    // getInt32@361
    this.maxAuxiliarySends = bytes.getInt32(0);
    this.canReopenDevice = false;
    if (getError() != 0) {
      // thrown@23
      throw thrown("could not init openAL Driver")
    }
  }
}

class hxd.snd.openal.Driver {
  var device: hxd.snd.openal.Device;
  var context: hxd.snd.openal.Context;
  var maxAuxiliarySends: Int;
  var tmpBytes: haxe.io.Bytes;
  var lastUpdate: Float;
  var canReopenDevice: Bool;
  var currentSpecifier: <none>;
  var : other;

  static function __constructor__(_: hxd.snd.openal.Driver) {
    // alloc@350
    this.tmpBytes = alloc(24);
    // openDevice@36728
    this.device = openDevice(null);
    // createContext@36729
    this.context = createContext(this.device, null);
    // makeContextCurrent@36730
    // loadExtensions@36731
    loadExtensions(this.device);
    loadExtensions();
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(4);
    // getIntegerv@36733
    getIntegerv(this.device, 131075, 1, bytes);
    // getInt32@361
    this.maxAuxiliarySends = bytes.getInt32(0);
    this.canReopenDevice = false;
    if (getError() != 0) {
      // thrown@23
      throw thrown("could not init openAL Driver")
    }
  }

  function hasFeature(_: other): Bool {
    return true;
  }

  function getTmpBytes(_: Int): haxe.io.Bytes {
    if (size > this.tmpBytes.length) {
      // alloc@350
      this.tmpBytes = alloc(size);
    }
    return this.tmpBytes;
  }

  function setMasterVolume(_: Float) {
    // listenerf@36735
    listenerf(4106, value);
  }

  function setListenerParams(direction: h3d.VectorImpl, up: h3d.VectorImpl, velocity: h3d.VectorImpl, _: h3d.VectorImpl) {
    // listener3f@36736
    listener3f(4100, -position.x, position.y, position.z);
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(24);
    // setFloat@360
    bytes.setFloat(0, -direction.x);
    // setFloat@360
    bytes.setFloat(4, direction.y);
    // setFloat@360
    bytes.setFloat(8, direction.z);
    // math_sqrt@15808
    up.x = up.x * 1 / math_sqrt(0);
    up.y = up.y * 1 / math_sqrt(0);
    up.z = up.z * 1 / math_sqrt(0);
    // setFloat@360
    bytes.setFloat(12, -up.x);
    // setFloat@360
    bytes.setFloat(16, up.y);
    // setFloat@360
    bytes.setFloat(20, up.z);
    // listenerfv@36737
    listenerfv(4111, this.tmpBytes);
    if (velocity != null) {
      // listener3f@36736
      listener3f(4102, -velocity.x, velocity.y, velocity.z);
    }
  }

  function createSource(): hxd.snd.openal.SourceHandle {
    var source = new hxd.snd.openal.SourceHandle@4177();
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(4);
    // genSources@36738
    genSources(1, bytes);
    if (getError() != 0) {
      // thrown@23
      throw thrown("could not create source")
    }
    // getInt32@361
    // get@2580
    source.inst = hxd.snd.openal.$Source.all.get(bytes.getInt32(0));
    // sourcei@36739
    sourcei(source.inst, 514, 1);
    return source;
  }

  function destroySource(_: hxd.snd.openal.SourceHandle) {
    // sourcei@36739
    sourcei(source.inst, 131077, 0);
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(4);
    // setInt32@363
    bytes.setInt32(0, source.inst.id);
    // deleteSources@36740
    deleteSources(1, bytes);
  }

  function playSource(_: hxd.snd.openal.SourceHandle) {
    // sourcePlay@36741
    sourcePlay(source.inst);
    source.sampleOffset = 0;
    source.playing = true;
  }

  function stopSource(_: hxd.snd.openal.SourceHandle) {
    // sourceStop@36742
    sourceStop(source.inst);
    source.playing = false;
  }

  function setSourceVolume(value: hxd.snd.openal.SourceHandle, _: Float) {
    // sourcef@36743
    sourcef(source.inst, 4106, value);
  }

  function createBuffer(): hxd.snd.openal.BufferHandle {
    var buffer = new hxd.snd.openal.BufferHandle@4175();
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(4);
    // genBuffers@36744
    genBuffers(1, bytes);
    // getInt32@361
    // get@2580
    buffer.inst = hxd.snd.openal.$Buffer.all.get(bytes.getInt32(0));
    return buffer;
  }

  function destroyBuffer(_: hxd.snd.openal.BufferHandle) {
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(4);
    // setInt32@363
    bytes.setInt32(0, buffer.inst.id);
    // deleteBuffers@36745
    deleteBuffers(1, bytes);
  }

  function setBufferData(data: hxd.snd.openal.BufferHandle, size: haxe.io.Bytes, format: Int, channelCount: other, samplingRate: Int, _: Int) {
    switch (format.constructorIndex) {
      case 0:
        if (channelCount == 1) {
        }
        var alFormat = 4354;
      case 1:
        if (channelCount == 1) {
        }
        alFormat = 4355;
      case 2:
        if (channelCount == 1) {
        }
        alFormat = 65553;
    }
    // bufferData@36746
    bufferData(buffer.inst, alFormat, data, size, samplingRate);
  }

  function getPlayedSampleCount(_: hxd.snd.openal.SourceHandle): Int {
    // getSourcei@36747
    var v = source.sampleOffset + getSourcei(source.inst, 4133);
    if (0 > v) {
      v = 0;
    }
    return v;
  }

  function getProcessedBuffers(_: hxd.snd.openal.SourceHandle): Int {
    // getSourcei@36747
    return getSourcei(source.inst, 4118);
  }

  function queueBuffer(buffer: hxd.snd.openal.SourceHandle, sampleStart: hxd.snd.openal.BufferHandle, endOfStream: Int, _: Bool) {
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(4);
    // setInt32@363
    bytes.setInt32(0, buffer.inst.id);
    // sourceQueueBuffers@36748
    sourceQueueBuffers(source.inst, 1, bytes);
    var err = getError();
    if (err != 0) {
      // hex@16273
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Failed to queue buffers: " + hex(err, null) + " (" + buffer.inst.id + ")")
    }
    // getSourcei@36747
    if (getSourcei(source.inst, 4112) == 4116) {
      if (sampleStart > 0) {
        // sourcei@36739
        sourcei(source.inst, 4133, sampleStart);
      } else {
        // sourcei@36739
        sourcei(source.inst, 4133, 0);
      }
      if (source.playing) {
        // sourcePlay@36741
        sourcePlay(source.inst);
      }
    }
    buffer.isEnd = endOfStream;
  }

  function unqueueBuffer(buffer: hxd.snd.openal.SourceHandle, _: hxd.snd.openal.BufferHandle) {
    // getTmpBytes@36699
    var bytes = this.getTmpBytes(4);
    // setInt32@363
    bytes.setInt32(0, buffer.inst.id);
    // sourceUnqueueBuffers@36749
    sourceUnqueueBuffers(source.inst, 1, bytes);
    // getBufferi@36750
    var size = getBufferi(buffer.inst, 8196);
    // getBufferi@36750
    // getBufferi@36750
    var bps = getBufferi(buffer.inst, 8194) * getBufferi(buffer.inst, 8195) / 8;
    var samples = size / bps;
    if (buffer.isEnd) {
      source.sampleOffset = 0;
    } else {
      source.sampleOffset = source.sampleOffset + samples;
    }
  }

  function update() {
    if (!this.canReopenDevice) {
      return;
    }
  }

  function dispose() {
    // makeContextCurrent@36730
    // destroyContext@36751
    destroyContext(this.context);
    // closeDevice@36752
  }

  function getEffectDriver(_: <none>): hxd.snd.EffectDriver {
    return new hxd.snd.EffectDriver@4181();
  }
}

