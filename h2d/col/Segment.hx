// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$Segment extends hl.Class {

  dynamic function __constructor__(p2: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.x = p1.x;
    this.y = p1.y;
    this.dx = p2.x - this.x;
    this.dy = p2.y - this.y;
    this.lenSq = this.dx * this.dx + this.dy * this.dy;
    this.invLenSq = 1 / this.lenSq;
  }
}

class h2d.col.Segment {
  var x: Float;
  var y: Float;
  var dx: Float;
  var dy: Float;
  var lenSq: Float;
  var invLenSq: Float;

  static function __constructor__(p1: h2d.col.Segment, p2: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.x = p1.x;
    this.y = p1.y;
    this.dx = p2.x - this.x;
    this.dy = p2.y - this.y;
    this.lenSq = this.dx * this.dx + this.dy * this.dy;
    this.invLenSq = 1 / this.lenSq;
  }

  function setPoints(p2: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.x = p1.x;
    this.y = p1.y;
    this.dx = p2.x - this.x;
    this.dy = p2.y - this.y;
    this.lenSq = this.dx * this.dx + this.dy * this.dy;
    this.invLenSq = 1 / this.lenSq;
  }

  function side(_: h2d.col.PointImpl): Float {
    return this.dx * p.y - this.y - this.dy * p.x - this.x;
  }

  function distanceSq(_: h2d.col.PointImpl): Float {
    var px = p.x - this.x;
    var py = p.y - this.y;
    var t = px * this.dx + py * this.dy;
    return px * px + py * py;
    var kx = p.x - this.x + this.dx;
    var ky = p.y - this.y + this.dy;
    return kx * kx + ky * ky;
    var tl2 = t * this.invLenSq;
    var pdx = this.x + tl2 * this.dx - p.x;
    var pdy = this.y + tl2 * this.dy - p.y;
    return pdx * pdx + pdy * pdy;
  }

  function distance(_: h2d.col.PointImpl): Float {
    // math_sqrt@15808
    return math_sqrt(this.x + p.x - this.x * this.dx + p.y - this.y * this.dy * this.invLenSq * this.dx - p.x * this.x + p.x - this.x * this.dx + p.y - this.y * this.dy * this.invLenSq * this.dx - p.x + this.y + p.x - this.x * this.dx + p.y - this.y * this.dy * this.invLenSq * this.dy - p.y * this.y + p.x - this.x * this.dx + p.y - this.y * this.dy * this.invLenSq * this.dy - p.y);
  }

  function project(out: h2d.col.PointImpl, _: h2d.col.PointImpl): h2d.col.PointImpl {
    var px = p.x - this.x;
    var py = p.y - this.y;
    var t = px * this.dx + py * this.dy;
    if (out == null) {
      out = new h2d.col.PointImpl@447(0, 0);
    }
    out.x = this.x;
    out.y = this.y;
    out.x = this.x + this.dx;
    out.y = this.y + this.dy;
    var tl2 = t * this.invLenSq;
    out.x = this.x + tl2 * this.dx;
    out.y = this.y + tl2 * this.dy;
    return out;
  }

  function lineIntersection(pt: h2d.col.Ray, _: h2d.col.PointImpl): h2d.col.PointImpl {
    return null;
    var u = r.lx * this.y - r.py - r.ly * this.x - r.px / r.ly * this.dx - r.lx * this.dy;
    if (0 <= u) {
    }
    return null;
    if (pt == null) {
      pt = new h2d.col.PointImpl@447(0, 0);
    }
    pt.x = this.x + u * this.dx;
    pt.y = this.y + u * this.dy;
    return pt;
  }
}

