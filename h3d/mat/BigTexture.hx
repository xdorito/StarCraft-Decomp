// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat._BigTexture.$QuadTree extends hl.Class {

  dynamic function __constructor__(y: Int, w: Int, h: Int, _: Int) {
    this.x = x;
    this.y = y;
    this.width = w;
    this.height = h;
  }
}

class h3d.mat.$BigTexture extends hl.Class {

  dynamic function __constructor__(size: Int, bgColor: Int, _: other) {
    bgColor = if (bgColor == null) {
      -8355585;
    } else {
      bgColor;
    };
    if (this.onPixelsReady == null) {
      // closure : onPixelsReady@29948
      this.onPixelsReady = this.onPixelsReady;
    }
    this.id = id;
    this.size = size;
    this.bgColor = bgColor;
    this.space = new h3d.mat._BigTexture.QuadTree@22847(0, 0, size, size);
    this.tex = new h3d.mat.Texture@340(1, 1, null, null);
    // closure : rebuild@29941
    this.pending = null;
  }
}

class h3d.mat.$BigTextureElement extends hl.Class {

  dynamic function __constructor__(q: h3d.mat.BigTexture, du: h3d.mat._BigTexture.QuadTree, dv: Float, su: Float, sv: Float, _: Float) {
    this.t = t;
    this.q = q;
    this.du = du;
    this.dv = dv;
    this.su = su;
    this.sv = sv;
  }
}

class h3d.mat.BigTextureElement {
  var t: h3d.mat.BigTexture;
  var q: h3d.mat._BigTexture.QuadTree;
  var du: Float;
  var dv: Float;
  var su: Float;
  var sv: Float;

  static function __constructor__(t: h3d.mat.BigTextureElement, q: h3d.mat.BigTexture, du: h3d.mat._BigTexture.QuadTree, dv: Float, su: Float, sv: Float, _: Float) {
    this.t = t;
    this.q = q;
    this.du = du;
    this.dv = dv;
    this.su = su;
    this.sv = sv;
  }

  function get_width(): Int {
    return this.q.width;
  }

  function get_height(): Int {
    return this.q.height;
  }

  function set(_: hxd.res.Image) {
    if (this.q.texture == tex) {
      return;
    }
    this.q.texture = tex;
    this.t.isDone = false;
    if (tex != null) {
      // closure : rebuild@29941
      // watch@4615
      tex.watch(this.t.rebuild);
    }
  }

  function setAlpha(_: hxd.res.Image) {
    if (this.q.alphaChannel == tex) {
      return;
    }
    this.q.alphaChannel = tex;
    this.t.isDone = false;
    if (tex != null) {
      // closure : rebuild@29941
      // watch@4615
      tex.watch(this.t.rebuild);
    }
  }
}

class h3d.mat.BigTexture {
  var id: Int;
  var tex: h3d.mat.Texture;
  var loadCount: Int;
  var size: Int;
  var space: h3d.mat._BigTexture.QuadTree;
  var allPixels: hxd.Pixels;
  var isDone: Bool;
  var pending: hl.types.ArrayObj;
  var waitTimer: haxe.Timer;
  var lastEvent: Float;
  var bgColor: Int;

  dynamic function onPixelsReady(_: hxd.Pixels) {}

  static function __constructor__(id: h3d.mat.BigTexture, size: Int, bgColor: Int, _: other) {
    bgColor = if (bgColor == null) {
      -8355585;
    } else {
      bgColor;
    };
    if (this.onPixelsReady == null) {
      // closure : onPixelsReady@29948
      this.onPixelsReady = this.onPixelsReady;
    }
    this.id = id;
    this.size = size;
    this.bgColor = bgColor;
    this.space = new h3d.mat._BigTexture.QuadTree@22847(0, 0, size, size);
    this.tex = new h3d.mat.Texture@340(1, 1, null, null);
    // closure : rebuild@29941
    this.pending = null;
  }

  function dispose() {
    if (this.tex != null) {
      // dispose@2617
      this.tex.dispose();
      this.tex = null;
    }
    if (this.allPixels != null) {
      // dispose@2916
      this.allPixels.dispose();
      this.allPixels = null;
    }
    // alloc_array@333
    // <none>@334
    this.pending = <none>(alloc_array([missing expr], 0));
    if (this.waitTimer != null) {
      // stop@2829
      this.waitTimer.stop();
      this.waitTimer = null;
    }
    this.isDone = false;
    this.space = null;
  }

  function findBest(w: h3d.mat._BigTexture.QuadTree, h: Int, _: Int): h3d.mat._BigTexture.QuadTree {
    if (q != null) {
      if (w <= q.width) {
      }
    }
    if (h > q.height) {
      return null;
    }
    if (!q.used) {
      return q;
    }
    // findBest@29938
    var b = this.findBest(q.tr, w, h);
    // findBest@29938
    var b2 = this.findBest(q.tl, w, h);
    if (b != null) {
    }
    if (b2 != null) {
      if (b.width * b.height > b2.width * b2.height) {
        b = b2;
      }
    }
    // findBest@29938
    b2 = this.findBest(q.bl, w, h);
    if (b != null) {
    }
    if (b2 != null) {
      if (b.width * b.height > b2.width * b2.height) {
        b = b2;
      }
    }
    // findBest@29938
    b2 = this.findBest(q.br, w, h);
    if (b != null) {
    }
    if (b2 != null) {
      if (b.width * b.height > b2.width * b2.height) {
        b = b2;
      }
    }
    return b;
  }

  function split(sw: h3d.mat._BigTexture.QuadTree, sh: Int, rw: Int, rh: Int, _: Int): h3d.mat._BigTexture.QuadTree {
    if (sw <= q.width) {
    }
    if (sh > q.height) {
      q.used = true;
      if (q.width == rw) {
        if (q.height == rh) {
          return q;
        }
      }
      return q.tl;
    }
    var qw = q.width >> 1;
    var qh = q.height >> 1;
    return q.tl;
  }

  function allocPos(h: Int, _: Int): h3d.mat._BigTexture.QuadTree {
    // findBest@29938
    var q = this.findBest(this.space, w, h);
    if (q == null) {
      return null;
    }
    var w2 = 1;
    var h2 = 1;
    while (w > w2) {
      w2 = w2 << 1;
    }
    while (h > h2) {
      h2 = h2 << 1;
    }
    // split@29939
    return split(this, q, w2 << 1, h2 << 1, w, h);
  }

  function rebuild() {
    var old = this.space;
    var oldT = this.tex;
    this.tex = null;
    // dispose@29937
    this.dispose();
    this.tex = oldT;
    this.space = old;
    // done@29949
    this.done();
  }

  function add(_: hxd.res.Image): h3d.mat.BigTextureElement {
    // getInfo@7796
    var tsize = t.getInfo();
    // allocPos@29940
    var q = this.allocPos(tsize.width, tsize.height);
    if (q == null) {
      return null;
    }
    var e = new h3d.mat.BigTextureElement@22845(this, q, q.x / this.size, q.y / this.size, tsize.width / this.size, tsize.height / this.size);
    e = new h3d.mat.BigTextureElement@22845(t);
    return e;
  }

  function addEmpty(height: Int, _: Int): h3d.mat.BigTextureElement {
    // allocPos@29940
    var q = this.allocPos(width, height);
    if (q == null) {
      return null;
    }
    var e = new h3d.mat.BigTextureElement@22845(this, q, q.x / this.size, q.y / this.size, width / this.size, height / this.size);
    return e;
  }

  function uploadPixels(x: hxd.Pixels, y: Int, alphaChannel: Int, _: Bool) {
    var bpp = this.allPixels.bytesPerPixel;
    if (alphaChannel) {
      // getChannelOffset@2928
      var alphaPos = getChannelOffset(this.allPixels.innerFormat, 3);
      // getChannelOffset@2928
      var srcRedPos = getChannelOffset(pixels.innerFormat, 0);
      var srcBpp = pixels.bytesPerPixel;
      var offset = pixels.offset;
      while (pixels.height > 0) {
        var dy = 0;
        dy++;
        var w = x + y + dy * this.size * bpp + alphaPos;
        var r = dy * pixels.width * srcBpp + srcRedPos + offset;
        var dx = 0;
        while (pixels.width > dx) {
          dx++;
          // get@351
          // set@352
          this.allPixels.bytes.set(w, pixels.bytes.get(r));
          w = w + bpp;
          r = r + srcBpp;
        }
      }
    } else {
      // convert@2911
      pixels.convert(this.allPixels.innerFormat);
      offset = pixels.offset;
      while (pixels.height > 0) {
        dy = 0;
        dy++;
        // blit@353
        blit(this.allPixels.bytes, x + y + dy * this.size * bpp, pixels.bytes, offset + dy * pixels.width * bpp, pixels.width * bpp);
      }
    }
    // dispose@2916
    pixels.dispose();
  }

  function upload(q: hxd.res.Image, alphaChannel: h3d.mat._BigTexture.QuadTree, _: Bool) {
    // getInfo@7796
    // getPixels@7797
    // uploadPixels@29944
    uploadPixels(this, t.getPixels(null, null), q.x, q.y, alphaChannel);
  }

  function retry(_: hxd.Pixels) {
    if (this.allPixels != pixels) {
      // stop@2829
      this.waitTimer.stop();
      this.waitTimer = null;
      return;
    }
    this.lastEvent = sys_time();
    var old = this.pending;
    this.loadCount = this.loadCount - this.pending.length;
    // alloc_array@333
    // <none>@334
    this.pending = <none>(alloc_array([missing expr], 0));
    while (old.length > 0) {
      if (old.length <= 0) {
        var o = null;
      }
      o = old.array[0];
      0++;
      o.skip = true;
      // upload@29945
      this.upload(o.t, o.q, o.alpha);
    }
  }

  function flush() {
    if (this.allPixels != null) {
    }
    if (this.loadCount > 0) {
      return;
    }
    this.onPixelsReady(this.allPixels);
    if (this.tex.width != this.size) {
      // resize@2610
      this.tex.resize(this.size, this.size);
    }
    // uploadPixels@2616
    this.tex.uploadPixels(this.allPixels, null, null);
    // dispose@2916
    this.allPixels.dispose();
    this.allPixels = null;
    if (this.waitTimer != null) {
      // stop@2829
      this.waitTimer.stop();
      this.waitTimer = null;
    }
  }

  function done() {
    if (this.isDone) {
      return;
    }
    this.isDone = true;
    if (this.allPixels == null) {
      // alloc@2929
      this.allPixels = alloc(this.size, this.size, h3d.mat.$Texture.nativeFormat);
      if (this.bgColor != 0) {
        // clear@2905
        this.allPixels.clear(this.bgColor, null);
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var loadRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = loadRec;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@29954
    if (loadRec.length <= 0) {
      // __expand@84
      loadRec.__expand(0);
    }
    loadRec.array[0] = (q: other, _: h3d.mat._BigTexture.QuadTree) -> {
      if (reg1 == null) {
        return;
      }
      if (reg1.texture != null) {
        // upload@29945
        q.1.upload(reg1.texture, reg1, false);
      }
      if (reg1.alphaChannel != null) {
        // upload@29945
        q.1.upload(reg1.alphaChannel, reg1, true);
      }
      if (q.0.length <= 0) {
      }
      q.0.array[0](reg1.tl);
      if (q.0.length <= 0) {
      }
      q.0.array[0](reg1.tr);
      if (q.0.length <= 0) {
      }
      q.0.array[0](reg1.bl);
      if (q.0.length <= 0) {
      }
      q.0.array[0](reg1.br);
    };
    if (loadRec.length <= 0) {
    }
    loadRec.array[0](this.space);
    if (this.loadCount > 0) {
      return;
    }
    // flush@29947
    this.flush();
  }
}

static function <none>(bmp: other, _: hxd.BitmapData) {
  if (bmp.3.skip) {
    return;
  }
  if (!bmp.2) {
    bmp.1.loadingColor = false;
  }
  bmp.5.lastEvent = sys_time();
  // remove@74
  // toBitmap@29953
  bmp = toBitmap(reg1);
  // getPixels@2946
  var pixels = bmp.getPixels();
  bmp.data = null;
  // uploadPixels@29944
  uploadPixels(bmp.5, pixels, bmp.1.x, bmp.1.y, bmp.2);
  bmp.5.loadCount--;
  bmp.5.loadCount = bmp.5.loadCount;
  // flush@29947
  bmp.5.flush();
}

static function <none>(_: other) {
  if (reg0.2) {
    if (reg0.3.skip) {
      return;
    }
    if (reg0.1.loadingColor) {
      if (reg0.4.length <= 0) {
      }
      // delay@2867
      return;
    }
  } else {
    reg0.1.loadingColor = true;
  }
  // closure : <none>@29952
  reg0.0.entry.<field3>((bmp: other, _: hxd.BitmapData) -> {
    if (bmp.3.skip) {
      return;
    }
    if (!bmp.2) {
      bmp.1.loadingColor = false;
    }
    bmp.5.lastEvent = sys_time();
    // remove@74
    // toBitmap@29953
    bmp = toBitmap(reg1);
    // getPixels@2946
    var pixels = bmp.getPixels();
    bmp.data = null;
    // uploadPixels@29944
    uploadPixels(bmp.5, pixels, bmp.1.x, bmp.1.y, bmp.2);
    bmp.5.loadCount--;
    bmp.5.loadCount = bmp.5.loadCount;
    // flush@29947
    bmp.5.flush();
  });
}

static function <none>(q: other, _: h3d.mat._BigTexture.QuadTree) {
  if (reg1 == null) {
    return;
  }
  if (reg1.texture != null) {
    // upload@29945
    q.1.upload(reg1.texture, reg1, false);
  }
  if (reg1.alphaChannel != null) {
    // upload@29945
    q.1.upload(reg1.alphaChannel, reg1, true);
  }
  if (q.0.length <= 0) {
  }
  q.0.array[0](reg1.tl);
  if (q.0.length <= 0) {
  }
  q.0.array[0](reg1.tr);
  if (q.0.length <= 0) {
  }
  q.0.array[0](reg1.bl);
  if (q.0.length <= 0) {
  }
  q.0.array[0](reg1.br);
}

