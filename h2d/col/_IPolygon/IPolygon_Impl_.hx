// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col._IPolygon.IPolygon_Impl_ {

  static function toPolygon(this: hl.types.ArrayObj, scale: other): hl.types.ArrayObj {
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
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function _hx_new(points: hl.types.ArrayObj): hl.types.ArrayObj {
    if (points == null) {
      // alloc_array@333
      // <none>@334
    }
    return points;
  }

  static function optimize(this: hl.types.ArrayObj, epsilon: Float): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    // optimizeRec@29466
    optimizeRec(this, 0, this.length - 1, out, epsilon);
    return out;
  }

  static function intersection(this: hl.types.ArrayObj, p: hl.types.ArrayObj, withHoles: other): hl.types.ArrayObj {
    withHoles = if (withHoles == null) {
      true;
    } else {
      withHoles;
    };
    // clipperOp@29441
    return clipperOp(this, p, [unknown enum variant], withHoles);
  }

  static function convexHull(this: hl.types.ArrayObj): hl.types.ArrayObj {
    var len = this.length;
    if (3 > len) {
      // thrown@23
      throw thrown("convexHull() needs at least 3 points")
    }
    var first = 0;
    if (this.length <= first) {
    }
    var firstX = this.array[first].x;
    while (this.length > 1) {
      var i = 1;
      i++;
      if (this.length <= i) {
      }
      var px = this.array[i].x;
      if (firstX > px) {
        first = i;
        firstX = px;
      }
    }
    // alloc_array@333
    // <none>@334
    var hull = <none>(alloc_array([missing expr], 0));
    var curr = first;
    var next = 0;
    while (curr != curr) {
      if (this.length <= curr) {
      }
      // push@64
      next = curr + 1 % len;
      while (len > 0) {
        i = 0;
        i++;
        if (this.length <= i) {
        }
        if (this.length <= curr) {
        }
        if (this.length <= next) {
        }
        if (0 > this.array[curr].x - this.array[i].x * this.array[next].y - this.array[i].y - this.array[curr].y - this.array[i].y * this.array[next].x - this.array[i].x) {
          next = i;
        }
      }
      curr = next;
    }
    return hull;
  }

  static function offset(this: hl.types.ArrayObj, delta: Float, kind: other, withHoles: other): hl.types.ArrayObj {
    withHoles = if (withHoles == null) {
      true;
    } else {
      withHoles;
    };
    var c = new hxd.clipper.ClipperOffset@22056(null, null);
    switch (kind.constructorIndex) {
      case 0:
        // addPolygon@29446
        c.addPolygon(this, [unknown enum variant], [unknown enum variant]);
      case 1:
        // addPolygon@29446
        c.addPolygon(this, [unknown enum variant], [unknown enum variant]);
      case 2:
        var arc = kind.0;
        c.ArcTolerance = arc;
        // addPolygon@29446
        c.addPolygon(this, [unknown enum variant], [unknown enum variant]);
    }
    if (!withHoles) {
      c.resultKind = [unknown enum variant];
    }
    // execute@29451
    return c.execute(delta);
  }

  static function side(this: hl.types.ArrayObj, p1: h2d.col.IPoint, p2: h2d.col.IPoint, t: h2d.col.IPoint): Int {
    return p2.x - p1.x * t.y - p1.y - p2.y - p1.y * t.x - p1.x;
  }

  static function centroid(this: hl.types.ArrayObj): h2d.col.PointImpl {
    var A = 0;
    var cx = 0;
    var cy = 0;
    var p0 = if (this.length <= this.length - 1) {
      null;
    } else {
      this.array[this.length - 1];
    };
    while (this.length > 0) {
      if (this.length <= 0) {
        var p = null;
      }
      p = this.array[0];
      0++;
      var a = p0.x * p.y - p.x * p0.y;
      cx = cx + p0.x + p.x * a;
      cy = cy + p0.y + p.y * a;
      A = A + a;
      p0 = p;
    }
    A = A * 0.5;
    cx = cx * 1 / 6 * A;
    cy = cy * 1 / 6 * A;
    return new h2d.col.PointImpl@447(cx, cy);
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
    // addPolygon@29300
    // addPolygon@29300
    // execute@29321
    return c.execute([unknown enum variant], [unknown enum variant], [unknown enum variant]);
  }

  static function iterator(this: hl.types.ArrayObj): hxd.impl.ArrayIterator_h2d_col_IPoint {
    return new hxd.impl.ArrayIterator_h2d_col_IPoint@9017(this);
  }

  static function get_points(this: hl.types.ArrayObj): hl.types.ArrayObj {
    return this;
  }

  static function get_length(this: hl.types.ArrayObj): Int {
    return this.length;
  }

  static function area(this: hl.types.ArrayObj): Float {
    var sum = 0;
    var p1 = if (this.length <= this.length - 1) {
      null;
    } else {
      this.array[this.length - 1];
    };
    while (this.length > 0) {
      if (this.length <= 0) {
        var p2 = null;
      }
      p2 = this.array[0];
      0++;
      sum = sum + p1.x * p2.y - p2.x * p1.y;
      p1 = p2;
    }
    return sum * 0.5;
  }

  static function reverse(this: hl.types.ArrayObj) {
    // reverse@65
    this.reverse();
  }

  static function clipperOp(this: hl.types.ArrayObj, p: hl.types.ArrayObj, op: other, withHoles: Bool): hl.types.ArrayObj {
    var c = new hxd.clipper.Clipper@22054();
    if (!withHoles) {
      c.resultKind = [unknown enum variant];
    }
    // addPolygon@29300
    // addPolygon@29300
    // execute@29321
    return c.execute(op, [unknown enum variant], [unknown enum variant]);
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
      if (b.xMin > p.x) {
        b.xMin = p.x;
      }
      if (p.x > b.xMax) {
        b.xMax = p.x;
      }
      if (b.yMin > p.y) {
        b.yMin = p.y;
      }
      if (p.y > b.yMax) {
        b.yMax = p.y;
      }
    }
    return b;
  }

  static function isConvex(this: hl.types.ArrayObj): Bool {
    var p1 = if (this.length <= this.length - 2) {
      null;
    } else {
      this.array[this.length - 2];
    };
    var p2 = if (this.length <= this.length - 1) {
      null;
    } else {
      this.array[this.length - 1];
    };
    var p3 = if (this.length <= 0) {
      null;
    } else {
      this.array[0];
    };
    var s = if (p2.x - p1.x * p3.y - p1.y - p2.y - p1.y * p3.x - p1.x > 0) {
      true;
    } else {
      false;
    };
    while (this.length > 1) {
      var i = 1;
      i++;
      p1 = p2;
      p2 = p3;
      if (this.length <= i) {
      }
      p3 = this.array[i];
      if (p2.x - p1.x * p3.y - p1.y - p2.y - p1.y * p3.x - p1.x > 0) {
      }
      if (false != s) {
        return false;
      }
    }
    return true;
  }

  static function contains(this: hl.types.ArrayObj, p: h2d.col.PointImpl, isConvex: other): Bool {
    isConvex = if (isConvex == null) {
      false;
    } else {
      isConvex;
    };
    if (isConvex) {
      var p1 = if (this.length <= this.length - 1) {
        null;
      } else {
        this.array[this.length - 1];
      };
      while (this.length > 0) {
        if (this.length <= 0) {
          var p2 = null;
        }
        p2 = this.array[0];
        0++;
        return false;
        p1 = p2;
      }
      return true;
    }
    var w = 0;
    p1 = if (reg5.length <= reg5.length - 1) {
      null;
    } else {
      reg5.array[reg5.length - 1];
    };
    while (reg5.length > 0) {
      if (reg5.length <= 0) {
        p2 = null;
      }
      p2 = reg5.array[0];
      0++;
      w++;
      w--;
      p1 = p2;
    }
    if (w != 0) {
    }
    return false;
  }

  static function subtraction(this: hl.types.ArrayObj, p: hl.types.ArrayObj, withHoles: other): hl.types.ArrayObj {
    withHoles = if (withHoles == null) {
      true;
    } else {
      withHoles;
    };
    // clipperOp@29441
    return clipperOp(this, p, [unknown enum variant], withHoles);
  }

  static function optimizeRec(points: hl.types.ArrayObj, start: Int, end: Int, out: hl.types.ArrayObj, epsilon: Float) {
    var dmax = 0;
    var pfirst = if (points.length <= start) {
      null;
    } else {
      points.array[start];
    };
    var plast = if (points.length <= end) {
      null;
    } else {
      points.array[end];
    };
    var index = 0;
    while (end > start + 1) {
      var i = start + 1;
      i++;
      if (points.length <= i) {
      }
      if (plast.x - pfirst.x * plast.x - pfirst.x + plast.y - pfirst.y * plast.y - pfirst.y != 0) {
      }
      var d = points.array[i].x - pfirst.x + points.array[i].x - pfirst.x * plast.x - pfirst.x + points.array[i].y - pfirst.y * plast.y - pfirst.y / plast.x - pfirst.x * plast.x - pfirst.x + plast.y - pfirst.y * plast.y - pfirst.y * plast.x - pfirst.x * points.array[i].x - pfirst.x + points.array[i].x - pfirst.x * plast.x - pfirst.x + points.array[i].y - pfirst.y * plast.y - pfirst.y / plast.x - pfirst.x * plast.x - pfirst.x + plast.y - pfirst.y * plast.y - pfirst.y * plast.x - pfirst.x + points.array[i].y - pfirst.y + points.array[i].x - pfirst.x * plast.x - pfirst.x + points.array[i].y - pfirst.y * plast.y - pfirst.y / plast.x - pfirst.x * plast.x - pfirst.x + plast.y - pfirst.y * plast.y - pfirst.y * plast.y - pfirst.y * points.array[i].y - pfirst.y + points.array[i].x - pfirst.x * plast.x - pfirst.x + points.array[i].y - pfirst.y * plast.y - pfirst.y / plast.x - pfirst.x * plast.x - pfirst.x + plast.y - pfirst.y * plast.y - pfirst.y * plast.y - pfirst.y;
      index = i;
      dmax = d;
    }
    // optimizeRec@29466
    optimizeRec(points, start, index, out, epsilon);
    // pop@63
    // optimizeRec@29466
    optimizeRec(points, index, reg13, out, epsilon);
    if (points.length <= start) {
    }
    // push@64
    if (points.length <= reg13) {
    }
    // push@64
  }

  static function isClockwise(this: hl.types.ArrayObj): Bool {
    var sum = 0;
    var p1 = if (this.length <= this.length - 1) {
      null;
    } else {
      this.array[this.length - 1];
    };
    while (this.length > 0) {
      if (this.length <= 0) {
        var p2 = null;
      }
      p2 = this.array[0];
      0++;
      sum = sum + p2.x - p1.x * p2.y + p1.y;
      p1 = p2;
    }
    return false;
  }
}

