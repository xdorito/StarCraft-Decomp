// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col._Polygons.Polygons_Impl_ {

  static function get_length(this: hl.types.ArrayObj): Int {
    return this.length;
  }

  static function toIPolygons(this: hl.types.ArrayObj, scale: other): hl.types.ArrayObj {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    // alloc_array@333
    // <none>@334
    while (this.length > 0) {
      if (this.length <= 0) {
        var p = null;
      }
      p = this.array[0];
      0++;
      // toIPolygon@29499
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function optimize(this: hl.types.ArrayObj, epsilon: Float): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (this.length > 0) {
      if (this.length <= 0) {
        var p = null;
      }
      p = this.array[0];
      0++;
      // optimize@29526
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function getCollider(this: hl.types.ArrayObj, isConvex: other): h2d.col.PolygonCollider {
    isConvex = if (isConvex == null) {
      false;
    } else {
      isConvex;
    };
    return new h2d.col.PolygonCollider@9045(this, isConvex);
  }

  static function contains(this: hl.types.ArrayObj, p: h2d.col.PointImpl, isConvex: other): Bool {
    isConvex = if (isConvex == null) {
      false;
    } else {
      isConvex;
    };
    while (this.length > 0) {
      if (this.length <= 0) {
        var pl = null;
      }
      pl = this.array[0];
      0++;
      // contains@29516
      if (contains(pl, p, isConvex)) {
        return true;
      }
    }
    return false;
  }

  static function getBounds(this: hl.types.ArrayObj, b: h2d.col.Bounds): h2d.col.Bounds {
    if (b == null) {
      b = new h2d.col.Bounds@598();
    }
    while (this.length > 0) {
      if (this.length <= 0) {
        var p = null;
      }
      p = this.array[0];
      0++;
      // getBounds@29500
    }
    return b;
  }

  static function get_polygons(this: hl.types.ArrayObj): hl.types.ArrayObj {
    return this;
  }

  static function iterator(this: hl.types.ArrayObj): hxd.impl.ArrayIterator_h2d_col_Polygon {
    return new hxd.impl.ArrayIterator_h2d_col_Polygon@9061(this);
  }

  static function _hx_new(polygons: hl.types.ArrayObj): hl.types.ArrayObj {
    if (polygons == null) {
      // alloc_array@333
      // <none>@334
    }
    return polygons;
  }
}

