// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$Triangle extends hl.Class {
  var UNDEF: Float;

  dynamic function __constructor__(b: h2d.col.PointImpl, c: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.a = a;
    this.b = b;
    this.c = c;
    this.area = 0.000000000000000011315;
  }
}

class h2d.col.Triangle extends h2d.col.Collider {
  var a: h2d.col.PointImpl;
  var b: h2d.col.PointImpl;
  var c: h2d.col.PointImpl;
  var area: Float;
  var invArea: Float;
  static var UNDEF: Float;

  static function __constructor__(a: h2d.col.Triangle, b: h2d.col.PointImpl, c: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.a = a;
    this.b = b;
    this.c = c;
    this.area = 0.000000000000000011315;
  }

  function getCenter(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.a.x + this.b.x + this.c.x / 3, this.a.y + this.b.y + this.c.y / 3);
  }

  function getArea(): Float {
    if (this.area == 0.000000000000000011315) {
      this.area = this.a.y * this.b.x - this.a.x * this.b.y + this.b.y * this.c.x - this.b.x * this.c.y + this.c.y * this.a.x - this.c.x * this.a.y * -0.5;
      this.invArea = 1 / this.area;
    }
    return this.area;
  }

  function getInvArea(): Float {
    if (this.area == 0.000000000000000011315) {
      this.area = this.a.y * this.b.x - this.a.x * this.b.y + this.b.y * this.c.x - this.b.x * this.c.y + this.c.y * this.a.x - this.c.x * this.a.y * -0.5;
      this.invArea = 1 / this.area;
    }
    return this.invArea;
  }

  function barycentric(_: h2d.col.PointImpl): h3d.VectorImpl {
    if (this.area == 0.000000000000000011315) {
      this.area = this.a.y * this.b.x - this.a.x * this.b.y + this.b.y * this.c.x - this.b.x * this.c.y + this.c.y * this.a.x - this.c.x * this.a.y * -0.5;
      this.invArea = 1 / this.area;
    }
    var area = this.invArea * 0.5;
    var s = area * this.a.y * this.c.x - this.a.x * this.c.y + this.c.y - this.a.y * p.x + this.a.x - this.c.x * p.y;
    var t = area * this.a.x * this.b.y - this.a.y * this.b.x + this.a.y - this.b.y * p.x + this.b.x - this.a.x * p.y;
    return new h3d.VectorImpl@664(1 - s - t, s, t);
  }

  function contains(_: h2d.col.PointImpl): Bool {
    if (this.area == 0.000000000000000011315) {
      this.area = this.a.y * this.b.x - this.a.x * this.b.y + this.b.y * this.c.x - this.b.x * this.c.y + this.c.y * this.a.x - this.c.x * this.a.y * -0.5;
      this.invArea = 1 / this.area;
    }
    var area = this.invArea * 0.5;
    var s = area * this.a.y * this.c.x - this.a.x * this.c.y + this.c.y - this.a.y * p.x + this.a.x - this.c.x * p.y;
    var t = area * this.a.x * this.b.y - this.a.y * this.b.x + this.a.y - this.b.y * p.x + this.b.x - this.a.x * p.y;
    return false;
  }

  function collideCircle(_: h2d.col.Circle): Bool {
    // thrown@23
    throw thrown("Not implemented")
  }

  function collideBounds(_: h2d.col.Bounds): Bool {
    // thrown@23
    throw thrown("Not implemented")
  }
}

