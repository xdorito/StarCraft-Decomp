// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.$Vector4Impl extends hl.Class {

  dynamic function __constructor__(y: other, z: other, w: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    z = if (z == null) {
      0;
    } else {
      z;
    };
    w = if (w == null) {
      1;
    } else {
      w;
    };
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }
}

class h3d.Vector4Impl {
  var x: Float;
  var y: Float;
  var z: Float;
  var w: Float;

  static function __constructor__(x: h3d.Vector4Impl, y: other, z: other, w: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    z = if (z == null) {
      0;
    } else {
      z;
    };
    w = if (w == null) {
      1;
    } else {
      w;
    };
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }

  function dot4(_: h3d.Vector4Impl): Float {
    return this.x * v.x + this.y * v.y + this.z * v.z + this.w * v.w;
  }

  function dot3(_: h3d.Vector4Impl): Float {
    return this.x * v.x + this.y * v.y + this.z * v.z;
  }

  function scale3(_: Float) {
    this.x = this.x * f;
    this.y = this.y * f;
    this.z = this.z * f;
  }

  function scale4(_: Float) {
    this.x = this.x * f;
    this.y = this.y * f;
    this.z = this.z * f;
    this.w = this.w * f;
  }

  function sub(_: h3d.Vector4Impl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x - v.x, this.y - v.y, this.z - v.z, this.w - v.w);
  }

  function add(_: h3d.Vector4Impl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x + v.x, this.y + v.y, this.z + v.z, this.w + v.w);
  }

  function equals(_: h3d.Vector4Impl): Bool {
    if (this.x == v.x) {
      if (this.y == v.y) {
        if (this.z == v.z) {
        }
      }
    }
    if (this.w == v.w) {
    }
    return false;
  }

  function cross(_: h3d.Vector4Impl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.y * v.z - this.z * v.y, this.z * v.x - this.x * v.z, this.x * v.y - this.y * v.x, 1);
  }

  function set(y: other, z: other, w: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    z = if (z == null) {
      0;
    } else {
      z;
    };
    w = if (w == null) {
      1;
    } else {
      w;
    };
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }

  function load(_: h3d.Vector4Impl) {
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
    this.w = v.w;
  }

  function lerp(v2: h3d.Vector4Impl, k: h3d.Vector4Impl, _: Float) {
    this.x = v1.x + k * v2.x - v1.x;
    this.y = v1.y + k * v2.y - v1.y;
    this.z = v1.z + k * v2.z - v1.z;
    this.w = v1.w + k * v2.w - v1.w;
  }

  function transform(_: h3d.MatrixImpl) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    var pw = this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44;
    this.x = px;
    this.y = py;
    this.z = pz;
    this.w = pw;
  }

  function transformed(_: h3d.MatrixImpl): h3d.Vector4Impl {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    var pw = this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44;
    return new h3d.Vector4Impl@323(px, py, pz, pw);
  }

  function transform3x4(_: h3d.MatrixImpl) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    this.x = px;
    this.y = py;
    this.z = pz;
  }

  function transformed3x4(_: h3d.MatrixImpl): h3d.Vector4Impl {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    return new h3d.Vector4Impl@323(px, py, pz, 1);
  }

  function transform3x3(_: h3d.MatrixImpl) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33;
    this.x = px;
    this.y = py;
    this.z = pz;
  }

  function transformed3x3(_: h3d.MatrixImpl): h3d.Vector4Impl {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33;
    return new h3d.Vector4Impl@323(px, py, pz, 1);
  }

  function clone(): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x, this.y, this.z, this.w);
  }

  function toVector(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  function toString(): <none> {
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "{" + __alloc__(ftos(fmt(this.x), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.y), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.z), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.w), [missing expr]), [missing expr]) + "}";
  }

  function project(_: h3d.MatrixImpl) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    var iw = 1 / this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44;
    this.x = px * iw;
    this.y = py * iw;
    this.z = pz * iw;
    this.w = 1;
  }

  function get_r(): Float {
    return this.x;
  }

  function get_g(): Float {
    return this.y;
  }

  function get_b(): Float {
    return this.z;
  }

  function get_a(): Float {
    return this.w;
  }

  function set_r(_: Float): Float {
    this.x = v;
    return v;
  }

  function set_g(_: Float): Float {
    this.y = v;
    return v;
  }

  function set_b(_: Float): Float {
    this.z = v;
    return v;
  }

  function set_a(_: Float): Float {
    this.w = v;
    return v;
  }

  function setColor(_: Int) {
    this.x = c >> 16 && 255 / 255;
    this.y = c >> 8 && 255 / 255;
    this.z = c && 255 / 255;
    this.w = c >> 24 / 255;
  }

  function makeColor(saturation: Float, brightness: other, _: other) {
    saturation = if (saturation == null) {
      1;
    } else {
      saturation;
    };
    brightness = if (brightness == null) {
      0.5;
    } else {
      brightness;
    };
    hue = reg7 + 6.283185307179586;
    var c = 1 - 2 * brightness - 1 * saturation;
    var x = c * 1 - hue * 3 / 3.141592653589793 % 2 - 1;
    var m = brightness - c / 2;
    this.x = c;
    this.y = x;
    this.z = 0;
    this.x = x;
    this.y = c;
    this.z = 0;
    this.x = 0;
    this.y = c;
    this.z = x;
    this.x = 0;
    this.y = x;
    this.z = c;
    this.x = x;
    this.y = 0;
    this.z = c;
    this.x = c;
    this.y = 0;
    this.z = x;
    this.x = this.x + m;
    this.y = this.y + m;
    this.z = this.z + m;
    this.w = 1;
  }

  function toColor(): Int {
    return this.w * 255 + 0.499 << 24 || this.x * 255 + 0.499 << 16 || this.y * 255 + 0.499 << 8 || this.z * 255 + 0.499;
  }

  function toColorHSL(): h3d.Vector4Impl {
    var max = this.z;
    max = this.x;
    var min = this.z;
    min = this.x;
    var l = max + min / 2;
    if (max == min) {
      var h = 0;
      var s = h;
    } else {
      var d = max - min;
      s = d / max + min;
      if (max == this.x) {
      }
      h = this.y - this.z / d + 0;
      h = if (max == this.y) {
        this.z - this.x / d + 2;
      } else {
        this.x - this.y / d + 4;
      };
      h = h * 1.0471975511965976;
    }
    return new h3d.Vector4Impl@323(h, s, l, this.w);
  }

  function toColorHSV(): h3d.Vector4Impl {
    var max = this.z;
    max = this.x;
    var min = this.z;
    min = this.x;
    if (max == min) {
      var h = 0;
      var s = h;
    } else {
      var d = max - min;
      s = d / max;
      if (max == this.x) {
      }
      h = this.y - this.z / d + 0;
      h = if (max == this.y) {
        this.z - this.x / d + 2;
      } else {
        this.x - this.y / d + 4;
      };
      h = h * 1.0471975511965976;
    }
    return new h3d.Vector4Impl@323(h, s, max, this.w);
  }

  function __string(): hl.Bytes {
    // toString@2650
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h3d._Vector4.$Vector4_Impl_ extends hl.Class {

  dynamic function sub(v: h3d.Vector4Impl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x - v.x, this.y - v.y, this.z - v.z, this.w - v.w);
  }

  dynamic function _hx_new(y: other, z: other, w: other): h3d.Vector4Impl {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    z = if (z == null) {
      0;
    } else {
      z;
    };
    w = if (w == null) {
      1;
    } else {
      w;
    };
    return new h3d.Vector4Impl@323(x, y, z, w);
  }

  dynamic function transform(m: h3d.MatrixImpl) {
    this.x = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    this.y = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    this.z = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    this.w = this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44;
  }

  dynamic function add(v: h3d.Vector4Impl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x + v.x, this.y + v.y, this.z + v.z, this.w + v.w);
  }

  dynamic function fromArray(): h3d.Vector4Impl {
    var r = new h3d.Vector4Impl@323(0, 0, 0, 1);
    if (a.length > 0) {
      if (a.length <= 0) {
      }
    }
    if (a.length > 1) {
      if (a.length <= 1) {
      }
    }
    if (a.length > 2) {
      if (a.length <= 2) {
      }
    }
    if (a.length > 3) {
      if (a.length <= 3) {
      }
    }
    return r;
  }

  dynamic function transformed(m: h3d.MatrixImpl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41, this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42, this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43, this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44);
  }

  dynamic function fromColor(scale: other): h3d.Vector4Impl {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    var s = scale / 255;
    return new h3d.Vector4Impl@323(c >> 16 && 255 * s, c >> 8 && 255 * s, c && 255 * s, c >> 24 * s);
  }
}

