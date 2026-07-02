// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$Mp3Data extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Bytes) {
    // read@28679
    var mp = new format.mp3.Reader@21399(new haxe.io.BytesInput@10629(bytes, null, null)).read();
    this.samples = mp.sampleCount;
    if (mp.frames.length <= 0) {
    }
    var frame = mp.frames.array[0].data;
    var lame = -1;
    while (frame.length - 24 > 0) {
      var i = 0;
      i++;
      // get@351
      if (frame.get(i) == 76) {
        // get@351
        if (frame.get(i + 1) == 65) {
          // get@351
          if (frame.get(i + 2) == 77) {
            // get@351
            if (frame.get(i + 3) == 69) {
              lame = i;
              break;
            }
          }
        }
      }
    }
    if (0 <= lame) {
      // get@351
      // get@351
      // get@351
      var startEnd = frame.get(lame + 21) << 16 || frame.get(lame + 22) << 8 || frame.get(lame + 23);
      var start = startEnd >> 12;
      var end = startEnd && 4095;
      this.samples = this.samples - start + end + 1152;
    }
    if (mp.frames.length <= 0) {
    }
    var header = mp.frames.array[0].header;
    this.sampleFormat = [unknown enum variant];
    // srEnum2Num@28662
    this.samplingRate = srEnum2Num(header.samplingRate);
    if (header.channelMode == [unknown enum variant]) {
    }
    this.channels = 2;
    this.bytes = bytes;
    this.frameOffsets = new hl.types.ArrayBytes_Int@28();
    // getSampleCountHdr@28688
    this.samplesPerFrame = getSampleCountHdr(header);
    var byteInput = new haxe.io.BytesInput@10629(bytes, null, null);
    var reader = new format.mp3.Reader@21399(byteInput);
    var totalSamples = 0;
    while (true) {
      // seekFrame@28675
      var ft = reader.seekFrame();
      if (ft != [unknown enum variant]) {
        break;
      }
      var headerPos = byteInput.pos - 2;
      // readFrameHeader@28677
      header = reader.readFrameHeader();
      if (header != null) {
        // isInvalidFrameHeader@28686
        if (!isInvalidFrameHeader(header)) {
          // getSampleDataSizeHdr@28687
          var len = getSampleDataSizeHdr(header);
          if (len <= byteInput.totlen - byteInput.pos) {
            // push@302
            // getSampleCountHdr@28688
            totalSamples = totalSamples + getSampleCountHdr(header);
            // set_position@16664
          }
        }
      }
    }
    // alloc@350
    this.frame = alloc(1152 * this.channels * 4);
    this.currentSample = -1;
    this.currentFrame = -1;
    this.reader = mp3_open();
  }
}

class hxd.snd.Mp3Data extends hxd.snd.Data {
  var bytes: haxe.io.Bytes;
  var frameOffsets: hl.types.ArrayBytes_Int;
  var samplesPerFrame: Int;
  var reader: other;
  var frame: haxe.io.Bytes;
  var currentFrame: Int;
  var currentSample: Int;

  static function __constructor__(bytes: hxd.snd.Mp3Data, _: haxe.io.Bytes) {
    // read@28679
    var mp = new format.mp3.Reader@21399(new haxe.io.BytesInput@10629(bytes, null, null)).read();
    this.samples = mp.sampleCount;
    if (mp.frames.length <= 0) {
    }
    var frame = mp.frames.array[0].data;
    var lame = -1;
    while (frame.length - 24 > 0) {
      var i = 0;
      i++;
      // get@351
      if (frame.get(i) == 76) {
        // get@351
        if (frame.get(i + 1) == 65) {
          // get@351
          if (frame.get(i + 2) == 77) {
            // get@351
            if (frame.get(i + 3) == 69) {
              lame = i;
              break;
            }
          }
        }
      }
    }
    if (0 <= lame) {
      // get@351
      // get@351
      // get@351
      var startEnd = frame.get(lame + 21) << 16 || frame.get(lame + 22) << 8 || frame.get(lame + 23);
      var start = startEnd >> 12;
      var end = startEnd && 4095;
      this.samples = this.samples - start + end + 1152;
    }
    if (mp.frames.length <= 0) {
    }
    var header = mp.frames.array[0].header;
    this.sampleFormat = [unknown enum variant];
    // srEnum2Num@28662
    this.samplingRate = srEnum2Num(header.samplingRate);
    if (header.channelMode == [unknown enum variant]) {
    }
    this.channels = 2;
    this.bytes = bytes;
    this.frameOffsets = new hl.types.ArrayBytes_Int@28();
    // getSampleCountHdr@28688
    this.samplesPerFrame = getSampleCountHdr(header);
    var byteInput = new haxe.io.BytesInput@10629(bytes, null, null);
    var reader = new format.mp3.Reader@21399(byteInput);
    var totalSamples = 0;
    while (true) {
      // seekFrame@28675
      var ft = reader.seekFrame();
      if (ft != [unknown enum variant]) {
        break;
      }
      var headerPos = byteInput.pos - 2;
      // readFrameHeader@28677
      header = reader.readFrameHeader();
      if (header != null) {
        // isInvalidFrameHeader@28686
        if (!isInvalidFrameHeader(header)) {
          // getSampleDataSizeHdr@28687
          var len = getSampleDataSizeHdr(header);
          if (len <= byteInput.totlen - byteInput.pos) {
            // push@302
            // getSampleCountHdr@28688
            totalSamples = totalSamples + getSampleCountHdr(header);
            // set_position@16664
          }
        }
      }
    }
    // alloc@350
    this.frame = alloc(1152 * this.channels * 4);
    this.currentSample = -1;
    this.currentFrame = -1;
    this.reader = mp3_open();
  }

  function decodeBuffer(outPos: haxe.io.Bytes, sampleStart: Int, sampleCount: Int, _: Int) {
    if (this.currentSample != sampleStart) {
      // math_floor@619
      var targetFrame = math_floor(sampleStart / this.samplesPerFrame);
      if (targetFrame != this.currentFrame) {
        // math_floor@619
        this.currentFrame = math_floor(sampleStart / this.samplesPerFrame);
        if (this.frameOffsets.length <= math_floor(sampleStart / this.samplesPerFrame)) {
        }
        // mp3_decode_frame@36723
      }
      this.currentSample = sampleStart;
    }
    var frameStart = this.currentFrame * this.samplesPerFrame;
    if (this.currentSample != frameStart) {
      var writeSamples = this.samplesPerFrame - this.currentSample - frameStart;
      var offset = this.currentSample - frameStart * 4 * this.channels;
      // blit@353
      blit(out, outPos, this.frame, offset, this.frame.length - offset);
      outPos = outPos + this.frame.length - offset;
      sampleCount = sampleCount - writeSamples;
      this.currentSample = this.currentSample + writeSamples;
      this.currentFrame = this.currentFrame + 1;
      if (this.frameOffsets.length <= this.currentFrame + 1) {
      }
      // mp3_decode_frame@36723
    }
    writeSamples = this.samplesPerFrame;
    offset = this.samplesPerFrame * 4 * this.channels;
    while (sampleCount > writeSamples) {
      // blit@353
      blit(out, outPos, this.frame, 0, this.frame.length);
      outPos = outPos + offset;
      sampleCount = sampleCount - writeSamples;
      this.currentSample = this.currentSample + writeSamples;
      this.currentFrame = this.currentFrame + 1;
      if (this.frameOffsets.length <= this.currentFrame + 1) {
      }
      // mp3_decode_frame@36723
    }
    if (sampleCount > 0) {
      // blit@353
      blit(out, outPos, this.frame, 0, sampleCount * 4 * this.channels);
      this.currentSample = this.currentSample + sampleCount;
    }
  }

  function seekFrame(_: Int) {
    this.currentFrame = to;
    if (this.frameOffsets.length <= to) {
    }
    // mp3_decode_frame@36723
  }
}

