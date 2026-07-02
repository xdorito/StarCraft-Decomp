// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.DelaunayTriangle {
  var p1: h2d.col.PointImpl;
  var p2: h2d.col.PointImpl;
  var p3: h2d.col.PointImpl;

  static function __constructor__(p1: h2d.col.DelaunayTriangle, p2: h2d.col.PointImpl, p3: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.p1 = p1;
    this.p2 = p2;
    this.p3 = p3;
  }
}

