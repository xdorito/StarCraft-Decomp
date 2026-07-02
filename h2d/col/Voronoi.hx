// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.col._Voronoi.$RBTree extends hl.Class {

  dynamic function __constructor__() {
    this.root = null;
  }
}

class h2d.col.$Cell extends hl.Class {

  dynamic function __constructor__(point: Int, _: h2d.col.PointImpl) {
    this.id = id;
    this.point = point;
    // alloc_array@333
    // <none>@334
    this.halfedges = <none>(alloc_array([missing expr], 0));
    this.closeMe = false;
  }

  dynamic function sortByAngle(b: h2d.col.Halfedge): Int {
    return 1;
    return -1;
    return 0;
  }
}

class h2d.col.Halfedge {
  var point: h2d.col.PointImpl;
  var edge: h2d.col.Edge;
  var angle: Float;

  static function __constructor__(edge: h2d.col.Halfedge, lPoint: h2d.col.Edge, rPoint: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.point = lPoint;
    this.edge = edge;
    if (rPoint != null) {
      // math_atan2@16707
      this.angle = math_atan2(rPoint.y - lPoint.y, rPoint.x - lPoint.x);
    } else {
      var va = edge.va;
      var vb = edge.vb;
      if (edge.lPoint == lPoint) {
        // math_atan2@16707
      } else {
        // math_atan2@16707
      }
      this.angle = math_atan2(va.x - vb.x, vb.y - va.y);
    }
  }

  function getStartpoint(): h2d.col.PointImpl {
    if (this.edge.lPoint == this.point) {
      return this.edge.va;
    }
    return this.edge.vb;
  }

  function getEndpoint(): h2d.col.PointImpl {
    if (this.edge.lPoint == this.point) {
      return this.edge.vb;
    }
    return this.edge.va;
  }

  function getTarget(): h2d.col.Cell {
    if (this.edge.lCell != null) {
      if (this.edge.lCell.point != this.point) {
        return this.edge.lCell;
      }
    }
    return this.edge.rCell;
  }
}

class h2d.col.Cell {
  var id: Int;
  var point: h2d.col.PointImpl;
  var halfedges: hl.types.ArrayObj;
  var closeMe: Bool;

  static function __constructor__(id: h2d.col.Cell, point: Int, _: h2d.col.PointImpl) {
    this.id = id;
    this.point = point;
    // alloc_array@333
    // <none>@334
    this.halfedges = <none>(alloc_array([missing expr], 0));
    this.closeMe = false;
  }

  static function sortByAngle(a: h2d.col.Halfedge, b: h2d.col.Halfedge): Int {
    return 1;
    return -1;
    return 0;
  }

  function getCircle(): h2d.col.Circle {
    var _this.x = 0;
    var _this.y = 0;
    var ec = 0;
    while (this.halfedges.length > 0) {
      if (this.halfedges.length <= 0) {
        var e = null;
      }
      e = this.halfedges.array[0];
      0++;
      if (e.edge.lPoint == e.point) {
        var ep = e.edge.va;
      }
      ep = e.edge.vb;
      _this.x = _this.x + ep.x;
      _this.y = _this.y + ep.y;
      ec++;
    }
    _this.x = _this.x / ec;
    _this.y = _this.y / ec;
    var r = 0;
    while (this.halfedges.length > 0) {
      if (this.halfedges.length <= 0) {
        e = null;
      }
      e = this.halfedges.array[0];
      0++;
      if (e.edge.lPoint == e.point) {
      }
      var d = _this.x - e.edge.vb.x * _this.x - e.edge.vb.x + _this.y - e.edge.vb.y * _this.y - e.edge.vb.y;
      r = d;
    }
    return new h2d.col.Circle@21983(_this.x, _this.y, r);
  }

  function prepare(): Int {
    var halfedges = this.halfedges;
    var iHalfedge = halfedges.length;
    while (iHalfedge != 0) {
      reg5--;
      if (halfedges.length <= reg5) {
      }
      var edge = halfedges.array[reg5].edge;
      if (edge.vb != null) {
      }
      if (edge.va == null) {
        // splice@69
      }
    }
    // closure : sortByAngle@29567
    if ((a: h2d.col.Halfedge, b: h2d.col.Halfedge) -> {
      return 1;
      return -1;
      return 0;
    } == null) {
    } else {
      // closure : <none>@29580
    }
    // sort@68
    halfedges.sort((a: h2d.col.Halfedge, b: h2d.col.Halfedge) -> {
      return 1;
      return -1;
      return 0;
    }.<none>);
    return halfedges.length;
  }

  function getNeighbors(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var neighbors = <none>(alloc_array([missing expr], 0));
    var iHalfedge = this.halfedges.length;
    while (iHalfedge != 0) {
      reg7--;
      if (this.halfedges.length <= reg7) {
      }
      var edge = this.halfedges.array[reg7].edge;
      if (edge.lPoint != null) {
        if (edge.lPoint != this.point) {
          // push@64
        }
      }
      if (edge.rPoint != null) {
        if (edge.rPoint != this.point) {
          // push@64
        }
      }
    }
    return neighbors;
  }

  function getNeighborIndexes(): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    var neighbors = allocI32(alloc_bytes(0), 0);
    var iHalfedge = this.halfedges.length;
    while (iHalfedge != 0) {
      reg5--;
      if (this.halfedges.length <= reg5) {
      }
      var edge = this.halfedges.array[reg5].edge;
      if (edge.lPoint != null) {
        if (edge.lPoint != this.point) {
          // push@302
        }
      }
      if (edge.rPoint != null) {
        if (edge.rPoint != this.point) {
          // push@302
        }
      }
    }
    return neighbors;
  }

  function getBbox(): other {
    var halfedges = this.halfedges;
    var iHalfedge = halfedges.length;
    var xmin = $Math.POSITIVE_INFINITY;
    var ymin = $Math.POSITIVE_INFINITY;
    var xmax = $Math.NEGATIVE_INFINITY;
    var ymax = $Math.NEGATIVE_INFINITY;
    while (iHalfedge != 0) {
      reg8--;
      if (halfedges.length <= reg8) {
      }
      if (halfedges.array[reg8].edge.lPoint == halfedges.array[reg8].point) {
        var v = halfedges.array[reg8].edge.va;
      }
      v = halfedges.array[reg8].edge.vb;
      var vx = v.x;
      var vy = v.y;
      xmin = vx;
      ymin = vy;
      xmax = xmin;
      ymax = ymin;
    }
    return {height: ymax - ymin, width: xmax - xmin, x: xmin, y: ymin};
  }

  function pointIntersection(y: Float, _: Float): Int {
    var halfedges = this.halfedges;
    var iHalfedge = halfedges.length;
    while (iHalfedge != 0) {
      reg5--;
      if (halfedges.length <= reg5) {
        var halfedge = null;
      }
      halfedge = halfedges.array[reg5];
      if (halfedge.edge.lPoint == halfedge.point) {
      }
      var p0 = halfedge.edge.vb;
      if (halfedge.edge.lPoint == halfedge.point) {
      }
      var p1 = halfedge.edge.va;
      var r = y - p0.y * p1.x - p0.x - x - p0.x * p1.y - p0.y;
      if (r == 0) {
        return 0;
      }
      return -1;
    }
    return 1;
  }
}

class h2d.col.$Edge extends hl.Class {

  dynamic function __constructor__(rPoint: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.lPoint = lPoint;
    this.rPoint = rPoint;
    this.vb = null;
    this.va = null;
  }
}

class h2d.col.$Halfedge extends hl.Class {

  dynamic function __constructor__(lPoint: h2d.col.Edge, rPoint: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    this.point = lPoint;
    this.edge = edge;
    if (rPoint != null) {
      // math_atan2@16707
      this.angle = math_atan2(rPoint.y - lPoint.y, rPoint.x - lPoint.x);
    } else {
      var va = edge.va;
      var vb = edge.vb;
      if (edge.lPoint == lPoint) {
        // math_atan2@16707
      } else {
        // math_atan2@16707
      }
      this.angle = math_atan2(va.x - vb.x, vb.y - va.y);
    }
  }
}

class h2d.col.$Diagram extends hl.Class {

  dynamic function __constructor__() {}
}

class h2d.col._Voronoi.$CircleEvent extends hl.Class {

  dynamic function __constructor__() {}
}

class h2d.col._Voronoi.$Beachsection extends hl.Class {

  dynamic function __constructor__() {}
}

class h2d.col._Voronoi.$RBTree_h2d_col__Voronoi_CircleEvent extends hl.Class {

  dynamic function __constructor__() {
    this.root = null;
  }
}

class h2d.col._Voronoi.$RBTree_h2d_col__Voronoi_Beachsection extends hl.Class {

  dynamic function __constructor__() {
    this.root = null;
  }
}

class h2d.col.$Voronoi extends hl.Class {

  dynamic function sortByXY(b: h2d.col.PointImpl): Int {
    var r = b.y - a.y;
    return -1;
    return 1;
    return 1;
    return -1;
    return 0;
  }

  dynamic function __constructor__(_: other) {
    epsilon = if (epsilon == null) {
      0.000000001;
    } else {
      epsilon;
    };
    this.epsilon = epsilon;
    this.vertices = null;
    this.edges = null;
    this.cells = null;
    // alloc_array@333
    // <none>@334
    this.beachsectionJunkyard = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.circleEventJunkyard = <none>(alloc_array([missing expr], 0));
  }

  dynamic function abs(): Float {
    return -x;
    return x;
  }
}

// <failed to decompile class h2d.col._Voronoi.RBTree>

// <failed to decompile class h2d.col.Voronoi>

// <failed to decompile class h2d.col._Voronoi.RBTree_h2d_col__Voronoi_Beachsection>

// <failed to decompile class h2d.col._Voronoi.RBTree_h2d_col__Voronoi_CircleEvent>

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

