// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$WavData extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Bytes) {
    if (bytes != null) {
      // read@28711
      // init@36695
      this.init(new format.wav.Reader@21425(new haxe.io.BytesInput@10629(bytes, null, null)).read());
    }
  }
}

class hxd.snd.WavData extends hxd.snd.Data {
  var rawData: haxe.io.Bytes;

  static function __constructor__(bytes: hxd.snd.WavData, _: haxe.io.Bytes) {
    if (bytes != null) {
      // read@28711
      // init@36695
      this.init(new format.wav.Reader@21425(new haxe.io.BytesInput@10629(bytes, null, null)).read());
    }
  }

  function init(_: other) {
    var h = d.header;
    this.samplingRate = h.samplingRate;
    this.channels = h.channels;
    switch (h.bitsPerSample) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Unsupported WAV " + h.bitsPerSample + " bits")
      case 16:
    }
    this.sampleFormat = [unknown enum variant];
    this.rawData = d.data;
    // getBytesPerSample@20400
    this.samples = this.rawData.length / this.getBytesPerSample();
  }

  function decodeBuffer(outPos: haxe.io.Bytes, sampleStart: Int, sampleCount: Int, _: Int) {
    // getBytesPerSample@20400
    var bpp = this.getBytesPerSample();
    // blit@353
    blit(out, outPos, this.rawData, sampleStart * bpp, sampleCount * bpp);
  }
}

