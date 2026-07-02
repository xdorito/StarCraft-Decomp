// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col._IPolygons.IPolygons_Impl_ {

  static function intersection(this: hl.types.ArrayObj, p: hl.types.ArrayObj, withHoles: other): hl.types.ArrayObj {
    withHoles = if (withHoles == null) {
      true;
    } else {
      withHoles;
    };
    // clipperOp@29478
    return clipperOp(this, p, [unknown enum variant], withHoles);
  }

  static function offset(this: hl.types.ArrayObj, delta: Float, kind: other, withHoles: other): hl.types.ArrayObj {
    withHoles = if (withHoles == null) {
      true;
    } else {
      withHoles;
    };
    if (this.length == 0) {
      if (null == null) {
        // alloc_array@333
        // <none>@334
      }
      return null;
    }
    var c = new hxd.clipper.ClipperOffset@22056(null, null);
    switch (kind.constructorIndex) {
      case 0:
        // addPolygons@29447
        c.addPolygons(this, [unknown enum variant], [unknown enum variant]);
      case 1:
        // addPolygons@29447
        c.addPolygons(this, [unknown enum variant], [unknown enum variant]);
      case 2:
        var arc = kind.0;
        c.ArcTolerance = arc;
        // addPolygons@29447
        c.addPolygons(this, [unknown enum variant], [unknown enum variant]);
    }
    if (!withHoles) {
      c.resultKind = [unknown enum variant];
    }
    // execute@29451
    return c.execute(delta);
  }

  static function toPolygons(this: hl.types.ArrayObj, scale: other): hl.types.ArrayObj {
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
      // toPolygon@29287
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function iterator(this: hl.types.ArrayObj): hxd.impl.ArrayIterator_h2d_col_IPolygon {
    return new hxd.impl.ArrayIterator_h2d_col_IPolygon@9030(this);
  }

  static function get_length(this: hl.types.ArrayObj): Int {
    return this.length;
  }

  static function _hx_new(polygons: hl.types.ArrayObj): hl.types.ArrayObj {
    if (polygons == null) {
      // alloc_array@333
      // <none>@334
    }
    return polygons;
  }

  static function get_polygons(this: hl.types.ArrayObj): hl.types.ArrayObj {
    return this;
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
      // contains@29464
      if (contains(pl, p, isConvex)) {
        return true;
      }
    }
    return false;
  }

  static function getBounds(this: hl.types.ArrayObj, b: h2d.col.IBounds): h2d.col.IBounds {
    if (b == null) {
      b = new h2d.col.IBounds@3740();
    }
    while (this.length > 0) {
      if (this.length <= 0) {
        var p = null;
      }
      p = this.array[0];
      0++;
      // getBounds@29288
    }
    return b;
  }

  static function union(this: hl.types.ArrayObj, p: hl.types.ArrayObj, withHoles: other): hl.types.ArrayObj {
    withHoles = if (withHoles == null) {
      true;
    } else {
      withHoles;
    };
    var c = new hxd.clipper.Clipper@22054();
    if (!withHoles) {
      c.resultKind = [unknown enum variant];
    }
    // addPolygons@29299
    if (p != null) {
      // addPolygons@29299
    }
    // execute@29321
    return c.execute([unknown enum variant], [unknown enum variant], [unknown enum variant]);
  }

  static function subtraction(this: hl.types.ArrayObj, p: hl.types.ArrayObj, withHoles: other): hl.types.ArrayObj {
    withHoles = if (withHoles == null) {
      true;
    } else {
      withHoles;
    };
    // clipperOp@29478
    return clipperOp(this, p, [unknown enum variant], withHoles);
  }

  static function clipperOp(this: hl.types.ArrayObj, p: hl.types.ArrayObj, op: other, withHoles: Bool): hl.types.ArrayObj {
    var c = new hxd.clipper.Clipper@22054();
    if (!withHoles) {
      c.resultKind = [unknown enum variant];
    }
    // addPolygons@29299
    // addPolygons@29299
    // execute@29321
    return c.execute(op, [unknown enum variant], [unknown enum variant]);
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
      // optimize@29465
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

