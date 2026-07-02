// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$FrameCache extends hl.Class {

  dynamic function __constructor__(w: Int, h: Int, _: Int) {
    this.writeCursor = 0;
    this.readCursor = 0;
    // alloc_array@333
    // <none>@334
    this.frames = <none>(alloc_array([missing expr], 0));
    this.width = w;
    this.height = h;
    // alloc_array@333
    // <none>@334
    this.frames = <none>(alloc_array([missing expr], 0));
    while (size > 0) {
      var i = 0;
      i++;
      if (this.frames.length <= i) {
      }
      this.frames.array[i] = [missing expr];
    }
  }
}

class h2d.$Video extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onError == null) {
      // closure : onError@22371
      this.onError = this.onError;
    }
    if (this.onEnd == null) {
      // closure : onEnd@22372
      this.onEnd = this.onEnd;
    }
    this.hasThread = false;
    this.stopThread = false;
    this.frameCacheSize = 20;
    // __constructor__@3463
    __constructor__(this, parent);
    this.smooth = true;
  }
}

class h2d.Video extends h2d.Drawable {
  var webm: hl.video.Webm;
  var codec: other;
  var multithread: Bool;
  var cache: h2d.FrameCache;
  var frameCacheSize: Int;
  var stopThread: Bool;
  var hasThread: Bool;
  var texture: h3d.mat.Texture;
  var tile: h2d.Tile;
  var playTime: Float;
  var videoTime: Float;
  var frameReady: Bool;
  var loopVideo: Bool;
  var videoWidth: Int;
  var videoHeight: Int;
  var playing: Bool;
  var time: Float;

  dynamic function onEnd() {}

  dynamic function onError(_: <none>) {}

  static function __constructor__(parent: h2d.Video, _: h2d.Object) {
    if (this.onError == null) {
      // closure : onError@22371
      this.onError = this.onError;
    }
    if (this.onEnd == null) {
      // closure : onEnd@22372
      this.onEnd = this.onEnd;
    }
    this.hasThread = false;
    this.stopThread = false;
    this.frameCacheSize = 20;
    // __constructor__@3463
    __constructor__(this, parent);
    this.smooth = true;
  }

  function get_time(): Float {
    if (this.playing) {
      return sys_time() - this.playTime;
    }
    return 0;
  }

  function get_loop(): Bool {
    return this.loopVideo;
  }

  function set_loop(_: Bool): Bool {
    this.loopVideo = value;
    return value;
  }

  function dispose() {
    if (this.hasThread) {
      this.stopThread = true;
      while (this.stopThread) {
        // sys_sleep@486
        sys_sleep(0.01);
      }
      this.hasThread = false;
    }
    if (this.webm != null) {
      // close@22399
      this.webm.close();
      this.webm = null;
    }
    if (this.codec != null) {
      this.codec = null;
    }
    if (this.cache != null) {
      // dispose@22391
      this.cache.dispose();
    }
    this.cache = null;
    if (this.texture != null) {
      // dispose@2617
      this.texture.dispose();
      this.texture = null;
    }
    this.tile = null;
    this.videoWidth = 0;
    this.videoHeight = 0;
    this.time = 0;
    this.playing = false;
    this.frameReady = false;
  }

  function loadFile(onReady: <none>, _: Function) {
    // dispose@22376
    this.dispose();
    // fromFile@22400
    this.webm = fromFile(path);
    // start@22379
    this.start();
    if (onReady != null) {
      onReady();
    }
  }

  function loadResource(onReady: hxd.res.Resource, _: Function) {
    var e = res.entry;
    // closure : <none>@27557
    // fromReader@22401
    this.webm = fromReader(e.<none>, res.entry.<field9>());
    // set_availableSize@22394
    // start@22379
    this.start();
    if (onReady != null) {
      onReady();
    }
  }

  function start() {
    try {
      // init@22393
      this.webm.init();
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    if (e == null) {
    } else {
      // string@388
    }
    // __add__@21
    this.onError("Failed to init video : " + string(e));
    // createCodec@22398
    if (this.webm.createCodec() == null) {
    } else {
      if (this.webm.createCodec(). == null) {
        this.webm.createCodec(). = this.webm.createCodec();
      }
    }
    this.codec = this.webm.createCodec();
    if (this.codec == null) {
      // __add__@21
      this.onError("Can't create codec " + this.webm.videoCodec);
      return;
    }
    var w = 0;
    var h = 0;
    this.videoWidth = this.webm.width;
    this.videoHeight = this.webm.height;
    this.videoTime = 0;
    this.texture = new h3d.mat.Texture@340(this.videoWidth, this.videoHeight, null, null);
    this.tile = [missing expr];
    var multithread = if (this.frameCacheSize > 1) {
      true;
    } else {
      false;
    };
    if (multithread) {
    }
    this.cache = new h2d.FrameCache@5605(1, this.webm.width, this.webm.height);
    if (multithread) {
      // threadInit@22383
      this.threadInit();
      while (!this.cache.isFull()) {
        // isFull@22388
        // sys_sleep@486
        sys_sleep(0.01);
      }
    } else {
      // loadNextFrame@22381
      this.loadNextFrame();
    }
    this.playing = true;
    this.playTime = sys_time();
  }

  function draw(_: h2d.RenderContext) {
    if (this.tile != null) {
      // drawTile@3280
    }
  }

  function loadNextFrame() {
    // prepareFrame@22390
  }

  function sync(_: h2d.RenderContext) {
    if (!this.playing) {
      return;
    }
    // currentFrame@22385
    var frame = this.cache.currentFrame();
    if (frame != null) {
      if (frame.state == [unknown enum variant]) {
        this.playing = false;
      }
    }
    if (frame != null) {
      if (frame.state == [unknown enum variant]) {
        if (frame.time == 0) {
          this.videoTime = 0;
        }
        // uploadPixels@2616
        this.texture.uploadPixels(frame.pixels, null, null);
        this.videoTime = frame.time;
        // nextFrame@22386
        if (this.frameCacheSize <= 1) {
          // loadNextFrame@22381
          this.loadNextFrame();
        }
      }
    }
  }

  function threadInit() {
    if (this.hasThread) {
      return;
    }
    this.hasThread = true;
    // closure : <none>@27562
    // create@2856
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // getBoundsRec@3096
    this.getBoundsRec(relativeTo, out, forSize);
    if (this.tile != null) {
      // addBounds@3097
      addBounds(this, relativeTo, out, this.tile.dx, this.tile.dy, this.tile.width, this.tile.height);
    }
  }
}

class h2d.FrameCache {
  var frames: hl.types.ArrayObj;
  var readCursor: Int;
  var writeCursor: Int;
  var width: Int;
  var height: Int;

  static function __constructor__(size: h2d.FrameCache, w: Int, h: Int, _: Int) {
    this.writeCursor = 0;
    this.readCursor = 0;
    // alloc_array@333
    // <none>@334
    this.frames = <none>(alloc_array([missing expr], 0));
    this.width = w;
    this.height = h;
    // alloc_array@333
    // <none>@334
    this.frames = <none>(alloc_array([missing expr], 0));
    while (size > 0) {
      var i = 0;
      i++;
      if (this.frames.length <= i) {
      }
      this.frames.array[i] = [missing expr];
    }
  }

  function currentFrame(): other {
    if (this.frames == null) {
      return null;
    }
    if (this.frames.length <= this.readCursor) {
    }
    return this.frames.array[this.readCursor];
  }

  function nextFrame(): Bool {
    var nextCursor = this.readCursor + 1 % this.frames.length;
    if (this.frames.length <= this.readCursor) {
    }
    this.frames.array[this.readCursor].state = [unknown enum variant];
    this.readCursor = nextCursor;
    return true;
  }

  function frameBufferSize(): Int {
    if (this.readCursor > this.writeCursor) {
      return this.frames.length - this.readCursor + this.writeCursor;
    }
    return this.writeCursor - this.readCursor;
  }

  function isFull(): Bool {
    if (this.readCursor > this.writeCursor) {
      if (this.frames.length - 1 <= this.frames.length - this.readCursor + this.writeCursor) {
      }
      return false;
    }
    if (this.frames.length - 1 <= this.writeCursor - this.readCursor) {
    }
    return false;
  }

  function isEmpty(): Bool {
    if (this.readCursor == this.writeCursor) {
    }
    return false;
  }

  function prepareFrame(codec: hl.video.Webm, loop: other, _: Bool): other {
    if (this.frames.length <= this.writeCursor) {
    }
    if (this.frames.array[this.writeCursor].state != [unknown enum variant]) {
      return null;
    }
    var savedCursor = this.writeCursor;
    var f = if (this.frames.length <= this.writeCursor) {
      null;
    } else {
      this.frames.array[this.writeCursor];
    };
    // readFrame@22395
    var time = webm.readFrame(codec, f.pixels.bytes);
    if (time == null) {
      if (loop) {
        // rewind@22396
        webm.rewind();
        // readFrame@22395
        time = webm.readFrame(codec, f.pixels.bytes);
      } else {
        f.time = 0;
        f.state = [unknown enum variant];
        return f;
      }
    }
    f.time = time;
    f.state = [unknown enum variant];
    this.writeCursor++;
    this.writeCursor = this.writeCursor;
    if (this.frames.length <= this.writeCursor) {
      this.writeCursor = this.writeCursor % this.frames.length;
    }
    return f;
  }

  function dispose() {
    while (this.frames.length > 0) {
      if (this.frames.length <= 0) {
        var f = null;
      }
      f = this.frames.array[0];
      0++;
      // dispose@2916
      f.pixels.dispose();
    }
  }
}

static function <none>(offset: hxd.fs.FileEntry, len: Int, _: Int): haxe.io.Bytes {
  // alloc@350
  var buf = alloc(reg2);
  var n = offset.<field1>(buf, 0, len, reg2);
  return buf;
}

static function <none>(_: h2d.Video) {
  var first = true;
  var finished = false;
  while (!reg0.stopThread) {
    // isFull@22388
    if (!reg0.cache.isFull()) {
    }
    if (finished) {
      first = false;
      // sys_sleep@486
      sys_sleep(0.01);
    }
    var f = null;
    try {
      // prepareFrame@22390
      f = reg0.cache.prepareFrame(reg0.webm, reg0.codec, reg0.loopVideo);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    new dynobj@10325()["fileName"] = "h2d/Video.hx";
    new dynobj@10325()["lineNumber"] = 440;
    new dynobj@10325()["className"] = "h2d.Video";
    new dynobj@10325()["methodName"] = "threadInit";
    trace(e);
    if (!reg0.loopVideo) {
      if (f != null) {
      }
      if (f.state == [unknown enum variant]) {
        finished = true;
      }
    }
  }
  reg0.stopThread = false;
}

