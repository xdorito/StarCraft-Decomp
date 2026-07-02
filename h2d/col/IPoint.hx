// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$IPoint extends hl.Class {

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

class h2d.col.IPoint {
  var x: Int;
  var y: Int;

  static function __constructor__(x: h2d.col.IPoint, y: other, _: other) {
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

  function load(_: h2d.col.IPoint) {
    this.x = p.x;
    this.y = p.y;
  }

  function scale(_: Int) {
    this.x = this.x * v;
    this.y = this.y * v;
  }

  function scaled(_: Int): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.x * v, this.y * v);
  }

  function distanceSq(_: h2d.col.IPoint): Int {
    var dx = this.x - p.x;
    var dy = this.y - p.y;
    return dx * dx + dy * dy;
  }

  function distance(_: h2d.col.IPoint): Float {
    // math_sqrt@15808
    return math_sqrt(this.x - p.x * this.x - p.x + this.y - p.y * this.y - p.y);
  }

  function toString(): <none> {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "{" + this.x + "," + this.y + "}";
  }

  function sub(_: h2d.col.IPoint): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.x - p.x, this.y - p.y);
  }

  function add(_: h2d.col.IPoint): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.x + p.x, this.y + p.y);
  }

  function equals(_: h2d.col.IPoint): Bool {
    if (this.x == other.x) {
    }
    if (this.y == other.y) {
    }
    return false;
  }

  function dot(_: h2d.col.IPoint): Int {
    return this.x * p.x + this.y * p.y;
  }

  function lengthSq(): Int {
    return this.x * this.x + this.y * this.y;
  }

  function length(): Float {
    // math_sqrt@15808
    return math_sqrt(this.x * this.x + this.y * this.y);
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

  function clone(): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.x, this.y);
  }

  function cross(_: h2d.col.IPoint): Int {
    return this.x * p.y - this.y * p.x;
  }

  function toPoint(_: other): h2d.col.PointImpl {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    return new h2d.col.PointImpl@447(this.x * scale, this.y * scale);
  }

  function __string(): hl.Bytes {
    // toString@18100
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

