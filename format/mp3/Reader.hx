// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.mp3.$Reader extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Input) {
    this.i = i;
    // set_bigEndian@14337
    this.bits = new format.tools.BitsInput@21400(i);
    this.samples = 0;
    this.sampleSize = 0;
    this.any_read = false;
  }
}

class format.mp3.Reader {
  var i: haxe.io.Input;
  var bits: format.tools.BitsInput;
  var version: Int;
  var samples: Int;
  var sampleSize: Int;
  var any_read: Bool;
  var id3v2_data: haxe.io.Bytes;
  var id3v2_version: Int;
  var id3v2_flags: Int;

  static function __constructor__(i: format.mp3.Reader, _: haxe.io.Input) {
    this.i = i;
    // set_bigEndian@14337
    this.bits = new format.tools.BitsInput@21400(i);
    this.samples = 0;
    this.sampleSize = 0;
    this.any_read = false;
  }

  function skipID3v2() {
    // readUInt16@14346
    this.id3v2_version = this.i.readUInt16();
    this.id3v2_flags = this.i.bigEndian();
    var size = this.i.bigEndian() && 127;
    size = size << 7 || this.i.bigEndian() && 127;
    size = size << 7 || this.i.bigEndian() && 127;
    size = size << 7 || this.i.bigEndian() && 127;
    // read@14340
    this.id3v2_data = this.i.read(size);
  }

  function seekFrame(): other {
    var found = false;
    try {
      while (true) {
        var b = this.i.bigEndian();
        if (!this.any_read) {
          this.any_read = true;
          if (b == 73) {
            b = this.i.bigEndian();
            if (b == 68) {
              b = this.i.bigEndian();
              if (b == 51) {
                // skipID3v2@28674
                this.skipID3v2();
              }
            }
          }
        }
        if (b == 255) {
          this.bits.nbits = 0;
          // readBits@28680
          b = this.bits.readBits(3);
          if (b == 7) {
            return [unknown enum variant];
          }
        }
      }
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), haxe.io.$Eof)) {
      return [unknown enum variant];
    }
    throw [missing expr]
    return null;
  }

  function readFrames(): hl.types.ArrayObj {
    var frames = new hl.types.ArrayObj@45();
    while (true) {
      // seekFrame@28675
      var ft = this.seekFrame();
      if (ft == [unknown enum variant]) {
        break;
      }
      switch (ft.constructorIndex) {
        case 0:
          // readFrame@28678
          var f = this.readFrame();
          if (f != null) {
            // push@64
          }
        case 1:
      }
    }
    return frames;
  }

  function readFrameHeader(): other {
    // readBits@28680
    var version = this.bits.readBits(2);
    // readBits@28680
    var layer = this.bits.readBits(2);
    // readBit@28681
    var hasCrc = !this.bits.readBit();
    if (version != format.mp3.$MPEG.Reserved) {
    }
    if (layer == format.mp3.$CLayer.LReserved) {
      return null;
    }
    // readBits@28680
    var bitrateIdx = this.bits.readBits(4);
    // getBitrate@28684
    var bitrate = getBitrate(version, layer, bitrateIdx);
    // readBits@28680
    var samplingRateIdx = this.bits.readBits(2);
    // getSamplingRate@28685
    var samplingRate = getSamplingRate(version, samplingRateIdx);
    // readBit@28681
    var isPadded = this.bits.readBit();
    // readBit@28681
    var privateBit = this.bits.readBit();
    if (bitrate != [unknown enum variant]) {
      if (bitrate != [unknown enum variant]) {
      }
    }
    if (samplingRate == [unknown enum variant]) {
      return null;
    }
    // readBits@28680
    var channelMode = this.bits.readBits(2);
    // readBit@28681
    var isIntensityStereo = this.bits.readBit();
    // readBit@28681
    var isMSStereo = this.bits.readBit();
    // readBit@28681
    var isCopyrighted = this.bits.readBit();
    // readBit@28681
    var isOriginal = this.bits.readBit();
    // readBits@28680
    var emphasis = this.bits.readBits(2);
    var crc16 = 0;
    if (hasCrc) {
      // readUInt16@14346
      crc16 = this.i.readUInt16();
    }
    // num2Enum@28660
    // num2Enum@28668
    // num2Enum@28670
    // num2Enum@28672
    return {bitrate: bitrate, channelMode: num2Enum(channelMode), crc16: crc16, emphasis: num2Enum(emphasis), hasCrc: hasCrc, isCopyrighted: isCopyrighted, isIntensityStereo: isIntensityStereo, isMSStereo: isMSStereo, isOriginal: isOriginal, isPadded: isPadded, layer: num2Enum(layer), privateBit: privateBit, samplingRate: samplingRate, version: num2Enum(version)};
  }

  function readFrame(): other {
    // readFrameHeader@28677
    var header = this.readFrameHeader();
    if (header != null) {
      // isInvalidFrameHeader@28686
    }
    if (isInvalidFrameHeader(header)) {
      return null;
    }
    try {
      // getSampleDataSizeHdr@28687
      // read@14340
      var data = this.i.read(getSampleDataSizeHdr(header));
      // getSampleCountHdr@28688
      this.samples = this.samples + getSampleCountHdr(header);
      this.sampleSize = this.sampleSize + data.length;
      return {data: data, header: header};
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), haxe.io.$Eof)) {
      return null;
    }
    throw [missing expr]
  }

  function read(): other {
    // readFrames@28676
    var fs = this.readFrames();
    if (this.id3v2_data == null) {
    }
    return {frames: fs, id3v2: {data: this.id3v2_data, flagByte: this.id3v2_flags, versionBytes: this.id3v2_version}, sampleCount: this.samples, sampleSize: this.sampleSize};
  }
}

