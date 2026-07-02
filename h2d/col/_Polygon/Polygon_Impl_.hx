// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col._Polygon.Polygon_Impl_ {

  static function isConvex(this: hl.types.ArrayObj): Bool {
    if (4 > this.length) {
      return true;
    }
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
    var s = true;
    s = false;
    while (this.length > 1) {
      var i = 1;
      i++;
      p1 = p2;
      p2 = p3;
      if (this.length <= i) {
      }
      p3 = this.array[i];
      if (false != s) {
        return false;
      }
    }
    return true;
  }

  static function get_points(this: hl.types.ArrayObj): hl.types.ArrayObj {
    return this;
  }

  static function iterator(this: hl.types.ArrayObj): hxd.impl.ArrayIterator_h2d_col_Point {
    return new hxd.impl.ArrayIterator_h2d_col_Point@9041(this);
  }

  static function fastTriangulate(this: hl.types.ArrayObj): hl.types.ArrayBytes_Int {
    // triangulate_anon_y_Float_x_Float@11122
    return new hxd.earcut.Earcut@1793().triangulate_anon_y_Float_x_Float(this, null);
  }

  static function intersect(this: hl.types.ArrayObj, p1: h2d.col.PointImpl, q1: h2d.col.PointImpl, p2: h2d.col.PointImpl, q2: h2d.col.PointImpl): Bool {
    var s1 = if (q1.x - p1.x * p2.y - p1.y - q1.y - p1.y * p2.x - p1.x == 0) {
      0;
    } else {
      s1 = 1;
      -1;
    };
    var s2 = if (q1.x - p1.x * q2.y - p1.y - q1.y - p1.y * q2.x - p1.x == 0) {
      0;
    } else {
      s2 = 1;
      -1;
    };
    var s3 = if (q2.x - p2.x * p1.y - p2.y - q2.y - p2.y * p1.x - p2.x == 0) {
      0;
    } else {
      s3 = 1;
      -1;
    };
    var s4 = if (q2.x - p2.x * q1.y - p2.y - q2.y - p2.y * q1.x - p2.x == 0) {
      0;
    } else {
      s4 = 1;
      -1;
    };
    if (s1 != s2) {
      if (s3 != s4) {
        return true;
      }
    }
    if (s1 == 0) {
    }
    if (!false) {
      if (s2 == 0) {
      }
    }
    if (!true) {
      if (s3 == 0) {
      }
    }
    if (!true) {
      if (s4 == 0) {
      }
    }
    if (true) {
      return true;
    }
    return false;
  }

  static function orientation(this: hl.types.ArrayObj, p: h2d.col.PointImpl, q: h2d.col.PointImpl, r: h2d.col.PointImpl): Int {
    var v = q.x - p.x * r.y - p.y - q.y - p.y * r.x - p.x;
    if (v == 0) {
      return 0;
    }
    return 1;
    return -1;
  }

  static function side(this: hl.types.ArrayObj, p1: h2d.col.PointImpl, p2: h2d.col.PointImpl, t: h2d.col.PointImpl): Float {
    return p2.x - p1.x * t.y - p1.y - p2.y - p1.y * t.x - p1.x;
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

  static function selfIntersecting(this: hl.types.ArrayObj): Bool {
    if (4 > this.length) {
      return false;
    }
    while (this.length - 2 > 0) {
      var i = 0;
      i++;
      if (this.length <= i) {
        var p1 = null;
      }
      p1 = this.array[i];
      if (this.length <= i + 1) {
        var q1 = null;
      }
      q1 = this.array[i + 1];
      while (this.length > i + 2) {
        var j = i + 2;
        j++;
        if (this.length <= j) {
          var p2 = null;
        }
        p2 = this.array[j];
        if (this.length <= j + 1 % this.length) {
          var q2 = null;
        }
        q2 = this.array[j + 1 % this.length];
        if (q2 != p1) {
          // intersect@29524
          if (intersect(this, p1, q1, p2, q2)) {
            return true;
          }
        }
      }
    }
    return false;
  }

  static function toIPolygon(this: hl.types.ArrayObj, scale: other): hl.types.ArrayObj {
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

  static function onSegment(this: hl.types.ArrayObj, p: h2d.col.PointImpl, q: h2d.col.PointImpl, r: h2d.col.PointImpl): Bool {
    return false;
    return false;
    return false;
    return false;
    return true;
  }

  static function get_length(this: hl.types.ArrayObj): Int {
    return this.length;
  }

  static function transformed(this: hl.types.ArrayObj, mat: h2d.col.Matrix): hl.types.ArrayObj {
    // copy@78
    var ret = this.copy();
    while (ret.length > 0) {
      var i = 0;
      i++;
      if (ret.length <= i) {
      }
      if (ret.length <= i) {
        // __expand@84
        ret.__expand(i);
      }
      ret.array[i] = new h2d.col.PointImpl@447(mat.a * ret.array[i].x + mat.c * ret.array[i].y + mat.x, mat.b * ret.array[i].x + mat.d * ret.array[i].y + mat.y);
    }
    if (ret == null) {
      // alloc_array@333
      // <none>@334
    }
    return ret;
  }

  static function transform(this: hl.types.ArrayObj, mat: h2d.col.Matrix) {
    while (this.length > 0) {
      var i = 0;
      i++;
      if (this.length <= i) {
      }
      this.array[i].x = mat.a * this.array[i].x + mat.c * this.array[i].y + mat.x;
      this.array[i].y = mat.b * this.array[i].x + mat.d * this.array[i].y + mat.y;
    }
  }

  static function optimize(this: hl.types.ArrayObj, epsilon: Float): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    // optimizeRec@29527
    optimizeRec(this, 0, this.length - 1, out, epsilon);
    return out;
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
      b.xMin = p.x;
      b.xMax = p.x;
      b.yMin = p.y;
      b.yMax = p.y;
    }
    return b;
  }

  static function getCollider(this: hl.types.ArrayObj, isConvex: other): h2d.col.PolygonCollider {
    isConvex = if (isConvex == null) {
      false;
    } else {
      isConvex;
    };
    [missing expr][0] = this;
    return new h2d.col.PolygonCollider@9045([missing expr], isConvex);
  }

  static function distance(this: hl.types.ArrayObj, pt: h2d.col.PointImpl, outside: other): Float {
    // distanceSq@29520
    // math_sqrt@15808
    return math_sqrt(distanceSq(this, pt, outside));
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
    // optimizeRec@29527
    optimizeRec(points, start, index, out, epsilon);
    // pop@63
    // optimizeRec@29527
    optimizeRec(points, index, reg13, out, epsilon);
    if (points.length <= start) {
    }
    // push@64
    if (points.length <= reg13) {
    }
    // push@64
  }

  static function xSort(this: hl.types.ArrayObj, a: h2d.col.PointImpl, b: h2d.col.PointImpl): Int {
    if (a.x == b.x) {
      return -1;
      return 1;
    }
    return -1;
    return 1;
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
      sum = sum + p2.x * p1.y - p1.x * p2.y;
      p1 = p2;
    }
    return sum * 0.5;
  }

  static function projectPoint(this: hl.types.ArrayObj, pt: h2d.col.PointImpl, out: h2d.col.PointImpl): h2d.col.PointImpl {
    var p1 = if (this.length <= this.length - 1) {
      null;
    } else {
      this.array[this.length - 1];
    };
    var _this.x = 0;
    var _this.y = 0;
    if (out == null) {
      out = new h2d.col.PointImpl@447(0, 0);
    }
    var minDistSq = 10000000000;
    while (this.length > 0) {
      if (this.length <= 0) {
        var p2 = null;
      }
      p2 = this.array[0];
      0++;
      if (reg20 == null) {
      }
      new h2d.col.PointImpl@447(0, 0).x = p1.x;
      new h2d.col.PointImpl@447(0, 0).y = p1.y;
      new h2d.col.PointImpl@447(0, 0).x = p1.x + p2.x - p1.x;
      new h2d.col.PointImpl@447(0, 0).y = p1.y + p2.y - p1.y;
      new h2d.col.PointImpl@447(0, 0).x = p1.x + pt.x - p1.x * p2.x - p1.x + pt.y - p1.y * p2.y - p1.y * 1 / p2.x - p1.x * p2.x - p1.x + p2.y - p1.y * p2.y - p1.y * p2.x - p1.x;
      new h2d.col.PointImpl@447(0, 0).y = p1.y + pt.x - p1.x * p2.x - p1.x + pt.y - p1.y * p2.y - p1.y * 1 / p2.x - p1.x * p2.x - p1.x + p2.y - p1.y * p2.y - p1.y * p2.y - p1.y;
      var distSq = reg20.x - pt.x * reg20.x - pt.x + reg20.y - pt.y * reg20.y - pt.y;
      _this.x = reg20.x;
      _this.y = reg20.y;
      minDistSq = distSq;
      p1 = p2;
    }
    reg20.x = _this.x;
    reg20.y = _this.y;
    return reg20;
  }

  static function makeCircle(x: Float, y: Float, radius: Float, npoints: other): hl.types.ArrayObj {
    npoints = if (npoints == null) {
      0;
    } else {
      npoints;
    };
    if (npoints == 0) {
    }
    // math_ceil@621
    npoints = math_ceil(radius * 3.14 * 2 / 4);
    if (3 > npoints) {
      npoints = 3;
    }
    var angle = 6.283185307179586 / npoints;
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    while (npoints > 0) {
      var i = 0;
      i++;
      var a = i * angle;
      // push@64
    }
    if (points == null) {
      // alloc_array@333
      // <none>@334
    }
    return points;
  }

  static function reverse(this: hl.types.ArrayObj) {
    // reverse@65
    this.reverse();
  }

  static function _hx_new(points: hl.types.ArrayObj): hl.types.ArrayObj {
    if (points == null) {
      // alloc_array@333
      // <none>@334
    }
    return points;
  }

  static function findClosestPoint(this: hl.types.ArrayObj, pt: h2d.col.PointImpl, maxDist: Float): h2d.col.PointImpl {
    var closest = null;
    var minDist = maxDist * maxDist;
    while (this.length > 0) {
      if (this.length <= 0) {
        var cp = null;
      }
      cp = this.array[0];
      0++;
      var sqDist = cp.x - pt.x * cp.x - pt.x + cp.y - pt.y * cp.y - pt.y;
      closest = cp;
      minDist = sqDist;
    }
    return closest;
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

  static function rayIntersection(this: hl.types.ArrayObj, r: h2d.col.Ray, bestMatch: Bool, oriented: other): Float {
    if (oriented == null) {
    }
    var dmin = -1;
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
      p0 = p;
      continue;
      var u = r.lx * p0.y - r.py - r.ly * p0.x - r.px / r.ly * p0.x - p0.x - r.lx * p0.y - p0.y;
      var x = p0.x + u * p0.x - p0.x;
      var y = p0.y + u * p0.y - p0.y;
      var v.x = x - r.px;
      var v.y = y - r.py;
      if (false) {
      }
      if (true) {
        var d = v.x * v.x + v.y * v.y + 0 * 0;
        if (dmin <= d) {
        }
        if (!bestMatch) {
          // math_sqrt@15808
          return math_sqrt(d);
        }
        dmin = d;
      }
      p0 = p0;
    }
    return dmin;
    // math_sqrt@15808
    return math_sqrt(dmin);
  }

  static function getIntersectionPoint(this: hl.types.ArrayObj, a: h2d.col.PointImpl, b: h2d.col.PointImpl, c: h2d.col.PointImpl, d: h2d.col.PointImpl): h2d.col.PointImpl {
    // intersect@29524
    if (!intersect(this, a, b, c, d)) {
      return null;
    }
    var a1 = b.y - a.y;
    var b1 = a.x - b.x;
    var c1 = a1 * a.x + b1 * a.y;
    var a2 = d.y - c.y;
    var b2 = c.x - d.x;
    var c2 = a2 * c.x + b2 * c.y;
    var determinant = a1 * b2 - a2 * b1;
    if (determinant == 0) {
      return null;
    }
    var x = b2 * c1 - b1 * c2 / determinant;
    var y = a1 * c2 - a2 * c1 / determinant;
    return new h2d.col.PointImpl@447(x, y);
  }

  static function toSegments(this: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var segments = <none>(alloc_array([missing expr], 0));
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
      var s = new h2d.col.Segment@15589(p1, p2);
      // push@64
      p1 = p2;
    }
    return segments;
  }

  static function convexHull(this: hl.types.ArrayObj): hl.types.ArrayObj {
    var len = this.length;
    if (3 > this.length) {
      return this;
    }
    // closure : <none>@29507
    if ((a: h2d.col.PointImpl, b: h2d.col.PointImpl) -> {
      if (a.x == b.x) {
        return -1;
        return 1;
      }
      return -1;
      return 1;
    } == null) {
    } else {
      // closure : <none>@29508
    }
    // sort@68
    this.sort((a: h2d.col.PointImpl, b: h2d.col.PointImpl) -> {
      if (a.x == b.x) {
        return -1;
        return 1;
      }
      return -1;
      return 1;
    }.<none>);
    // alloc_array@333
    // <none>@334
    var hull = <none>(alloc_array([missing expr], 0));
    var k = 0;
    while (this.length > 0) {
      if (this.length <= 0) {
        var p = null;
      }
      p = this.array[0];
      0++;
      while (true) {
        if (2 <= k) {
          if (hull.length <= k - 2) {
          }
          if (hull.length <= k - 1) {
          }
        }
        if (!false) {
          break;
        }
        k--;
      }
      reg13++;
      if (hull.length <= k) {
        // __expand@84
        hull.__expand(k);
      }
      hull.array[k] = p;
    }
    var i = reg12.length - 2;
    len = reg13 + 1;
    while (0 <= i) {
      if (reg12.length <= i) {
        p = null;
      }
      p = reg12.array[i];
      while (true) {
        if (len <= reg13) {
          if (hull.length <= reg13 - 2) {
          }
          if (hull.length <= reg13 - 1) {
          }
        }
        if (!false) {
          break;
        }
        reg13--;
      }
      reg14++;
      if (hull.length <= reg13) {
        // __expand@84
        hull.__expand(reg13);
      }
      hull.array[reg13] = p;
      i--;
    }
    while (reg14 <= hull.length) {
      // pop@63
    }
    return hull;
  }

  static function distanceSq(this: hl.types.ArrayObj, pt: h2d.col.PointImpl, outside: other): Float {
    var p1 = if (this.length <= this.length - 1) {
      null;
    } else {
      this.array[this.length - 1];
    };
    var minDistSq = 10000000000;
    while (this.length > 0) {
      if (this.length <= 0) {
        var p2 = null;
      }
      p2 = this.array[0];
      0++;
      var s.x = p1.x;
      var s.y = p1.y;
      var s.dx = p2.x - s.x;
      var s.dy = p2.y - s.y;
      var s.lenSq = s.dx * s.dx + s.dy * s.dy;
      var s.invLenSq = 1 / s.lenSq;
      if (outside != null) {
      }
      if (outside != null) {
        if (outside == false) {
          var dist = pt.x - s.x * pt.x - s.x + pt.y - s.y * pt.y - s.y;
          dist = pt.x - s.x + s.dx * pt.x - s.x + s.dx + pt.y - s.y + s.dy * pt.y - s.y + s.dy;
          dist = s.x + pt.x - s.x * s.dx + pt.y - s.y * s.dy * s.invLenSq * s.dx - pt.x * s.x + pt.x - s.x * s.dx + pt.y - s.y * s.dy * s.invLenSq * s.dx - pt.x + s.y + pt.x - s.x * s.dx + pt.y - s.y * s.dy * s.invLenSq * s.dy - pt.y * s.y + pt.x - s.x * s.dx + pt.y - s.y * s.dy * s.invLenSq * s.dy - pt.y;
          minDistSq = dist;
        }
      }
      p1 = p2;
    }
    if (minDistSq == 10000000000) {
      return 0;
    }
    return minDistSq;
  }
}

