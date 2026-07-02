// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.PointImpl {
  var x: Float;
  var y: Float;

  static function __constructor__(x: h2d.col.PointImpl, y: other, _: other) {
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
    this.x = x;
    this.y = y;
  }

  function distanceSq(_: h2d.col.PointImpl): Float {
    var dx = this.x - p.x;
    var dy = this.y - p.y;
    return dx * dx + dy * dy;
  }

  function distance(_: h2d.col.PointImpl): Float {
    // math_sqrt@15808
    return math_sqrt(this.x - p.x * this.x - p.x + this.y - p.y * this.y - p.y);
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
    return "{" + __alloc__(ftos(fmt(this.x), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.y), [missing expr]), [missing expr]) + "}";
  }

  function sub(_: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x - p.x, this.y - p.y);
  }

  function add(_: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x + p.x, this.y + p.y);
  }

  function scaled(_: Float): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x * v, this.y * v);
  }

  function equals(_: h2d.col.PointImpl): Bool {
    if (this.x == other.x) {
    }
    if (this.y == other.y) {
    }
    return false;
  }

  function dot(_: h2d.col.PointImpl): Float {
    return this.x * p.x + this.y * p.y;
  }

  function lengthSq(): Float {
    return this.x * this.x + this.y * this.y;
  }

  function length(): Float {
    // math_sqrt@15808
    return math_sqrt(this.x * this.x + this.y * this.y);
  }

  function normalize() {
    var k = this.x * this.x + this.y * this.y;
    k = 0;
    // math_sqrt@15808
    k = 1 / math_sqrt(k);
    this.x = this.x * k;
    this.y = this.y * k;
  }

  function normalized(): h2d.col.PointImpl {
    var k = this.x * this.x + this.y * this.y;
    k = 0;
    // math_sqrt@15808
    k = 1 / math_sqrt(k);
    return new h2d.col.PointImpl@447(this.x * k, this.y * k);
  }

  function set(y: other, _: other) {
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
    this.x = x;
    this.y = y;
  }

  function load(_: h2d.col.PointImpl) {
    this.x = p.x;
    this.y = p.y;
  }

  function scale(_: Float) {
    this.x = this.x * f;
    this.y = this.y * f;
  }

  function clone(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x, this.y);
  }

  function cross(_: h2d.col.PointImpl): Float {
    return this.x * p.y - this.y * p.x;
  }

  function lerp(b: h2d.col.PointImpl, k: h2d.col.PointImpl, _: Float) {
    this.x = a.x + k * b.x - a.x;
    this.y = a.y + k * b.y - a.y;
  }

  function transform(_: h2d.col.Matrix) {
    var mx = m.a * this.x + m.c * this.y + m.x;
    var my = m.b * this.x + m.d * this.y + m.y;
    this.x = mx;
    this.y = my;
  }

  function transformed(_: h2d.col.Matrix): h2d.col.PointImpl {
    var mx = m.a * this.x + m.c * this.y + m.x;
    var my = m.b * this.x + m.d * this.y + m.y;
    return new h2d.col.PointImpl@447(mx, my);
  }

  function transform2x2(_: h2d.col.Matrix) {
    var mx = m.a * this.x + m.c * this.y;
    var my = m.b * this.x + m.d * this.y;
    this.x = mx;
    this.y = my;
  }

  function transformed2x2(_: h2d.col.Matrix): h2d.col.PointImpl {
    var mx = m.a * this.x + m.c * this.y;
    var my = m.b * this.x + m.d * this.y;
    return new h2d.col.PointImpl@447(mx, my);
  }

  function toIPoint(_: other): h2d.col.IPoint {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    return new h2d.col.IPoint@3742([missing expr], [missing expr]);
  }

  function rotate(_: Float) {
    // math_cos@16700
    var c = math_cos(angle);
    // math_sin@16701
    var s = math_sin(angle);
    var x2 = this.x * c - this.y * s;
    var y2 = this.x * s + this.y * c;
    this.x = x2;
    this.y = y2;
  }

  function getRotation(): Float {
    // math_sqrt@15808
    var dot = 1 * this.x * 1 / math_sqrt(0) + 0 * this.y * 1 / math_sqrt(0);
    if (0 > this.y) {
    }
    var sign = 1;
    sign = -1;
    // math_acos@16705
    return sign * math_acos(dot);
  }

  function __string(): hl.Bytes {
    // toString@3208
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h2d.col.$PointImpl extends hl.Class {

  dynamic function __constructor__(y: other, _: other) {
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
    this.x = x;
    this.y = y;
  }
}

class h2d.col._Point.$Point_Impl_ extends hl.Class {

  dynamic function _hx_new(y: other): h2d.col.PointImpl {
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
    return new h2d.col.PointImpl@447(x, y);
  }

  dynamic function scaled(v: Float): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x * v, this.y * v);
  }

  dynamic function scale(v: Float) {
    this.x = this.x * v;
    this.y = this.y * v;
  }

  dynamic function sub(p: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x - p.x, this.y - p.y);
  }

  dynamic function add(p: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.x + p.x, this.y + p.y);
  }

  dynamic function transformed(m: h2d.col.Matrix): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(m.a * this.x + m.c * this.y + m.x, m.b * this.x + m.d * this.y + m.y);
  }

  dynamic function transform(m: h2d.col.Matrix) {
    this.x = m.a * this.x + m.c * this.y + m.x;
    this.y = m.b * this.x + m.d * this.y + m.y;
  }

  dynamic function scaledInv(p: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(p.x * f, p.y * f);
  }
}

