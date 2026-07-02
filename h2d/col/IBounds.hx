// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$IBounds extends hl.Class {

  dynamic function fromPoints(max: h2d.col.IPoint): h2d.col.IBounds {
    var b = new h2d.col.IBounds@3740();
    b.xMin = min.x;
    b.yMin = min.y;
    b.xMax = max.x;
    b.yMax = max.y;
    return b;
  }

  dynamic function fromValues(y0: Int, width: Int, height: Int): h2d.col.IBounds {
    var b = new h2d.col.IBounds@3740();
    b.xMin = x0;
    b.yMin = y0;
    b.xMax = x0 + width;
    b.yMax = y0 + height;
    return b;
  }

  dynamic function __constructor__() {
    this.xMin = 2147483647;
    this.yMin = 2147483647;
    this.xMax = -2147483648;
    this.yMax = -2147483648;
  }
}

class h2d.col.IBounds {
  var xMin: Int;
  var yMin: Int;
  var xMax: Int;
  var yMax: Int;

  static function fromPoints(min: h2d.col.IPoint, max: h2d.col.IPoint): h2d.col.IBounds {
    var b = new h2d.col.IBounds@3740();
    b.xMin = min.x;
    b.yMin = min.y;
    b.xMax = max.x;
    b.yMax = max.y;
    return b;
  }

  static function fromValues(x0: Int, y0: Int, width: Int, height: Int): h2d.col.IBounds {
    var b = new h2d.col.IBounds@3740();
    b.xMin = x0;
    b.yMin = y0;
    b.xMax = x0 + width;
    b.yMax = y0 + height;
    return b;
  }

  static function __constructor__(_: h2d.col.IBounds) {
    this.xMin = 2147483647;
    this.yMin = 2147483647;
    this.xMax = -2147483648;
    this.yMax = -2147483648;
  }

  function toBounds(_: other): h2d.col.Bounds {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    new h2d.col.Bounds@598().xMin = this.xMin * scale;
    new h2d.col.Bounds@598().yMin = this.yMin * scale;
    new h2d.col.Bounds@598().xMax = this.xMin * scale + this.xMax - this.xMin * scale;
    new h2d.col.Bounds@598().yMax = this.yMin * scale + this.yMax - this.yMin * scale;
    return new h2d.col.Bounds@598();
  }

  function intersects(_: h2d.col.IBounds): Bool {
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

  function contains(_: h2d.col.IPoint): Bool {
    if (this.xMin <= p.x) {
      if (this.xMax > p.x) {
        if (this.yMin <= p.y) {
        }
      }
    }
    if (this.yMax > p.y) {
    }
    return false;
  }

  function addBounds(_: h2d.col.IBounds) {
    if (this.xMin > b.xMin) {
      this.xMin = b.xMin;
    }
    if (b.xMax > this.xMax) {
      this.xMax = b.xMax;
    }
    if (this.yMin > b.yMin) {
      this.yMin = b.yMin;
    }
    if (b.yMax > this.yMax) {
      this.yMax = b.yMax;
    }
  }

  function addPoint(_: h2d.col.IPoint) {
    if (this.xMin > p.x) {
      this.xMin = p.x;
    }
    if (p.x > this.xMax) {
      this.xMax = p.x;
    }
    if (this.yMin > p.y) {
      this.yMin = p.y;
    }
    if (p.y > this.yMax) {
      this.yMax = p.y;
    }
  }

  function addPos(y: Int, _: Int) {
    if (this.xMin > x) {
      this.xMin = x;
    }
    if (x > this.xMax) {
      this.xMax = x;
    }
    if (this.yMin > y) {
      this.yMin = y;
    }
    if (y > this.yMax) {
      this.yMax = y;
    }
  }

  function set(y: Int, width: Int, height: Int, _: Int) {
    this.xMin = x;
    this.yMin = y;
    this.xMax = x + width;
    this.yMax = y + height;
  }

  function setMin(_: h2d.col.IPoint) {
    this.xMin = p.x;
    this.yMin = p.y;
  }

  function setMax(_: h2d.col.IPoint) {
    this.xMax = p.x;
    this.yMax = p.y;
  }

  function doIntersect(_: h2d.col.IBounds) {
    if (b.xMin > this.xMin) {
    }
    this.xMin = this.xMin;
    if (b.yMin > this.yMin) {
    }
    this.yMin = this.yMin;
    if (this.xMax > b.xMax) {
    }
    this.xMax = this.xMax;
    if (this.yMax > b.yMax) {
    }
    this.yMax = this.yMax;
  }

  function doUnion(_: h2d.col.IBounds) {
    if (this.xMin > b.xMin) {
    }
    this.xMin = this.xMin;
    if (this.yMin > b.yMin) {
    }
    this.yMin = this.yMin;
    if (b.xMax > this.xMax) {
    }
    this.xMax = this.xMax;
    if (b.yMax > this.yMax) {
    }
    this.yMax = this.yMax;
  }

  function intersection(_: h2d.col.IBounds): h2d.col.IBounds {
    var i = new h2d.col.IBounds@3740();
    if (b.xMin > this.xMin) {
    }
    i.xMin = this.xMin;
    if (b.yMin > this.yMin) {
    }
    i.yMin = this.yMin;
    if (this.xMax > b.xMax) {
    }
    i.xMax = this.xMax;
    if (this.yMax > b.yMax) {
    }
    i.yMax = this.yMax;
    if (i.xMin > i.xMax) {
      i.xMax = i.xMin;
    }
    if (i.yMin > i.yMax) {
      i.yMax = i.yMin;
    }
    return i;
  }

  function union(_: h2d.col.IBounds): h2d.col.IBounds {
    var i = new h2d.col.IBounds@3740();
    if (this.xMin > b.xMin) {
    }
    i.xMin = this.xMin;
    if (this.yMin > b.yMin) {
    }
    i.yMin = this.yMin;
    if (b.xMax > this.xMax) {
    }
    i.xMax = this.xMax;
    if (b.yMax > this.yMax) {
    }
    i.yMax = this.yMax;
    return i;
  }

  function load(_: h2d.col.IBounds) {
    this.xMin = b.xMin;
    this.yMin = b.yMin;
    this.xMax = b.xMax;
    this.yMax = b.yMax;
  }

  function offset(dy: Int, _: Int) {
    this.xMin = this.xMin + dx;
    this.xMax = this.xMax + dx;
    this.yMin = this.yMin + dy;
    this.yMax = this.yMax + dy;
  }

  function getMin(): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.xMin, this.yMin);
  }

  function getCenter(): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.xMin + this.xMax >> 1, this.yMin + this.yMax >> 1);
  }

  function getSize(): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.xMax - this.xMin, this.yMax - this.yMin);
  }

  function getMax(): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.xMax, this.yMax);
  }

  function isEmpty(): Bool {
    if (this.xMax > this.xMin) {
    }
    if (this.yMax > this.yMin) {
    }
    return true;
  }

  function empty() {
    this.xMin = 2147483647;
    this.yMin = 2147483647;
    this.xMax = -2147483648;
    this.yMax = -2147483648;
  }

  function all() {
    this.xMin = -2147483648;
    this.yMin = -2147483648;
    this.xMax = 2147483647;
    this.yMax = 2147483647;
  }

  function clone(): h2d.col.IBounds {
    var b = new h2d.col.IBounds@3740();
    b.xMin = this.xMin;
    b.yMin = this.yMin;
    b.xMax = this.xMax;
    b.yMax = this.yMax;
    return b;
  }

  function get_x(): Int {
    return this.xMin;
  }

  function get_y(): Int {
    return this.yMin;
  }

  function set_x(_: Int): Int {
    this.xMax = this.xMax + x - this.xMin;
    this.xMin = x;
    return x;
  }

  function set_y(_: Int): Int {
    this.yMax = this.yMax + y - this.yMin;
    this.yMin = y;
    return y;
  }

  function get_width(): Int {
    return this.xMax - this.xMin;
  }

  function get_height(): Int {
    return this.yMax - this.yMin;
  }

  function set_width(_: Int): Int {
    this.xMax = this.xMin + w;
    return w;
  }

  function set_height(_: Int): Int {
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
    return "{" + string(new h2d.col.IPoint@3742(this.xMin, this.yMin)) + "," + string(new h2d.col.IPoint@3742(this.xMax - this.xMin, this.yMax - this.yMin)) + "}";
  }

  function __string(): hl.Bytes {
    // toString@18536
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

