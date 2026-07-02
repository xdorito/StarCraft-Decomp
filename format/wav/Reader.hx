// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.wav.$Reader extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Input) {
    this.i = i;
    // set_bigEndian@14337
  }
}

class format.wav.Reader {
  var i: haxe.io.Input;
  var version: Int;

  static function __constructor__(i: format.wav.Reader, _: haxe.io.Input) {
    this.i = i;
    // set_bigEndian@14337
  }

  function readInt(): Int {
    // readInt32@14348
    return this.i.readInt32();
  }

  function read(): other {
    // readString@14349
    if (this.i.readString(4, null) != "RIFF") {
      // thrown@23
      throw thrown("RIFF header expected")
    }
    // readInt32@14348
    var len = this.i.readInt32();
    // readString@14349
    if (this.i.readString(4, null) != "WAVE") {
      // thrown@23
      throw thrown("WAVE signature not found")
    }
    // readString@14349
    var fmt = this.i.readString(4, null);
    while (fmt != "fmt ") {
      if (fmt != null) {
        if (fmt.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(fmt.bytes, "JUNK", fmt.length) != 0) {
        if (fmt != null) {
          if (fmt.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(fmt.bytes, "bext", fmt.length) != 0) {
        break;
        // readInt32@14348
        var junkLen = this.i.readInt32();
        // read@14340
        // readString@14349
        fmt = this.i.readString(4, null);
      }
      // readInt32@14348
      var bextLen = this.i.readInt32();
      // read@14340
      // readString@14349
      fmt = this.i.readString(4, null);
    }
    if (fmt != "fmt ") {
      // __add__@21
      // thrown@23
      throw thrown("unsupported wave chunk " + fmt)
    }
    // readInt32@14348
    var fmtlen = this.i.readInt32();
    // readUInt16@14346
    switch (this.i.readUInt16()) {
      default:
        // thrown@23
        throw thrown("only PCM (uncompressed) WAV files are supported")
        var format = [unknown enum variant];
    }
    // readUInt16@14346
    var channels = this.i.readUInt16();
    // readInt32@14348
    var samplingRate = this.i.readInt32();
    // readInt32@14348
    var byteRate = this.i.readInt32();
    // readUInt16@14346
    var blockAlign = this.i.readUInt16();
    // readUInt16@14346
    var bitsPerSample = this.i.readUInt16();
    if (fmtlen > 16) {
      // read@14340
    }
    // readString@14349
    var nextChunk = this.i.readString(4, null);
    while (nextChunk != "data") {
      // readInt32@14348
      // read@14340
      // readString@14349
      nextChunk = this.i.readString(4, null);
    }
    if (nextChunk != "data") {
      // thrown@23
      throw thrown("expected data subchunk")
    }
    // readInt32@14348
    var datalen = this.i.readInt32();
    try {
      // read@14340
      var data = this.i.read(datalen);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(thrown("expected data subchunk")).__exceptionMessage(), haxe.io.$Eof)) {
      // thrown@23
      throw thrown("Invalid chunk data length")
    }
    throw thrown("expected data subchunk")
    var cuePoints = new hl.types.ArrayObj@45();
    try {
      while (true) {
        // readString@14349
        nextChunk = this.i.readString(4, null);
        if (nextChunk == "cue ") {
          // readInt32@14348
          // readInt32@14348
          var nbCuePoints = this.i.readInt32();
          var _ = 0;
          while (nbCuePoints > _) {
            _++;
            // readInt32@14348
            var cueId = this.i.readInt32();
            // readInt32@14348
            // readString@14349
            // readInt32@14348
            // readInt32@14348
            // readInt32@14348
            var cueSampleOffset = this.i.readInt32();
            // push@64
          }
        }
        // readInt32@14348
        var n = this.i.readInt32();
        if (0 > n) {
          break;
        }
        // read@14340
      }
    }
    // caught@2493
    // isOfType@387
    if (!isOfType(caught(thrown("Invalid chunk data length")).__exceptionMessage(), haxe.io.$Eof)) {
      throw thrown("Invalid chunk data length")
    }
    return {cuePoints: cuePoints, data: data, header: {bitsPerSample: bitsPerSample, blockAlign: blockAlign, byteRate: byteRate, channels: channels, format: format, samplingRate: samplingRate}};
  }
}

