// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$OggData extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Bytes) {
    this.bytes = bytes;
    // ogg_open@36724
    this.reader = ogg_open(bytes.b, bytes.length);
    if (this.reader == null) {
      // thrown@23
      throw thrown("Failed to decode OGG data")
    }
    var b = 0;
    var f = 0;
    var s = 0;
    var c = 0;
    // ogg_info@36726
    ogg_info(this.reader, b, f, s, c);
    this.channels = c;
    this.samples = s;
    this.sampleFormat = [unknown enum variant];
    this.samplingRate = f;
  }
}

class hxd.snd.OggData extends hxd.snd.Data {
  var bytes: haxe.io.Bytes;
  var reader: other;
  var currentSample: Int;

  static function __constructor__(bytes: hxd.snd.OggData, _: haxe.io.Bytes) {
    this.bytes = bytes;
    // ogg_open@36724
    this.reader = ogg_open(bytes.b, bytes.length);
    if (this.reader == null) {
      // thrown@23
      throw thrown("Failed to decode OGG data")
    }
    var b = 0;
    var f = 0;
    var s = 0;
    var c = 0;
    // ogg_info@36726
    ogg_info(this.reader, b, f, s, c);
    this.channels = c;
    this.samples = s;
    this.sampleFormat = [unknown enum variant];
    this.samplingRate = f;
  }

  function resample(format: Int, channels: other, _: Int): hxd.snd.Data {
    switch (format.constructorIndex) {
      default:
        // resample@20397
        return this.resample(rate, format, channels);
        if (channels == this.channels) {
          if (rate == this.samplingRate) {
            var g = new hxd.snd.OggData@31167(this.bytes);
            g.sampleFormat = format;
            return g;
          }
        }
        // resample@20397
        return this.resample(rate, format, channels);
    }
  }

  function decodeBuffer(outPos: haxe.io.Bytes, sampleStart: Int, sampleCount: Int, _: Int) {
    if (this.currentSample != sampleStart) {
      this.currentSample = sampleStart;
      // ogg_seek@36725
      if (!ogg_seek(this.reader, sampleStart)) {
        // thrown@23
        throw thrown("Invalid sample start")
      }
    }
    // getBytesPerSample@20400
    var bpp = this.getBytesPerSample();
    var output = out.b;
    // bytes_offset@344
    output = bytes_offset(output, outPos);
    switch (this.sampleFormat.constructorIndex) {
      default:
        // thrown@23
        throw thrown("assert")
        var format = 257;
      case 1:
        format = 2;
    }
    var bytesNeeded = sampleCount * bpp;
    while (bytesNeeded > 0) {
      // ogg_read@36727
      var read = ogg_read(this.reader, output, bytesNeeded, format);
      if (0 > read) {
        // thrown@23
        throw thrown("Failed to decode OGG data")
      }
      if (read == 0) {
        if (this.sampleFormat == [unknown enum variant]) {
        }
        // bytes_fill@340
        bytes_fill(output, 0, bytesNeeded, 0);
        break;
      }
      bytesNeeded = bytesNeeded - read;
      // bytes_offset@344
      output = bytes_offset(output, read);
    }
    this.currentSample = this.currentSample + sampleCount;
  }
}

