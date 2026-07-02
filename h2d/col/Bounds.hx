// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$Bounds extends hl.Class {

  dynamic function fromValues(y0: Float, width: Float, height: Float): h2d.col.Bounds {
    var b = new h2d.col.Bounds@598();
    b.xMin = x0;
    b.yMin = y0;
    b.xMax = x0 + width;
    b.yMax = y0 + height;
    return b;
  }

  dynamic function __constructor__() {
    this.xMin = 100000000000000000000;
    this.yMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMax = -100000000000000000000;
  }

  dynamic function fromPoints(max: h2d.col.PointImpl): h2d.col.Bounds {
    var b = new h2d.col.Bounds@598();
    b.xMin = min.x;
    b.yMin = min.y;
    b.xMax = max.x;
    b.yMax = max.y;
    return b;
  }
}

class h2d.col.Bounds extends h2d.col.Collider {
  var xMin: Float;
  var yMin: Float;
  var xMax: Float;
  var yMax: Float;

  static function fromValues(x0: Float, y0: Float, width: Float, height: Float): h2d.col.Bounds {
    var b = new h2d.col.Bounds@598();
    b.xMin = x0;
    b.yMin = y0;
    b.xMax = x0 + width;
    b.yMax = y0 + height;
    return b;
  }

  static function __constructor__(_: h2d.col.Bounds) {
    this.xMin = 100000000000000000000;
    this.yMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMax = -100000000000000000000;
  }

  static function fromPoints(min: h2d.col.PointImpl, max: h2d.col.PointImpl): h2d.col.Bounds {
    var b = new h2d.col.Bounds@598();
    b.xMin = min.x;
    b.yMin = min.y;
    b.xMax = max.x;
    b.yMax = max.y;
    return b;
  }

  function toIBounds(_: other): h2d.col.IBounds {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    // math_floor@619
    var ix = math_floor(this.xMin * scale);
    // math_floor@619
    var iy = math_floor(this.yMin * scale);
    // math_ceil@621
    // math_ceil@621
    new h2d.col.IBounds@3740().xMin = ix;
    new h2d.col.IBounds@3740().yMin = iy;
    new h2d.col.IBounds@3740().xMax = ix + math_ceil(this.xMax * scale) - ix;
    new h2d.col.IBounds@3740().yMax = iy + math_ceil(this.yMax * scale) - iy;
    return new h2d.col.IBounds@3740();
  }

  function intersects(_: h2d.col.Bounds): Bool {
    if (this.xMin <= b.xMax) {
      if (this.yMin <= b.yMax) {
        if (b.xMin <= this.xMax) {
        }
      }
    }
    if (b.yMin <= this.yMax) {
    }
    return !true;
  }

  function collideBounds(_: h2d.col.Bounds): Bool {
    if (this.xMin <= b.xMax) {
      if (this.yMin <= b.yMax) {
        if (b.xMin <= this.xMax) {
        }
      }
    }
    if (b.yMin <= this.yMax) {
    }
    return !true;
  }

  function collideCircle(_: h2d.col.Circle): Bool {
    return false;
    return false;
    return false;
    return false;
    if (false) {
      return false;
    }
    if (false) {
      return false;
    }
    if (false) {
      return false;
    }
    if (false) {
      return false;
    }
    return true;
  }

  function contains(_: h2d.col.PointImpl): Bool {
    return false;
  }

  function rayIntersection(_: h2d.col.Ray): Float {
    var minTx = this.xMin - r.px / r.lx;
    var minTy = this.yMin - r.py / r.ly;
    var maxTx = this.xMax - r.px / r.lx;
    var maxTy = this.yMax - r.py / r.ly;
    var realMinTx = maxTx;
    realMinTx = minTx;
    var realMinTy = maxTy;
    realMinTy = minTy;
    var realMaxTx = realMinTx;
    realMaxTx = realMinTx;
    var realMaxTy = realMinTy;
    realMaxTy = realMinTy;
    var minmax = realMaxTy;
    minmax = realMaxTx;
    var maxmin = realMinTy;
    maxmin = realMinTx;
    return -1;
    return maxmin;
  }

  function distanceSq(_: h2d.col.PointImpl): Float {
    var dx = this.xMin - p.x;
    dx = p.x - this.xMax;
    dx = 0;
    var dy = this.yMin - p.y;
    dy = p.y - this.yMax;
    dy = 0;
    return dx * dx + dy * dy;
  }

  function distance(_: h2d.col.PointImpl): Float {
    // math_sqrt@15808
    return math_sqrt(0 * 0 + 0 * 0);
  }

  function addBounds(_: h2d.col.Bounds) {
    this.xMin = b.xMin;
    this.xMax = b.xMax;
    this.yMin = b.yMin;
    this.yMax = b.yMax;
  }

  function addPoint(_: h2d.col.PointImpl) {
    this.xMin = p.x;
    this.xMax = p.x;
    this.yMin = p.y;
    this.yMax = p.y;
  }

  function addPos(y: Float, _: Float) {
    this.xMin = x;
    this.xMax = x;
    this.yMin = y;
    this.yMax = y;
  }

  function set(y: Float, width: Float, height: Float, _: Float) {
    this.xMin = x;
    this.yMin = y;
    this.xMax = x + width;
    this.yMax = y + height;
  }

  function setMin(_: h2d.col.PointImpl) {
    this.xMin = p.x;
    this.yMin = p.y;
  }

  function setMax(_: h2d.col.PointImpl) {
    this.xMax = p.x;
    this.yMax = p.y;
  }

  function doIntersect(_: h2d.col.Bounds) {
    this.xMin = this.xMin;
    this.yMin = this.yMin;
    this.xMax = this.xMax;
    this.yMax = this.yMax;
  }

  function doUnion(_: h2d.col.Bounds) {
    this.xMin = this.xMin;
    this.yMin = this.yMin;
    this.xMax = this.xMax;
    this.yMax = this.yMax;
  }

  function intersection(_: h2d.col.Bounds): h2d.col.Bounds {
    var i = new h2d.col.Bounds@598();
    i.xMin = this.xMin;
    i.yMin = this.yMin;
    i.xMax = this.xMax;
    i.yMax = this.yMax;
    i.xMax = i.xMin;
    i.yMax = i.yMin;
    return i;
  }

  function union(_: h2d.col.Bounds): h2d.col.Bounds {
    var i = new h2d.col.Bounds@598();
    i.xMin = this.xMin;
    i.yMin = this.yMin;
    i.xMax = this.xMax;
    i.yMax = this.yMax;
    return i;
  }

  function load(_: h2d.col.Bounds) {
    this.xMin = b.xMin;
    this.yMin = b.yMin;
    this.xMax = b.xMax;
    this.yMax = b.yMax;
  }

  function scalePivot(_: Float) {
    this.xMin = this.xMin * v;
    this.yMin = this.yMin * v;
    this.xMax = this.xMax * v;
    this.yMax = this.yMax * v;
  }

  function scaleCenter(_: Float) {
    var dx = this.xMax - this.xMin * 0.5 * v;
    var dy = this.yMax - this.yMin * 0.5 * v;
    var mx = this.xMax + this.xMin * 0.5;
    var my = this.yMax + this.yMin * 0.5;
    this.xMin = mx - dx;
    this.yMin = my - dy;
    this.xMax = mx + dx;
    this.yMax = my + dy;
  }

  function rotate(_: Float) {
    // math_cos@16700
    var cos = math_cos(angle);
    // math_sin@16701
    var sin = math_sin(angle);
    var x0 = this.xMin;
    var y0 = this.yMin;
    var x1 = this.xMax;
    var y1 = this.yMax;
    this.xMin = 100000000000000000000;
    this.yMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMax = -100000000000000000000;
    this.xMin = x0 * cos - y0 * sin;
    this.xMax = x0 * cos - y0 * sin;
    this.yMin = x0 * sin + y0 * cos;
    this.yMax = x0 * sin + y0 * cos;
    this.xMin = x1 * cos - y0 * sin;
    this.xMax = x1 * cos - y0 * sin;
    this.yMin = x1 * sin + y0 * cos;
    this.yMax = x1 * sin + y0 * cos;
    this.xMin = x0 * cos - y1 * sin;
    this.xMax = x0 * cos - y1 * sin;
    this.yMin = x0 * sin + y1 * cos;
    this.yMax = x0 * sin + y1 * cos;
    this.xMin = x1 * cos - y1 * sin;
    this.xMax = x1 * cos - y1 * sin;
    this.yMin = x1 * sin + y1 * cos;
    this.yMax = x1 * sin + y1 * cos;
  }

  function offset(dy: Float, _: Float) {
    this.xMin = this.xMin + dx;
    this.xMax = this.xMax + dx;
    this.yMin = this.yMin + dy;
    this.yMax = this.yMax + dy;
  }

  function getMin(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.xMin, this.yMin);
  }

  function getCenter(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.xMin + this.xMax * 0.5, this.yMin + this.yMax * 0.5);
  }

  function getSize(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.xMax - this.xMin, this.yMax - this.yMin);
  }

  function getMax(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.xMax, this.yMax);
  }

  function isEmpty(): Bool {
    if (this.xMax > this.xMin) {
    }
    if (this.yMax > this.yMin) {
    }
    return true;
  }

  function empty() {
    this.xMin = 100000000000000000000;
    this.yMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMax = -100000000000000000000;
  }

  function all() {
    this.xMin = -100000000000000000000;
    this.yMin = -100000000000000000000;
    this.xMax = 100000000000000000000;
    this.yMax = 100000000000000000000;
  }

  function clone(): h2d.col.Bounds {
    var b = new h2d.col.Bounds@598();
    b.xMin = this.xMin;
    b.yMin = this.yMin;
    b.xMax = this.xMax;
    b.yMax = this.yMax;
    return b;
  }

  function get_x(): Float {
    return this.xMin;
  }

  function get_y(): Float {
    return this.yMin;
  }

  function set_x(_: Float): Float {
    this.xMax = this.xMax + x - this.xMin;
    this.xMin = x;
    return x;
  }

  function set_y(_: Float): Float {
    this.yMax = this.yMax + y - this.yMin;
    this.yMin = y;
    return y;
  }

  function get_width(): Float {
    return this.xMax - this.xMin;
  }

  function get_height(): Float {
    return this.yMax - this.yMin;
  }

  function set_width(_: Float): Float {
    this.xMax = this.xMin + w;
    return w;
  }

  function set_height(_: Float): Float {
    this.yMax = this.yMin + h;
    return h;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    return "{" + string(new h2d.col.PointImpl@447(this.xMin, this.yMin)) + "," + string(new h2d.col.PointImpl@447(this.xMax - this.xMin, this.yMax - this.yMin)) + "}";
  }

  function toCircle(): h2d.col.Circle {
    var dx = this.xMax - this.xMin;
    var dy = this.yMax - this.yMin;
    return new h2d.col.Circle@21983(this.xMin + this.xMax * 0.5, this.yMin + this.yMax * 0.5, dx * dx + dy * dy * 0.5);
  }

  function __string(): hl.Bytes {
    // toString@3715
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

