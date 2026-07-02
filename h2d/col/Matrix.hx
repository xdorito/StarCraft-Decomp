// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$Matrix extends hl.Class {
  var tmp: h2d.col.Matrix;

  dynamic function __constructor__() {
    this.a = 1;
    this.b = 0;
    this.c = 0;
    this.d = 1;
    this.x = 0;
    this.y = 0;
  }
}

class h2d.col.Matrix {
  var a: Float;
  var b: Float;
  var c: Float;
  var d: Float;
  var x: Float;
  var y: Float;
  static var tmp: h2d.col.Matrix;

  static function __constructor__(_: h2d.col.Matrix) {
    this.a = 1;
    this.b = 0;
    this.c = 0;
    this.d = 1;
    this.x = 0;
    this.y = 0;
  }

  function identity() {
    this.a = 1;
    this.b = 0;
    this.c = 0;
    this.d = 1;
    this.x = 0;
    this.y = 0;
  }

  function initTranslate(y: Float, _: Float) {
    this.a = 1;
    this.b = 0;
    this.c = 0;
    this.d = 1;
    this.x = x;
    this.y = y;
  }

  function initScale(sy: Float, _: Float) {
    this.a = sx;
    this.b = 0;
    this.c = 0;
    this.d = sy;
    this.x = 0;
    this.y = 0;
  }

  function initRotate(_: Float) {
    // math_cos@16700
    var cos = math_cos(angle);
    // math_sin@16701
    var sin = math_sin(angle);
    this.a = cos;
    this.b = sin;
    this.c = -sin;
    this.d = cos;
    this.x = 0;
    this.y = 0;
  }

  function initSkew(sy: Float, _: Float) {
    // math_tan@16703
    var tanX = math_tan(sx);
    // math_tan@16703
    var tanY = math_tan(sy);
    this.a = 1;
    this.b = tanY;
    this.c = tanX;
    this.d = 1;
    this.x = 0;
    this.y = 0;
  }

  function invert() {
    // inverse@6485
    this.inverse(this);
  }

  function getDeterminant(): Float {
    return this.a * this.d - this.b * this.c;
  }

  function inverse(_: h2d.col.Matrix) {
    var a = m.a;
    var b = m.b;
    var c = m.c;
    var d = m.d;
    var x = m.x;
    var y = m.y;
    var invDet = 1 / m.a * m.d - m.b * m.c;
    this.a = d * invDet;
    this.b = -b * invDet;
    this.c = -c * invDet;
    this.d = a * invDet;
    this.x = -x * d + c * y * invDet;
    this.y = x * b - a * y * invDet;
  }

  function transform(_: h2d.col.PointImpl): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(pt.x * this.a + pt.y * this.c + this.x, pt.x * this.b + pt.y * this.d + this.y);
  }

  function translate(y: Float, _: Float) {
    this.x = this.x + x;
    this.y = this.y + y;
  }

  function translateX(_: Float) {
    this.x = this.x + x;
  }

  function translateY(_: Float) {
    this.y = this.y + y;
  }

  function prependTranslate(y: Float, _: Float) {
    this.x = this.x + this.a * x + this.c * y;
    this.y = this.y + this.b * x + this.d * y;
  }

  function prependTranslateX(_: Float) {
    this.x = this.x + this.a * x;
  }

  function prependTranslateY(_: Float) {
    this.y = this.y + this.d * y;
  }

  function multiply(b: h2d.col.Matrix, _: h2d.col.Matrix) {
    var aa = a.a;
    var ab = a.b;
    var ac = a.c;
    var ad = a.d;
    var ax = a.x;
    var ay = a.y;
    var ba = b.a;
    var bb = b.b;
    var bc = b.c;
    var bd = b.d;
    var bx = b.x;
    var by = b.y;
    this.a = aa * ba + ab * bc;
    this.b = aa * bb + ab * bd;
    this.c = ac * ba + ad * bc;
    this.d = ac * bb + ad * bd;
    this.x = ax * ba + ay * bc + bx;
    this.y = ax * bb + ay * bd + by;
  }

  function getScale(_: h2d.col.PointImpl): h2d.col.PointImpl {
    if (p == null) {
      p = new h2d.col.PointImpl@447(0, 0);
    }
    // math_sqrt@15808
    p.x = math_sqrt(this.a * this.a + this.b * this.b);
    // math_sqrt@15808
    p.y = math_sqrt(this.c * this.c + this.d * this.d);
    p.x = p.x * -1;
    p.y = p.y * -1;
    return p;
  }

  function scale(sy: Float, _: Float) {
    this.a = this.a * sx;
    this.c = this.c * sx;
    this.x = this.x * sx;
    this.b = this.b * sy;
    this.d = this.d * sy;
    this.y = this.y * sy;
  }

  function scaleX(_: Float) {
    this.a = this.a * sx;
    this.c = this.c * sx;
    this.x = this.x * sx;
  }

  function scaleY(_: Float) {
    this.b = this.b * sy;
    this.d = this.d * sy;
    this.y = this.y * sy;
  }

  function rotate(_: Float) {
    // math_cos@16700
    // math_sin@16701
    h2d.col.$Matrix.tmp.a = math_cos(angle);
    h2d.col.$Matrix.tmp.b = math_sin(angle);
    h2d.col.$Matrix.tmp.c = -math_sin(angle);
    h2d.col.$Matrix.tmp.d = math_cos(angle);
    h2d.col.$Matrix.tmp.x = 0;
    h2d.col.$Matrix.tmp.y = 0;
    // multiply@6493
    this.multiply(this, h2d.col.$Matrix.tmp);
  }

  function skew(sy: Float, _: Float) {
    var aa = this.a;
    var ab = this.b;
    var ac = this.c;
    var ad = this.d;
    var ax = this.x;
    var ay = this.y;
    // math_tan@16703
    var bb = math_tan(sy);
    // math_tan@16703
    var bc = math_tan(sx);
    this.a = aa + ab * bc;
    this.b = aa * bb + ab;
    this.c = ac + ad * bc;
    this.d = ac * bb + ad;
    this.x = ax + ay * bc;
    this.y = ax * bb + ay;
  }

  function skewX(_: Float) {
    // math_tan@16703
    var bc = math_tan(sx);
    this.a = this.a + this.b * bc;
    this.c = this.c + this.d * bc;
    this.x = this.x + this.y * bc;
  }

  function skewY(_: Float) {
    // math_tan@16703
    var bb = math_tan(sy);
    this.b = this.a * bb + this.b;
    this.d = this.c * bb + this.d;
    this.y = this.x * bb + this.y;
  }

  function clone(): h2d.col.Matrix {
    var m = new h2d.col.Matrix@1353();
    m.a = this.a;
    m.b = this.b;
    m.c = this.c;
    m.d = this.d;
    m.x = this.x;
    m.y = this.y;
    return m;
  }

  function getPosition(_: h2d.col.PointImpl): h2d.col.PointImpl {
    if (p == null) {
      p = new h2d.col.PointImpl@447(0, 0);
    }
    p.x = this.x;
    p.y = this.y;
    return p;
  }

  function setPosition(_: h2d.col.PointImpl) {
    this.x = p.x;
    this.y = p.y;
  }

  function toString(): <none> {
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
    // __add__@21
    return "MAT=[
" + "  [ " + __alloc__(ftos(fmt(this.a), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this.b), [missing expr]), [missing expr]) + " ]
" + "  [ " + __alloc__(ftos(fmt(this.c), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this.d), [missing expr]), [missing expr]) + " ]
" + "  [ " + __alloc__(ftos(fmt(this.x), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this.y), [missing expr]), [missing expr]) + " ]
" + "]";
  }

  function __string(): hl.Bytes {
    // toString@6505
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

