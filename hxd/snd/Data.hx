// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.Data {
  var samples: Int;
  var samplingRate: Int;
  var sampleFormat: other;
  var channels: Int;

  static function formatBytes(format: other): Int {
    switch (format.constructorIndex) {
      case 0:
        return 1;
        return 2;
        return 4;
    }
    return 0;
  }

  function isLoading(): Bool {
    return false;
  }

  function decode(outPos: haxe.io.Bytes, sampleStart: Int, sampleCount: Int, _: Int) {
    // getBytesPerSample@20400
    var bpp = this.getBytesPerSample();
    if (0 <= sampleStart) {
      if (0 <= sampleCount) {
        if (0 <= outPos) {
        }
      }
    }
    if (outPos + sampleCount * bpp > out.length) {
      // itos@24
      // __alloc__@16
      // __add__@21
      var s = "sampleStart = " + sampleStart;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      s = s + " sampleCount = " + sampleCount;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      s = s + " outPos = " + outPos;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      s = s + " bpp = " + bpp;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      s = s + " out.length = " + out.length;
      // thrown@23
      throw thrown(s)
    }
    if (this.samples <= reg7 + reg7) {
      var count = 0;
      if (this.samples > reg7) {
        count = this.samples - reg7;
        this.decodeBuffer(out, reg7, reg7, count);
      }
      // fill@354
      out.fill(reg7 + count * reg7, reg7 - count * reg7, 0);
      return;
    }
    this.decodeBuffer(out, reg7, reg7, reg7);
  }

  function resample(format: Int, channels: other, _: Int): hxd.snd.Data {
    if (this.sampleFormat == format) {
      if (this.samplingRate == rate) {
        if (this.channels == channels) {
          return this;
        }
      }
    }
    // math_ceil@621
    var newSamples = math_ceil(this.samples * rate / this.samplingRate);
    // getBytesPerSample@20400
    var bpp = this.getBytesPerSample();
    // alloc@350
    var data = alloc(bpp * this.samples);
    this.decodeBuffer(data, 0, 0, this.samples);
    switch (format.constructorIndex) {
      case 0:
      case 1:
      case 2:
    }
    // alloc@350
    var out = alloc(channels * newSamples * 4);
    // resampleBuffer@20398
    resampleBuffer(this, out, 0, data, 0, rate, format, channels, this.samples);
    data = new hxd.snd.WavData@31168(null);
    data.channels = channels;
    data.samples = newSamples;
    data.sampleFormat = format;
    data.samplingRate = rate;
    data.rawData = out;
    return data;
  }

  function resampleBuffer(outPos: haxe.io.Bytes, input: Int, inPos: haxe.io.Bytes, rate: Int, format: Int, channels: other, samples: Int, _: Int) {
    // getBytesPerSample@20400
    var bpp = this.getBytesPerSample();
    // math_ceil@621
    var newSamples = math_ceil(samples * rate / this.samplingRate);
    var resample = if (samples != newSamples) {
      true;
    } else {
      false;
    };
    if (!resample) {
      if (this.sampleFormat == [unknown enum variant]) {
        if (format == [unknown enum variant]) {
          if (channels == 1) {
            if (this.channels == 2) {
              var r = inPos;
              var w = outPos;
              var i = 0;
              while (samples > i) {
                i++;
                if (input.length <= r + 1) {
                  var sl = 0;
                }
                sl = sl;
                r = r + 2;
                if (input.length <= r + 1) {
                  var sr = 0;
                }
                sr = sr;
                r = r + 2;
                if (32768 <= sl ^ sr) {
                  if (sl && 32768 != 0) {
                    sl = sl || -65536;
                  }
                  if (sr && 32768 != 0) {
                    sr = sr || -65536;
                  }
                  var s = sl + sr >> 1 && 65535;
                }
                s = sl + sr >> 1;
                if (out.length <= w + 1) {
                  // thrown@23
                  throw thrown([unknown enum variant])
                }
                w = w + 2;
              }
              return;
            }
          }
        }
      }
    }
    var srcChannels = this.channels;
    var commonChannels = if (srcChannels > channels) {
      channels;
    } else {
      srcChannels;
    };
    var extraChannels = commonChannels - commonChannels;
    var sval = 0;
    var ival = 0;
    while (newSamples > 0) {
      i = 0;
      i++;
      var targetSample = i / reg24 - 1 * reg22 - 1;
      var isample = targetSample;
      var offset = targetSample - isample;
      var srcPos = r + isample * bpp;
      if (isample == reg22 - 1) {
        resample = false;
      }
      var k = 0;
      while (commonChannels > k) {
        k++;
        var sval2 = 0;
        switch (this.sampleFormat.constructorIndex) {
          case 0:
            // get@351
            var sval1 = input.get(srcPos) / 255;
            if (resample) {
              // get@351
              sval2 = input.get(srcPos + bpp) / 255;
            }
            srcPos++;
          case 1:
            if (input.length <= srcPos + 1) {
            }
            if (reg35 && 32768 == 0) {
            }
            sval1 = reg39 || -65536 / 32768;
            if (resample) {
              if (input.length <= srcPos + bpp + 1) {
              }
              if (reg40 && 32768 == 0) {
              }
              sval2 = reg41 || -65536 / 32768;
            }
            srcPos = srcPos + 2;
          case 2:
            // getFloat@358
            sval1 = input.getFloat(srcPos);
            if (resample) {
              // getFloat@358
              sval2 = input.getFloat(srcPos + bpp);
            }
            srcPos = srcPos + 4;
        }
        if (resample) {
        }
        sval = sval1;
        switch (format.constructorIndex) {
          case 0:
            ival = sval + 1 * 128;
            if (ival > 255) {
              ival = 255;
            }
            reg35++;
            // set@352
            out.set(w, ival);
          case 1:
            ival = sval + 1 * 128 * 32768;
            if (ival > 32767) {
              ival = 32767;
            }
            ival = ival && 65535;
            if (out.length <= reg35 + 1) {
              // thrown@23
              throw thrown([unknown enum variant])
            }
            outPos = reg35 + 2;
          case 2:
            // setFloat@360
            out.setFloat(outPos, sval + 1 * 128 * 32768);
            outPos = outPos + 4;
        }
      }
      i = 0;
      while (extraChannels > i) {
        i++;
        switch (format.constructorIndex) {
          case 0:
            reg35++;
            // set@352
            out.set(outPos, ival);
          case 1:
            if (out.length <= reg35 + 1) {
              // thrown@23
              throw thrown([unknown enum variant])
            }
            outPos = reg35 + 2;
          case 2:
            // setFloat@360
            out.setFloat(outPos, sval);
            outPos = outPos + 4;
        }
      }
    }
  }

  function decodeBuffer(outPos: haxe.io.Bytes, sampleStart: Int, sampleCount: Int, _: Int) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function getBytesPerSample(): Int {
    switch (this.sampleFormat.constructorIndex) {
      case 0:
      case 1:
      case 2:
    }
    return this.channels * 4;
  }

  function load(_: Function) {
    onEnd();
  }

  function get_duration(): Float {
    return this.samples / this.samplingRate;
  }
}

class hxd.snd.$Data extends hl.Class {

  dynamic function formatBytes(): Int {
    switch (format.constructorIndex) {
      case 0:
        return 1;
        return 2;
        return 4;
    }
    return 0;
  }
}

