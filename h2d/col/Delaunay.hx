// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col.$DelaunayTriangle extends hl.Class {

  dynamic function __constructor__(p2: h2d.col.PointImpl, p3: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.p1 = p1;
    this.p2 = p2;
    this.p3 = p3;
  }
}

class h2d.col._Delaunay.$DelaunayEdge extends hl.Class {

  dynamic function __constructor__(p2: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.p1 = p1;
    this.p2 = p2;
  }
}

class h2d.col.$Delaunay extends hl.Class {
  var Epsilon: Float;

  dynamic function triangulate(): hl.types.ArrayObj {
    var nv = points.length;
    if (3 > nv) {
      return null;
    }
    var trimax = 4 * nv;
    if (points.length <= 0) {
    }
    var xmin = points.array[0].x;
    if (points.length <= 0) {
    }
    var ymin = points.array[0].y;
    var xmax = xmin;
    var ymax = ymin;
    while (points.length > 0) {
      if (points.length <= 0) {
        var pt = null;
      }
      pt = points.array[0];
      0++;
      xmin = pt.x;
      xmax = pt.x;
      ymin = pt.y;
      ymax = pt.y;
    }
    var dx = xmax - xmin;
    var dy = ymax - ymin;
    var dmax = dx;
    dmax = dy;
    var xmid = xmax + xmin * 0.5;
    var ymid = ymax + ymin * 0.5;
    var p0 = new h2d.col.PointImpl@447(xmid - 2 * dmax, ymid - dmax);
    var p1 = new h2d.col.PointImpl@447(xmid, ymid + 2 * dmax);
    var p2 = new h2d.col.PointImpl@447(reg23 + 2 * dmax, ymid - dmax);
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    var triangles = <none>(alloc_array([missing expr], 0));
    if (points.length <= nv) {
    }
    if (points.length <= nv + 1) {
    }
    if (points.length <= nv + 2) {
    }
    // push@64
    while (nv > 0) {
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      var DelaunayEdges = <none>(alloc_array([missing expr], 0));
      var j = -1;
      while (triangles.length > j) {
        j++;
        if (points.length <= i) {
        }
        if (triangles.length <= j) {
        }
        if (triangles.length <= j) {
        }
        if (triangles.length <= j) {
        }
        if (false) {
        }
        if (false) {
          if (triangles.length <= j) {
          }
          if (triangles.length <= j) {
          }
          // push@64
          if (triangles.length <= j) {
          }
          if (triangles.length <= j) {
          }
          // push@64
          if (triangles.length <= j) {
          }
          if (triangles.length <= j) {
          }
          // push@64
          // splice@69
          j--;
        }
      }
      if (reg8 <= i) {
        continue;
      }
      j = DelaunayEdges.length - 2;
      while (0 <= j) {
        var k = DelaunayEdges.length;
        while (j + 1 <= k) {
          k--;
          if (DelaunayEdges.length <= j) {
          }
          if (DelaunayEdges.length <= k) {
          }
          if (DelaunayEdges.array[j].p1 == DelaunayEdges.array[k].p1) {
          }
          if (DelaunayEdges.array[j].p2 != DelaunayEdges.array[k].p2) {
          }
          if (DelaunayEdges.array[j].p1 == DelaunayEdges.array[k].p2) {
            if (DelaunayEdges.array[j].p2 == DelaunayEdges.array[k].p1) {
              // splice@69
              // splice@69
              k--;
            }
          }
        }
        j--;
      }
      j = -1;
      while (DelaunayEdges.length > j) {
        j++;
        if (trimax <= triangles.length) {
          return null;
        }
        if (DelaunayEdges.length <= j) {
        }
        if (DelaunayEdges.length <= j) {
        }
        if (points.length <= i) {
        }
        // push@64
      }
      DelaunayEdges = null;
    }
    i = triangles.length - 1;
    while (0 <= i) {
      if (triangles.length <= i) {
      }
      if (triangles.array[i].p1 != p0) {
        if (triangles.array[i].p1 != p1) {
          if (triangles.array[i].p1 != p2) {
            if (triangles.length <= i) {
            }
            if (triangles.array[i].p2 != p0) {
              if (triangles.array[i].p2 != p1) {
                if (triangles.array[i].p2 != p2) {
                }
              }
            }
          }
        }
      }
      if (!true) {
        if (triangles.length <= i) {
        }
        if (triangles.array[i].p3 != p0) {
          if (triangles.array[i].p3 != p1) {
            if (triangles.array[i].p3 != p2) {
            }
          }
        }
      }
      if (true) {
        // splice@69
      }
      i--;
    }
    // pop@63
    // pop@63
    // pop@63
    return triangles;
  }

  dynamic function fabs(): Float {
    return -a;
    return a;
  }

  dynamic function InCircle(p1: h2d.col.PointImpl, p2: h2d.col.PointImpl, p3: h2d.col.PointImpl): Bool {
    if (false) {
      return false;
    }
    var m2 = -p3.x - p2.x / p3.y - p2.y;
    var mx2 = p2.x + p3.x * 0.5;
    var my2 = p2.y + p3.y * 0.5;
    var xc = p2.x + p1.x * 0.5;
    var yc = m2 * xc - mx2 + my2;
    var m1 = -p2.x - p1.x / p2.y - p1.y;
    var mx1 = p1.x + p2.x * 0.5;
    var my1 = p1.y + p2.y * 0.5;
    xc = p3.x + p2.x * 0.5;
    yc = m1 * xc - mx1 + my1;
    m1 = -p2.x - p1.x / p2.y - p1.y;
    m2 = -p3.x - p2.x / p3.y - p2.y;
    mx1 = p1.x + p2.x * 0.5;
    mx2 = p2.x + p3.x * 0.5;
    my1 = p1.y + p2.y * 0.5;
    my2 = p2.y + p3.y * 0.5;
    xc = m1 * mx1 - m2 * mx2 + my2 - my1 / m1 - m2;
    yc = m1 * xc - mx1 + my1;
    var dx = p2.x - xc;
    var dy = p2.y - yc;
    var rsqr = dx * dx + dy * dy;
    dx = p.x - xc;
    dy = p.y - yc;
    var drsqr = dx * dx + dy * dy;
    return false;
  }
}

class h2d.col._Delaunay.DelaunayEdge {
  var p1: h2d.col.PointImpl;
  var p2: h2d.col.PointImpl;

  static function __constructor__(p1: h2d.col._Delaunay.DelaunayEdge, p2: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.p1 = p1;
    this.p2 = p2;
  }

  function equals(_: h2d.col._Delaunay.DelaunayEdge): Bool {
    if (this.p1 == e.p1) {
    }
    if (this.p2 != e.p2) {
      if (this.p1 == e.p2) {
      }
    }
    if (this.p2 != e.p1) {
    }
    return true;
  }
}

class h2d.col.Delaunay {
  static var Epsilon: Float;

  static function triangulate(points: hl.types.ArrayObj): hl.types.ArrayObj {
    var nv = points.length;
    if (3 > nv) {
      return null;
    }
    var trimax = 4 * nv;
    if (points.length <= 0) {
    }
    var xmin = points.array[0].x;
    if (points.length <= 0) {
    }
    var ymin = points.array[0].y;
    var xmax = xmin;
    var ymax = ymin;
    while (points.length > 0) {
      if (points.length <= 0) {
        var pt = null;
      }
      pt = points.array[0];
      0++;
      xmin = pt.x;
      xmax = pt.x;
      ymin = pt.y;
      ymax = pt.y;
    }
    var dx = xmax - xmin;
    var dy = ymax - ymin;
    var dmax = dx;
    dmax = dy;
    var xmid = xmax + xmin * 0.5;
    var ymid = ymax + ymin * 0.5;
    var p0 = new h2d.col.PointImpl@447(xmid - 2 * dmax, ymid - dmax);
    var p1 = new h2d.col.PointImpl@447(xmid, ymid + 2 * dmax);
    var p2 = new h2d.col.PointImpl@447(reg23 + 2 * dmax, ymid - dmax);
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    var triangles = <none>(alloc_array([missing expr], 0));
    if (points.length <= nv) {
    }
    if (points.length <= nv + 1) {
    }
    if (points.length <= nv + 2) {
    }
    // push@64
    while (nv > 0) {
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      var DelaunayEdges = <none>(alloc_array([missing expr], 0));
      var j = -1;
      while (triangles.length > j) {
        j++;
        if (points.length <= i) {
        }
        if (triangles.length <= j) {
        }
        if (triangles.length <= j) {
        }
        if (triangles.length <= j) {
        }
        if (false) {
        }
        if (false) {
          if (triangles.length <= j) {
          }
          if (triangles.length <= j) {
          }
          // push@64
          if (triangles.length <= j) {
          }
          if (triangles.length <= j) {
          }
          // push@64
          if (triangles.length <= j) {
          }
          if (triangles.length <= j) {
          }
          // push@64
          // splice@69
          j--;
        }
      }
      if (reg8 <= i) {
        continue;
      }
      j = DelaunayEdges.length - 2;
      while (0 <= j) {
        var k = DelaunayEdges.length;
        while (j + 1 <= k) {
          k--;
          if (DelaunayEdges.length <= j) {
          }
          if (DelaunayEdges.length <= k) {
          }
          if (DelaunayEdges.array[j].p1 == DelaunayEdges.array[k].p1) {
          }
          if (DelaunayEdges.array[j].p2 != DelaunayEdges.array[k].p2) {
          }
          if (DelaunayEdges.array[j].p1 == DelaunayEdges.array[k].p2) {
            if (DelaunayEdges.array[j].p2 == DelaunayEdges.array[k].p1) {
              // splice@69
              // splice@69
              k--;
            }
          }
        }
        j--;
      }
      j = -1;
      while (DelaunayEdges.length > j) {
        j++;
        if (trimax <= triangles.length) {
          return null;
        }
        if (DelaunayEdges.length <= j) {
        }
        if (DelaunayEdges.length <= j) {
        }
        if (points.length <= i) {
        }
        // push@64
      }
      DelaunayEdges = null;
    }
    i = triangles.length - 1;
    while (0 <= i) {
      if (triangles.length <= i) {
      }
      if (triangles.array[i].p1 != p0) {
        if (triangles.array[i].p1 != p1) {
          if (triangles.array[i].p1 != p2) {
            if (triangles.length <= i) {
            }
            if (triangles.array[i].p2 != p0) {
              if (triangles.array[i].p2 != p1) {
                if (triangles.array[i].p2 != p2) {
                }
              }
            }
          }
        }
      }
      if (!true) {
        if (triangles.length <= i) {
        }
        if (triangles.array[i].p3 != p0) {
          if (triangles.array[i].p3 != p1) {
            if (triangles.array[i].p3 != p2) {
            }
          }
        }
      }
      if (true) {
        // splice@69
      }
      i--;
    }
    // pop@63
    // pop@63
    // pop@63
    return triangles;
  }

  static function fabs(a: Float): Float {
    return -a;
    return a;
  }

  static function InCircle(p: h2d.col.PointImpl, p1: h2d.col.PointImpl, p2: h2d.col.PointImpl, p3: h2d.col.PointImpl): Bool {
    if (false) {
      return false;
    }
    var m2 = -p3.x - p2.x / p3.y - p2.y;
    var mx2 = p2.x + p3.x * 0.5;
    var my2 = p2.y + p3.y * 0.5;
    var xc = p2.x + p1.x * 0.5;
    var yc = m2 * xc - mx2 + my2;
    var m1 = -p2.x - p1.x / p2.y - p1.y;
    var mx1 = p1.x + p2.x * 0.5;
    var my1 = p1.y + p2.y * 0.5;
    xc = p3.x + p2.x * 0.5;
    yc = m1 * xc - mx1 + my1;
    m1 = -p2.x - p1.x / p2.y - p1.y;
    m2 = -p3.x - p2.x / p3.y - p2.y;
    mx1 = p1.x + p2.x * 0.5;
    mx2 = p2.x + p3.x * 0.5;
    my1 = p1.y + p2.y * 0.5;
    my2 = p2.y + p3.y * 0.5;
    xc = m1 * mx1 - m2 * mx2 + my2 - my1 / m1 - m2;
    yc = m1 * xc - mx1 + my1;
    var dx = p2.x - xc;
    var dy = p2.y - yc;
    var rsqr = dx * dx + dy * dy;
    dx = p.x - xc;
    dy = p.y - yc;
    var drsqr = dx * dx + dy * dy;
    return false;
  }
}

