// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Tile {
  var innerTex: h3d.mat.Texture;
  var u: Float;
  var v: Float;
  var u2: Float;
  var v2: Float;
  var dx: Float;
  var dy: Float;
  var x: Float;
  var y: Float;
  var width: Float;
  var height: Float;

  static function autoCut(bmp: hxd.BitmapData, width: Int, height: other): other {
    if (height == null) {
      height = width;
    }
    // getPixel@2942
    var colorBG = bmp.getPixel(bmp.data.width - 1, bmp.data.height - 1);
    var tl = new hl.types.ArrayObj@45();
    var w = 1;
    var h = 1;
    while (bmp.data.width > w) {
      w = w << 1;
    }
    while (bmp.data.height > h) {
      h = h << 1;
    }
    var tex = new h3d.mat.Texture@340(w, h, null, null);
    while (bmp.data.height / height > 0) {
      var y = 0;
      y++;
      if (tl.length <= y) {
      }
      tl.array[y] = null;
      while (bmp.data.width / width > 0) {
        var x = 0;
        x++;
        if ([missing expr] == null) {
          break;
        }
      }
    }
    var main = new h2d.Tile@1085(tex, 0, 0, bmp.data.width, bmp.data.height, null, null);
    main = new h2d.Tile@1085(bmp);
    return {main: main, tiles: tl};
  }

  static function isEmpty(b: hxd.BitmapData, px: Int, py: Int, width: Int, height: Int, bg: Int): other {
    var empty = true;
    var xmin = width;
    var ymin = height;
    var xmax = 0;
    var ymax = 0;
    while (xmin > 0) {
      var x = 0;
      x++;
      while (ymin > 0) {
        var y = 0;
        y++;
        // getPixel@2942
        var color = b.getPixel(x + px, y + py);
        if (color && -16777216 == 0) {
          if (color != 0) {
            // setPixel@2943
            b.setPixel(x + px, y + py, 0);
          }
          continue;
        }
        if (color != bg) {
          empty = false;
          if (xmin > x) {
            xmin = x;
          }
          if (ymin > y) {
            ymin = y;
          }
          if (xmin > xmax) {
            xmax = xmin;
          }
          if (ymin > ymax) {
            ymax = ymin;
          }
        }
        if (color == bg) {
          if (color != 0) {
            // setPixel@2943
            b.setPixel(xmax + px, ymax + py, 0);
          }
        }
      }
    }
    if (empty) {
      return null;
    }
    return {dx: xmin, dy: ymin, h: ymax - ymin + 1, w: xmax - xmin + 1};
  }

  static function __constructor__(tex: h2d.Tile, x: h3d.mat.Texture, y: Float, w: Float, h: Float, dx: Float, dy: other, _: other) {
    dx = if (dx == null) {
      0;
    } else {
      dx;
    };
    dy = if (dy == null) {
      0;
    } else {
      dy;
    };
    this.innerTex = tex;
    this.x = x;
    this.y = y;
    this.width = w;
    this.height = h;
    this.dx = dx;
    this.dy = dy;
    if (tex != null) {
      // setTexture@8462
      this.setTexture(tex);
    }
  }

  static function fromPixels(pixels: hxd.Pixels): h2d.Tile {
    // makeSquare@2907
    var pix2 = pixels.makeSquare(true);
    // fromPixels@2882
    var t = fromPixels(pix2, h3d.mat.$Texture.nativeFormat);
    if (pix2 != pixels) {
      // dispose@2916
      pix2.dispose();
    }
    return new h2d.Tile@1085(t, 0, 0, pixels.width, pixels.height, null, null);
  }

  static function fromBitmap(bmp: hxd.BitmapData): h2d.Tile {
    // fromBitmap@2881
    var tex = fromBitmap(bmp);
    return new h2d.Tile@1085(tex, 0, 0, bmp.data.width, bmp.data.height, null, null);
  }

  static function fromColor(color: Int, width: other, height: other, alpha: other): h2d.Tile {
    if (width == null) {
    }
    if (height == null) {
    }
    if (alpha == null) {
    }
    if (1 == null) {
    }
    return new h2d.Tile@1085([missing expr], 0, 0, 1, 1, null, null);
  }

  static function fromTexture(t: h3d.mat.Texture): h2d.Tile {
    return new h2d.Tile@1085(t, 0, 0, t.width, t.height, null, null);
  }

  function get_ix(): Int {
    // math_floor@619
    return math_floor(this.x);
  }

  function get_iy(): Int {
    // math_floor@619
    return math_floor(this.y);
  }

  function get_iwidth(): Int {
    // math_ceil@621
    // math_floor@619
    return math_ceil(this.width + this.x) - math_floor(this.x);
  }

  function get_iheight(): Int {
    // math_ceil@621
    // math_floor@619
    return math_ceil(this.height + this.y) - math_floor(this.y);
  }

  function getTexture(): h3d.mat.Texture {
    return this.innerTex;
  }

  function isDisposed(): Bool {
    if (this.innerTex != null) {
      if (this.innerTex.t == null) {
        // isDepth@2619
        if (!this.innerTex.isDepth()) {
        }
      }
      if (this.innerTex.realloc == null) {
      }
      return false;
    }
    return true;
  }

  function setTexture(_: h3d.mat.Texture) {
    this.innerTex = tex;
    if (tex != null) {
      this.u = this.x / tex.width;
      this.v = this.y / tex.height;
      this.u2 = this.x + this.width / tex.width;
      this.v2 = this.y + this.height / tex.height;
    }
  }

  function switchTexture(_: h2d.Tile) {
    // setTexture@8462
    this.setTexture(t.innerTex);
  }

  function sub(y: Float, w: Float, h: Float, dx: Float, dy: other, _: other): h2d.Tile {
    dx = if (dx == null) {
      0;
    } else {
      dx;
    };
    dy = if (dy == null) {
      0;
    } else {
      dy;
    };
    return new h2d.Tile@1085(this.innerTex, this.x + x, this.y + y, w, h, dx, dy);
  }

  function center(): h2d.Tile {
    // sub@8464
    return sub(this, 0, 0, this.width, this.height, -this.width * 0.5, -this.height * 0.5);
  }

  function setCenterRatio(py: other, _: other) {
    if (px == null) {
    }
    if (py == null) {
    }
    this.dx = -0.5 * this.width;
    this.dy = -0.5 * this.height;
  }

  function flipX() {
    var tmp = this.u;
    this.u = this.u2;
    this.u2 = tmp;
    this.dx = -this.dx - this.width;
  }

  function flipY() {
    var tmp = this.v;
    this.v = this.v2;
    this.v2 = tmp;
    this.dy = -this.dy - this.height;
  }

  function setPosition(y: Float, _: Float) {
    this.x = x;
    this.y = y;
    var tex = this.innerTex;
    if (tex != null) {
      this.u = x / tex.width;
      this.v = y / tex.height;
      this.u2 = x + this.width / tex.width;
      this.v2 = y + this.height / tex.height;
    }
  }

  function setSize(h: Float, _: Float) {
    this.width = w;
    this.height = h;
    var tex = this.innerTex;
    if (tex != null) {
      this.u2 = this.x + w / tex.width;
      this.v2 = this.y + h / tex.height;
    }
  }

  function scaleToSize(h: Float, _: Float) {
    this.width = w;
    this.height = h;
  }

  function scrollDiscrete(dy: Float, _: Float) {
    var tex = this.innerTex;
    this.u = this.u + dx / tex.width;
    this.v = this.v - dy / tex.height;
    this.u2 = this.u2 + dx / tex.width;
    this.v2 = this.v2 - dy / tex.height;
    this.x = this.u * tex.width;
    this.y = this.v * tex.height;
  }

  function dispose() {
    if (this.innerTex != null) {
      // dispose@2617
      this.innerTex.dispose();
    }
    this.innerTex = null;
  }

  function clone(): h2d.Tile {
    var t = new h2d.Tile@1085(null, this.x, this.y, this.width, this.height, this.dx, this.dy);
    return t;
  }

  function get_xFlip(): Bool {
    return false;
  }

  function get_yFlip(): Bool {
    return false;
  }

  function set_xFlip(_: Bool): Bool {
    // get_xFlip@8475
    if (v != this.get_xFlip()) {
      // flipX@8467
      this.flipX();
    }
    return v;
  }

  function set_yFlip(_: Bool): Bool {
    // get_yFlip@8476
    if (v != this.get_yFlip()) {
      // flipY@8468
      this.flipY();
    }
    return v;
  }

  function split(vertical: other, subpixel: other, _: other): hl.types.ArrayObj {
    frames = if (frames == null) {
      0;
    } else {
      frames;
    };
    vertical = if (vertical == null) {
      false;
    } else {
      vertical;
    };
    subpixel = if (subpixel == null) {
      false;
    } else {
      subpixel;
    };
    // alloc_array@333
    // <none>@334
    var tl = <none>(alloc_array([missing expr], 0));
    if (vertical) {
      if (frames == 0) {
        frames = this.height / this.width;
      }
      var stride = if (subpixel) {
        this.height / frames;
      } else {
        this.height / frames;
      };
      while (frames > 0) {
        var i = 0;
        i++;
        // sub@8464
        // push@64
      }
    } else {
      if (reg12 == 0) {
        frames = this.width / this.height;
      }
      stride = if (subpixel) {
        this.width / frames;
      } else {
        this.width / frames;
      };
      while (frames > 0) {
        i = 0;
        i++;
        // sub@8464
        // push@64
      }
    }
    return tl;
  }

  function gridFlatten(dx: Float, dy: other, _: other): hl.types.ArrayObj {
    dx = if (dx == null) {
      0;
    } else {
      dx;
    };
    dy = if (dy == null) {
      0;
    } else {
      dy;
    };
    // alloc_array@333
    // <none>@334
    while (this.height / size > 0) {
      var y = 0;
      y++;
      while (this.width / size > 0) {
        var x = 0;
        x++;
        // sub@8464
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function grid(dx: Float, dy: other, _: other): hl.types.ArrayObj {
    dx = if (dx == null) {
      0;
    } else {
      dx;
    };
    dy = if (dy == null) {
      0;
    } else {
      dy;
    };
    // alloc_array@333
    // <none>@334
    while (this.width / size > 0) {
      var x = 0;
      x++;
      // alloc_array@333
      // <none>@334
      while (this.height / size > 0) {
        var y = 0;
        y++;
        // sub@8464
        // push@64
      }
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function toString(): <none> {
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    if (this.dx == 0) {
    }
    if (this.dy != 0) {
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
    }
    // __add__@21
    // __add__@21
    return "Tile(" + __alloc__(ftos(this.x, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.y, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.width, [missing expr]), [missing expr]) + "x" + __alloc__(ftos(this.height, [missing expr]), [missing expr]) + "" + ")";
  }

  function upload(_: hxd.BitmapData) {
    var w = this.innerTex.width;
    var h = this.innerTex.height;
    // uploadBitmap@2615
    this.innerTex.uploadBitmap(bmp, null, null);
  }

  function __string(): hl.Bytes {
    // toString@8482
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h2d.$Tile extends hl.Class {

  dynamic function autoCut(width: Int, height: other): other {
    if (height == null) {
      height = width;
    }
    // getPixel@2942
    var colorBG = bmp.getPixel(bmp.data.width - 1, bmp.data.height - 1);
    var tl = new hl.types.ArrayObj@45();
    var w = 1;
    var h = 1;
    while (bmp.data.width > w) {
      w = w << 1;
    }
    while (bmp.data.height > h) {
      h = h << 1;
    }
    var tex = new h3d.mat.Texture@340(w, h, null, null);
    while (bmp.data.height / height > 0) {
      var y = 0;
      y++;
      if (tl.length <= y) {
      }
      tl.array[y] = null;
      while (bmp.data.width / width > 0) {
        var x = 0;
        x++;
        if ([missing expr] == null) {
          break;
        }
      }
    }
    var main = new h2d.Tile@1085(tex, 0, 0, bmp.data.width, bmp.data.height, null, null);
    main = new h2d.Tile@1085(bmp);
    return {main: main, tiles: tl};
  }

  dynamic function isEmpty(px: Int, py: Int, width: Int, height: Int, bg: Int): other {
    var empty = true;
    var xmin = width;
    var ymin = height;
    var xmax = 0;
    var ymax = 0;
    while (xmin > 0) {
      var x = 0;
      x++;
      while (ymin > 0) {
        var y = 0;
        y++;
        // getPixel@2942
        var color = b.getPixel(x + px, y + py);
        if (color && -16777216 == 0) {
          if (color != 0) {
            // setPixel@2943
            b.setPixel(x + px, y + py, 0);
          }
          continue;
        }
        if (color != bg) {
          empty = false;
          if (xmin > x) {
            xmin = x;
          }
          if (ymin > y) {
            ymin = y;
          }
          if (xmin > xmax) {
            xmax = xmin;
          }
          if (ymin > ymax) {
            ymax = ymin;
          }
        }
        if (color == bg) {
          if (color != 0) {
            // setPixel@2943
            b.setPixel(xmax + px, ymax + py, 0);
          }
        }
      }
    }
    if (empty) {
      return null;
    }
    return {dx: xmin, dy: ymin, h: ymax - ymin + 1, w: xmax - xmin + 1};
  }

  dynamic function __constructor__(x: h3d.mat.Texture, y: Float, w: Float, h: Float, dx: Float, dy: other, _: other) {
    dx = if (dx == null) {
      0;
    } else {
      dx;
    };
    dy = if (dy == null) {
      0;
    } else {
      dy;
    };
    this.innerTex = tex;
    this.x = x;
    this.y = y;
    this.width = w;
    this.height = h;
    this.dx = dx;
    this.dy = dy;
    if (tex != null) {
      // setTexture@8462
      this.setTexture(tex);
    }
  }

  dynamic function fromPixels(): h2d.Tile {
    // makeSquare@2907
    var pix2 = pixels.makeSquare(true);
    // fromPixels@2882
    var t = fromPixels(pix2, h3d.mat.$Texture.nativeFormat);
    if (pix2 != pixels) {
      // dispose@2916
      pix2.dispose();
    }
    return new h2d.Tile@1085(t, 0, 0, pixels.width, pixels.height, null, null);
  }

  dynamic function fromBitmap(): h2d.Tile {
    // fromBitmap@2881
    var tex = fromBitmap(bmp);
    return new h2d.Tile@1085(tex, 0, 0, bmp.data.width, bmp.data.height, null, null);
  }

  dynamic function fromColor(width: other, height: other, alpha: other): h2d.Tile {
    if (width == null) {
    }
    if (height == null) {
    }
    if (alpha == null) {
    }
    if (1 == null) {
    }
    return new h2d.Tile@1085([missing expr], 0, 0, 1, 1, null, null);
  }

  dynamic function fromTexture(): h2d.Tile {
    return new h2d.Tile@1085(t, 0, 0, t.width, t.height, null, null);
  }
}

