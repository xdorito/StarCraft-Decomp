// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$PolygonCollider extends hl.Class {

  dynamic function __constructor__(isConvex: hl.types.ArrayObj, _: other) {
    isConvex = if (isConvex == null) {
      false;
    } else {
      isConvex;
    };
    this.polygons = polygons;
    this.isConvex = isConvex;
  }
}

class h2d.col.PolygonCollider extends h2d.col.Collider {
  var polygons: hl.types.ArrayObj;
  var isConvex: Bool;

  static function __constructor__(polygons: h2d.col.PolygonCollider, isConvex: hl.types.ArrayObj, _: other) {
    isConvex = if (isConvex == null) {
      false;
    } else {
      isConvex;
    };
    this.polygons = polygons;
    this.isConvex = isConvex;
  }

  function contains(_: h2d.col.PointImpl): Bool {
    if (this.polygons == null) {
      return false;
    }
    // contains@29529
    return contains(this.polygons, p, this.isConvex);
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

