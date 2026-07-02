// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl.$ThreadAsyncLoader extends hl.Class {

  dynamic function __constructor__() {
    this.enabled = true;
    this.deque = _hx_new();
    this.lock = new sys.thread.Lock@315();
    // closure : threadLoop@16543
    // create@2856
    // closure : uploadTextures@16544
    // add@16267
    add(this.uploadTextures, null).isBlocking = false;
  }
}

class hxd.impl.ThreadAsyncLoader {
  var deque: other;
  var internalBuffer: haxe.io.Bytes;
  var lock: sys.thread.Lock;
  var currentTex: hxd.res.Image;
  var enabled: Bool;
  var : other;

  static function __constructor__(_: hxd.impl.ThreadAsyncLoader) {
    this.enabled = true;
    this.deque = _hx_new();
    this.lock = new sys.thread.Lock@315();
    // closure : threadLoop@16543
    // create@2856
    // closure : uploadTextures@16544
    // add@16267
    add(this.uploadTextures, null).isBlocking = false;
  }

  function threadLoop() {
    // event@19336
    event(-8, null);
    while (true) {
      // deque_pop@19324
      var t = deque_pop(this.deque, true);
      if (t.tex != null) {
        if (t.tex.t == null) {
          // isDepth@2619
          if (!t.tex.isDepth()) {
          }
          if (t.tex.realloc == null) {
          }
        }
      }
      if (true) {
        continue;
      }
      var inf = t.inf;
      switch (t.inf.dataFormat) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Unsupported texture data format " + t.inf.dataFormat)
          var pos = 128;
          if (inf.flags && 2 != 0) {
            pos = pos + 20;
          }
          var layer = 0;
          while (t.tex.t() > layer) {
            layer++;
            var baseWidth = inf.width << inf.mipOffset;
            var baseHeight = inf.height << inf.mipOffset;
            while (inf.mipLevels + inf.mipOffset > 0) {
              var mip = 0;
              mip++;
              var w = baseWidth >> mip;
              var h = baseHeight >> mip;
              if (w == 0) {
                w = 1;
              }
              if (h == 0) {
                h = 1;
              }
              // calcDataSize@2925
              var size = calcDataSize(w, h, inf.pixelFormat);
              pos = pos + size;
            }
          }
          size = pos;
        case 5:
          // calcDataSize@2925
          size = calcDataSize(inf.width, inf.height, inf.pixelFormat);
      }
      if (this.internalBuffer != null) {
      }
      if (size > this.internalBuffer.length) {
        // alloc@350
        this.internalBuffer = alloc(size);
      }
      if (t.entry.<field1>(this.internalBuffer, 0, 0, size) != size) {
        // thrown@23
        throw thrown("assert")
      }
      this.currentTex = t;
      // wait@2859
    }
  }

  function uploadTextures() {
    if (this.currentTex == null) {
      return;
    }
    // asyncLoad@7800
    this.currentTex.asyncLoad(this.internalBuffer);
    this.currentTex = null;
    // release@2860
    this.lock.release();
  }

  function load(_: hxd.res.Image) {
    // deque_add@19326
    deque_add(this.deque, img);
  }

  function isSupported(_: hxd.res.Image): Bool {
    if (this.enabled) {
      // getInfo@7796
      switch (t.getInfo().dataFormat) {
        default:
          return false;
          return true;
      }
    }
    return false;
  }
}

