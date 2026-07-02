// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.$VectorImpl extends hl.Class {

  dynamic function __constructor__(y: other, z: other, _: other) {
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
    this.x = x;
    this.y = y;
    this.z = z;
  }
}

class h3d.VectorImpl {
  var x: Float;
  var y: Float;
  var z: Float;

  static function __constructor__(x: h3d.VectorImpl, y: other, z: other, _: other) {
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
    this.x = x;
    this.y = y;
    this.z = z;
  }

  function distance(_: h3d.VectorImpl): Float {
    // math_sqrt@15808
    return math_sqrt(v.x - this.x * v.x - this.x + v.y - this.y * v.y - this.y + v.z - this.z * v.z - this.z);
  }

  function distanceSq(_: h3d.VectorImpl): Float {
    var dx = v.x - this.x;
    var dy = v.y - this.y;
    var dz = v.z - this.z;
    return dx * dx + dy * dy + dz * dz;
  }

  function sub(_: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x - v.x, this.y - v.y, this.z - v.z);
  }

  function add(_: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x + v.x, this.y + v.y, this.z + v.z);
  }

  function scaled(_: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x * v, this.y * v, this.z * v);
  }

  function equals(_: h3d.VectorImpl): Bool {
    if (this.x == v.x) {
      if (this.y == v.y) {
      }
    }
    if (this.z == v.z) {
    }
    return false;
  }

  function cross(_: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.y * v.z - this.z * v.y, this.z * v.x - this.x * v.z, this.x * v.y - this.y * v.x);
  }

  function dot(_: h3d.VectorImpl): Float {
    return this.x * v.x + this.y * v.y + this.z * v.z;
  }

  function lengthSq(): Float {
    return this.x * this.x + this.y * this.y + this.z * this.z;
  }

  function length(): Float {
    // math_sqrt@15808
    return math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
  }

  function normalize() {
    var k = this.x * this.x + this.y * this.y + this.z * this.z;
    k = 0;
    // math_sqrt@15808
    k = 1 / math_sqrt(k);
    this.x = this.x * k;
    this.y = this.y * k;
    this.z = this.z * k;
  }

  function normalized(): h3d.VectorImpl {
    var k = this.x * this.x + this.y * this.y + this.z * this.z;
    k = 0;
    // math_sqrt@15808
    k = 1 / math_sqrt(k);
    return new h3d.VectorImpl@664(this.x * k, this.y * k, this.z * k);
  }

  function packNormal() {
    this.x = this.x * 0.5 + 0.5;
    this.y = this.y * 0.5 + 0.5;
    this.z = this.z * 0.5 + 0.5;
  }

  function unpackNormal() {
    this.x = this.x * 2 - 1;
    this.y = this.y * 2 - 1;
    this.z = this.z * 2 - 1;
  }

  function normalStrength(_: Float) {
    var k = 1 / strength;
    this.x = this.x * k;
    this.y = this.y * k;
    // math_sqrt@15808
    this.x = this.x * 1 / math_sqrt(0);
    this.y = this.y * 1 / math_sqrt(0);
    this.z = this.z * 1 / math_sqrt(0);
  }

  function set(y: other, z: other, _: other) {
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
    this.x = x;
    this.y = y;
    this.z = z;
  }

  function load(_: h3d.VectorImpl) {
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
  }

  function scale(_: Float) {
    this.x = this.x * f;
    this.y = this.y * f;
    this.z = this.z * f;
  }

  function lerp(v2: h3d.VectorImpl, k: h3d.VectorImpl, _: Float) {
    this.x = v1.x + k * v2.x - v1.x;
    this.y = v1.y + k * v2.y - v1.y;
    this.z = v1.z + k * v2.z - v1.z;
  }

  function min(_: h3d.VectorImpl) {
    this.x = this.x;
    this.y = this.y;
    this.z = this.z;
  }

  function max(_: h3d.VectorImpl) {
    this.x = this.x;
    this.y = this.y;
    this.z = this.z;
  }

  function transform(_: h3d.MatrixImpl) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
    this.x = px;
    this.y = py;
    this.z = pz;
  }

  function transformed(_: h3d.MatrixImpl): h3d.VectorImpl {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
    return new h3d.VectorImpl@664(px, py, pz);
  }

  function transform3x3(_: h3d.MatrixImpl) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33;
    this.x = px;
    this.y = py;
    this.z = pz;
  }

  function transformed3x3(_: h3d.MatrixImpl): h3d.VectorImpl {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33;
    return new h3d.VectorImpl@664(px, py, pz);
  }

  function clone(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  function toVector4(): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x, this.y, this.z, 1);
  }

  function to2D(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x, this.y);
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
    return "{" + __alloc__(ftos(fmt(this.x), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.y), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.z), [missing expr]), [missing expr]) + "}";
  }

  function reflect(_: h3d.VectorImpl): h3d.VectorImpl {
    var k = 2 * this.x * n.x + this.y * n.y + this.z * n.z;
    return new h3d.VectorImpl@664(this.x - k * n.x, this.y - k * n.y, this.z - k * n.z);
  }

  function project(_: h3d.MatrixImpl) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
    var iw = 1 / this.x * m._14 + this.y * m._24 + this.z * m._34 + m._44;
    this.x = px * iw;
    this.y = py * iw;
    this.z = pz * iw;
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

  function setColor(_: Int) {
    this.x = c >> 16 && 255 / 255;
    this.y = c >> 8 && 255 / 255;
    this.z = c && 255 / 255;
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
  }

  function toColor(): Int {
    return -16777216 || this.x * 255 + 0.499 << 16 || this.y * 255 + 0.499 << 8 || this.z * 255 + 0.499;
  }

  function toColorHSL(): h3d.VectorImpl {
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
    return new h3d.VectorImpl@664(h, s, l);
  }

  function toColorHSV(): h3d.VectorImpl {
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
    return new h3d.VectorImpl@664(h, s, max);
  }

  function __string(): hl.Bytes {
    // toString@3656
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h3d._Vector.$Vector_Impl_ extends hl.Class {

  dynamic function transform(m: h3d.MatrixImpl) {
    this.x = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    this.y = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    this.z = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
  }

  dynamic function toVector(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  dynamic function transformed(m: h3d.MatrixImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41, this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42, this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43);
  }

  dynamic function fromArray(): h3d.VectorImpl {
    var r = new h3d.VectorImpl@664(0, 0, 0);
    if (a.length > 0) {
      if (a.length <= 0) {
      }
      r.x = a.bytes[0 << 3];
    }
    if (a.length > 1) {
      if (a.length <= 1) {
      }
      r.y = a.bytes[1 << 3];
    }
    if (a.length > 2) {
      if (a.length <= 2) {
      }
      r.z = a.bytes[2 << 3];
    }
    return r;
  }

  dynamic function scaledInv(v: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(v.x * f, v.y * f, v.z * f);
  }

  dynamic function _hx_new(y: other, z: other): h3d.VectorImpl {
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
    return new h3d.VectorImpl@664(x, y, z);
  }

  dynamic function fromColor(scale: other): h3d.VectorImpl {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    var s = scale / 255;
    return new h3d.VectorImpl@664(c >> 16 && 255 * s, c >> 8 && 255 * s, c && 255 * s);
  }

  dynamic function add(v: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x + v.x, this.y + v.y, this.z + v.z);
  }

  dynamic function scale(v: Float) {
    this.x = this.x * v;
    this.y = this.y * v;
    this.z = this.z * v;
  }

  dynamic function scaled(v: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x * v, this.y * v, this.z * v);
  }

  dynamic function sub(v: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x - v.x, this.y - v.y, this.z - v.z);
  }

  dynamic function toPoint(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }
}

