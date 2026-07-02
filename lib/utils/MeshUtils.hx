// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.MeshUtils {

  static function fastTriangulate2D(points: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var result = <none>(alloc_array([missing expr], 0));
    var n = points.length;
    while (n - 1 > 1) {
      var i = 1;
      i++;
      // alloc_array@333
      if (points.length <= 0) {
      }
      alloc_array([missing expr], 3)[0] = points.array[0];
      if (points.length <= i) {
      }
      alloc_array([missing expr], 3)[1] = points.array[i];
      if (points.length <= i + 1) {
      }
      alloc_array([missing expr], 3)[2] = points.array[i + 1];
      // <none>@334
      // push@64
    }
    return result;
  }

  static function earClippingDecomposition2D(points: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var result = <none>(alloc_array([missing expr], 0));
    // copy@78
    var remaining = points.copy();
    while (remaining.length > 3) {
      var earFound = false;
      while (remaining.length > 0) {
        var i = 0;
        i++;
        if (remaining.length <= i - 1 + remaining.length % remaining.length) {
          var prev = null;
        }
        prev = remaining.array[i - 1 + remaining.length % remaining.length];
        if (remaining.length <= i) {
          var curr = null;
        }
        curr = remaining.array[i];
        if (remaining.length <= i + 1 % remaining.length) {
          var next = null;
        }
        next = remaining.array[i + 1 % remaining.length];
        // isEar2D@37198
        if (isEar2D(prev, curr, next, remaining)) {
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = prev;
          alloc_array([missing expr], 3)[1] = curr;
          alloc_array([missing expr], 3)[2] = next;
          // <none>@334
          // push@64
          // splice@69
          earFound = true;
          break;
        }
      }
      if (!earFound) {
        // fastTriangulate2D@37199
        var triangulated = fastTriangulate2D(remaining);
        while (triangulated.length > 0) {
          i = 0;
          i++;
          if (triangulated.length <= i) {
            var tri = null;
          }
          tri = triangulated.array[i];
          if (tri.length == 3) {
            // push@64
          }
        }
        break;
      }
    }
    if (remaining.length == 3) {
      // push@64
    }
    return result;
  }

  static function isConvex(poly: hrt.prefab.l3d.Polygon): Bool {
    // getPolygonBounds@20975
    var polyPoints = poly.getPolygonBounds();
    if (3 > polyPoints.length) {
      return true;
    }
    var sign = 0;
    var n = polyPoints.length;
    while (n > 0) {
      var i = 0;
      i++;
      if (polyPoints.length <= i) {
        var p1 = null;
      }
      p1 = polyPoints.array[i];
      if (polyPoints.length <= i + 1 % reg7) {
        var p2 = null;
      }
      p2 = polyPoints.array[i + 1 % reg7];
      if (polyPoints.length <= i + 2 % reg7) {
        var p3 = null;
      }
      p3 = polyPoints.array[i + 2 % reg7];
      var cross = p2.x - p1.x * p3.y - p2.y - p2.y - p1.y * p3.x - p2.x;
      if (cross != 0) {
        var currentSign = 1;
        currentSign = -1;
        if (sign == 0) {
          sign = currentSign;
        }
        if (sign != sign) {
          return false;
        }
      }
    }
    return true;
  }

  static function splitToConvex(poly: hrt.prefab.l3d.Polygon): hl.types.ArrayObj {
    // getPolygonBounds@20975
    var polyPoints = poly.getPolygonBounds();
    if (3 > polyPoints.length) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    while (reg11.length > 0) {
      reg13++;
      if (polyPoints.length <= 0) {
        var p = null;
      }
      p = polyPoints.array[0];
      // push@64
    }
    // isConvex@20984
    if (isConvex(poly)) {
      var colPoly = if (points == null) {
        // alloc_array@333
        // <none>@334
        <none>(alloc_array([missing expr], 0));
      } else {
        points;
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = colPoly;
      // <none>@334
      return <none>(alloc_array([missing expr], 1));
    }
    // earClippingDecomposition2D@37196
    var convexPolygons = earClippingDecomposition2D(colPoly);
    // alloc_array@333
    // <none>@334
    var result = <none>(alloc_array([missing expr], 0));
    while (convexPolygons.length > 0) {
      if (convexPolygons.length <= 0) {
        var convexPoints = null;
      }
      convexPoints = convexPolygons.array[0];
      0++;
      if (convexPoints == null) {
        // alloc_array@333
        // <none>@334
        colPoly = <none>(alloc_array([missing expr], 0));
      }
      colPoly = convexPoints;
      // push@64
    }
    return result;
  }

  static function generateExtrudedPlane(polyPoints: hl.types.ArrayObj, height: Float): h3d.prim.Polygon {
    // fastTriangulate@29498
    var indexes = fastTriangulate(polyPoints);
    // alloc_array@333
    // <none>@334
    while (reg9.length > 0) {
      reg11++;
      if (polyPoints.length <= 0) {
        var p = null;
      }
      p = polyPoints.array[0];
      // push@64
    }
    var points = <none>(alloc_array([missing expr], 0));
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    var idx = new hl.types.ArrayBytes_hl_UI16@32();
    while (indexes.length > 0) {
      if (indexes.length <= 0) {
        var i = 0;
      }
      i = indexes.bytes[0 << 2];
      0++;
      // push@234
    }
    var l = reg9.length;
    var il = indexes.length;
    while (l > 0) {
      i = 0;
      i++;
      if (reg9.length <= i) {
        p = null;
      }
      p = reg9.array[i];
      // push@64
      var i2 = i + 1 % reg27;
      var i3 = i + reg27;
      var i4 = i2 + reg27;
      // push@234
      // push@234
      // push@234
      // push@234
      // push@234
      // push@234
    }
    while (il > 0) {
      i = 0;
      i++;
      if (indexes.length <= reg27 - i - 1) {
      }
      // push@234
    }
    var prim = new h3d.prim.Polygon@1556(points, idx);
    prim.<field15>();
    prim.<field16>();
    // addTangents@9346
    prim.addTangents();
    return prim;
  }

  static function isEar2D(prev: h2d.col.PointImpl, curr: h2d.col.PointImpl, next: h2d.col.PointImpl, allPoints: hl.types.ArrayObj): Bool {
    var cross = curr.x - prev.x * next.y - curr.y - curr.y - prev.y * next.x - curr.x;
    return false;
    while (allPoints.length > 0) {
      if (allPoints.length <= 0) {
        var point = null;
      }
      point = allPoints.array[0];
      0++;
      if (point != prev) {
        if (point != curr) {
        }
      }
      if (point == next) {
        continue;
      }
      // isPointInTriangle2D@37197
      if (isPointInTriangle2D(point, prev, curr, next)) {
        return false;
      }
    }
    return true;
  }

  static function isPointInTriangle2D(p: h2d.col.PointImpl, a: h2d.col.PointImpl, b: h2d.col.PointImpl, c: h2d.col.PointImpl): Bool {
    var denom = b.y - c.y * a.x - c.x + c.x - b.x * a.y - c.y;
    return false;
    var alpha = b.y - c.y * p.x - c.x + c.x - b.x * p.y - c.y / reg5;
    var beta = c.y - a.y * p.x - c.x + a.x - c.x * p.y - c.y / reg5;
    var gamma = 1 - alpha - beta;
    return false;
  }
}

