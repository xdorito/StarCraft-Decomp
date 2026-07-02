// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.video.$Webm extends hl.Class {

  dynamic function __constructor__() {
    this.isInit = false;
    this.reachedEos = false;
    this.blockFrameIndex = 0;
  }

  dynamic function fromFile(): hl.video.Webm {
    var webm = new hl.video.Webm@4655();
    // toUtf8@11
    // webm_open_file@31327
    webm.reader = webm_open_file(file.toUtf8());
    if (webm.reader == null) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("File " + file + " doesn't exists")
    }
    // init@22393
    webm.init();
    return webm;
  }

  dynamic function fromReader(fullSize: Int): hl.video.Webm {
    var webm = new hl.video.Webm@4655();
    // closure : <none>@31329
    // webm_open_buffer@31328
    webm.reader = webm_open_buffer(onRead.<none>, fullSize);
    if (webm.reader == null) {
      // thrown@23
      throw thrown("Failed to open webm buffer")
    }
    return webm;
  }
}

class hl.video.Webm {
  var reader: other;
  var segment: other;
  var cluster: other;
  var blockEntry: other;
  var block: other;
  var blockFrameIndex: Int;
  var videoTrack: other;
  var videoCodec: <none>;
  var width: Int;
  var height: Int;
  var reachedEos: Bool;
  var isInit: Bool;

  static function __constructor__(_: hl.video.Webm) {
    this.isInit = false;
    this.reachedEos = false;
    this.blockFrameIndex = 0;
  }

  static function fromFile(file: <none>): hl.video.Webm {
    var webm = new hl.video.Webm@4655();
    // toUtf8@11
    // webm_open_file@31327
    webm.reader = webm_open_file(file.toUtf8());
    if (webm.reader == null) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("File " + file + " doesn't exists")
    }
    // init@22393
    webm.init();
    return webm;
  }

  static function fromReader(onRead: Function, fullSize: Int): hl.video.Webm {
    var webm = new hl.video.Webm@4655();
    // closure : <none>@31329
    // webm_open_buffer@31328
    webm.reader = webm_open_buffer(onRead.<none>, fullSize);
    if (webm.reader == null) {
      // thrown@23
      throw thrown("Failed to open webm buffer")
    }
    return webm;
  }

  function init() {
    // webm_segment_create@31332
    this.segment = webm_segment_create(this.reader);
    if (this.segment == null) {
      // thrown@23
      throw thrown("Can't open mkv segment : bad format ?")
    }
    // webm_segment_get_tracks@31333
    while (webm_segment_get_tracks(this.segment).length > 0) {
      var t = webm_segment_get_tracks(this.segment)[0];
      0++;
      // webm_track_get_type@31348
      if (webm_track_get_type(t) == 1) {
        this.videoTrack = t;
        var w = 0;
        var h = 0;
        // webm_track_get_size@31350
        this.width = w;
        this.height = h;
      }
    }
    if (this.videoTrack == null) {
      // thrown@23
      throw thrown("No video track found")
    }
    // webm_track_get_codec_id@31349
    // fromUTF8@19
    this.videoCodec = fromUTF8(webm_track_get_codec_id(this.videoTrack));
    if (this.videoCodec == null) {
      // thrown@23
      throw thrown("Invalid codec")
    }
    // webm_segment_get_first@31334
    this.cluster = webm_segment_get_first(this.segment);
    if (this.cluster == null) {
      // thrown@23
      throw thrown("Video track cluster can't be found")
    }
    this.isInit = true;
  }

  function set_availableSize(_: Int): Int {
    // webm_buffer_set_available_size@31330
    return size;
  }

  function readFrame(buffer: other, _: haxe.io.Bytes): other {
    // readMkvFrame@22397
    var frame = this.readMkvFrame();
    if (frame == null) {
      return null;
    }
    return frame.time;
  }

  function rewind() {
    this.blockEntry = null;
    this.block = null;
    this.blockFrameIndex = 0;
    this.reachedEos = false;
    // webm_segment_get_first@31334
    this.cluster = webm_segment_get_first(this.segment);
    if (this.cluster == null) {
      // thrown@23
      throw thrown("Video track cluster can't be found")
    }
  }

  function readMkvFrame(): other {
    if (this.reader != null) {
    }
    if (this.reachedEos) {
      return null;
    }
    var blockEntryEos = false;
    while (true) {
      var getNewBlock = false;
      if (this.blockEntry == null) {
        if (!blockEntryEos) {
          // webm_cluster_get_first@31336
          this.blockEntry = webm_cluster_get_first(this.cluster);
          if (this.blockEntry == null) {
            // thrown@23
            throw thrown("got null block")
          }
          getNewBlock = true;
        }
      }
      if (!blockEntryEos) {
        // webm_blockentry_eos@31339
      }
      if (webm_blockentry_eos(this.blockEntry)) {
        // webm_segment_get_next@31335
        this.cluster = webm_segment_get_next(this.segment, this.cluster);
        if (this.cluster != null) {
          // webm_cluster_eos@31338
        }
        if (webm_cluster_eos(this.cluster)) {
          this.reachedEos = true;
          return null;
        }
        // webm_cluster_get_first@31336
        this.blockEntry = webm_cluster_get_first(this.cluster);
        blockEntryEos = false;
        getNewBlock = true;
      }
      if (this.block != null) {
        // webm_block_get_frame_count@31341
        if (this.blockFrameIndex != webm_block_get_frame_count(this.block)) {
          // webm_block_get_track_number@31342
          // webm_track_get_number@31347
        }
      }
      if (webm_block_get_track_number(this.block) != webm_track_get_number(this.videoTrack)) {
        // webm_cluster_get_next@31337
        this.blockEntry = webm_cluster_get_next(this.cluster, this.blockEntry);
        if (this.blockEntry != null) {
          // webm_blockentry_eos@31339
        }
        if (webm_blockentry_eos(this.blockEntry)) {
          blockEntryEos = true;
          if (!blockEntryEos) {
            // webm_block_get_track_number@31342
            // webm_track_get_number@31347
            if (webm_block_get_track_number(this.block) == webm_track_get_number(this.videoTrack)) {
              break;
            }
          }
          continue;
        }
        getNewBlock = true;
      }
      if (getNewBlock) {
        // webm_blockentry_get_block@31340
        this.block = webm_blockentry_get_block(this.blockEntry);
        if (this.block == null) {
          return null;
        }
        this.blockFrameIndex = 0;
      }
      if (!blockEntryEos) {
        // webm_block_get_track_number@31342
        // webm_track_get_number@31347
        if (webm_block_get_track_number(this.block) == webm_track_get_number(this.videoTrack)) {
          break;
        }
      }
    }
    // webm_block_get_frame_length@31344
    var len = webm_block_get_frame_length(this.block, this.blockFrameIndex);
    reg17++;
    this.blockFrameIndex = reg17;
    // webm_block_get_frame@31343
    var buf = webm_block_get_frame(this.block, this.reader, this.blockFrameIndex);
    // webm_block_get_time@31345
    return {data: new haxe.io.Bytes@51(buf, len), time: webm_block_get_time(this.block, this.cluster) / 1000000000};
  }

  function createCodec(): hl.video.AV1 {
    if (this.videoCodec == "V_AV1") {
      return new hl.video.AV1@19678();
    }
    // __add__@21
    // thrown@23
    throw thrown(this.videoCodec + " not implemented")
  }

  function close() {
    if (this.reader == null) {
      return;
    }
    // webm_close@31331
    webm_close(this.reader);
    this.reader = null;
  }
}

static function <none>(offset: Function, length: Int, data: Int, _: hl.Bytes): Int {
  var bytes = offset(length, data);
  if (bytes == null) {
    return -1;
  }
  var src = bytes.b;
  // bytes_blit@28
  bytes_blit(reg3, 0, src, 0, data);
  return 0;
}

