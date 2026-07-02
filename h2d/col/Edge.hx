// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.Edge {
  var id: Int;
  var lPoint: h2d.col.PointImpl;
  var rPoint: h2d.col.PointImpl;
  var lCell: h2d.col.Cell;
  var rCell: h2d.col.Cell;
  var va: h2d.col.PointImpl;
  var vb: h2d.col.PointImpl;

  static function __constructor__(lPoint: h2d.col.Edge, rPoint: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.lPoint = lPoint;
    this.rPoint = rPoint;
    this.vb = null;
    this.va = null;
  }
}

