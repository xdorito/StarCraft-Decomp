// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.tools.ConvexHull {
  var points: hl.Bytes;
  var triangles: hl.Bytes;
  var pointCount: Int;
  var triangleCount: Int;
  var volume: Float;
  var centerX: Float;
  var centerY: Float;
  var centerZ: Float;
  var meshId: Int;
  var boundsMinX: Float;
  var boundsMinY: Float;
  var boundsMinZ: Float;
  var boundsMaxX: Float;
  var boundsMaxY: Float;
  var boundsMaxZ: Float;

  static function __constructor__(_: other) {}
}

