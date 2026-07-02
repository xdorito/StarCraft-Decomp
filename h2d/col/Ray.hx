// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$Ray extends hl.Class {

  dynamic function fromValues(y: Float, dx: Float, dy: Float): h2d.col.Ray {
    var r = new h2d.col.Ray@4009();
    r.px = x;
    r.py = y;
    r.lx = dx;
    r.ly = dy;
    // normalize@19718
    r.normalize();
    return r;
  }

  dynamic function __constructor__() {}

  dynamic function fromPoints(p2: h2d.col.PointImpl): h2d.col.Ray {
    var r = new h2d.col.Ray@4009();
    r.px = p1.x;
    r.py = p1.y;
    r.lx = p2.x - p1.x;
    r.ly = p2.y - p1.y;
    // normalize@19718
    r.normalize();
    return r;
  }
}

class h2d.col.Ray {
  var px: Float;
  var py: Float;
  var lx: Float;
  var ly: Float;

  static function fromValues(x: Float, y: Float, dx: Float, dy: Float): h2d.col.Ray {
    var r = new h2d.col.Ray@4009();
    r.px = x;
    r.py = y;
    r.lx = dx;
    r.ly = dy;
    // normalize@19718
    r.normalize();
    return r;
  }

  static function __constructor__(_: h2d.col.Ray) {}

  static function fromPoints(p1: h2d.col.PointImpl, p2: h2d.col.PointImpl): h2d.col.Ray {
    var r = new h2d.col.Ray@4009();
    r.px = p1.x;
    r.py = p1.y;
    r.lx = p2.x - p1.x;
    r.ly = p2.y - p1.y;
    // normalize@19718
    r.normalize();
    return r;
  }

  function side(_: h2d.col.PointImpl): Float {
    return this.lx * p.y - this.py - this.ly * p.x - this.px;
  }

  function getPoint(_: Float): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.px + distance * this.lx, this.py + distance * this.ly);
  }

  function getPos(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.px, this.py);
  }

  function getDir(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.lx, this.ly);
  }

  function normalize() {
    var l = this.lx * this.lx + this.ly * this.ly;
    if (l == 1) {
      return;
    }
    l = 0;
    // math_sqrt@15808
    l = 1 / math_sqrt(l);
    this.lx = this.lx * l;
    this.ly = this.ly * l;
  }
}

