// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hxd.clipper._Clipper.$ClipperBase>

class hxd.clipper._Clipper.$OutPt extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.clipper._Clipper.$Join extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.clipper._Clipper.$TEdge extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.clipper._Clipper.$IntersectNode extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.clipper._Clipper.$Scanbeam extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.clipper._Clipper.$PolyNode extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
      // alloc_array@333
      // <none>@334
    }
    this.polygon = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.childs = <none>(alloc_array([missing expr], 0));
  }
}

class hxd.clipper._Clipper.$OutRec extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.clipper._Clipper.$LocalMinima extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.clipper.$Clipper extends hl.Class {

  dynamic function Orientation(): Bool {
    // polArea@29434
    return false;
  }

  dynamic function SimplifyPolygons(fillType: other): hl.types.ArrayObj {
    if (fillType == null) {
      fillType = [unknown enum variant];
    }
    var c = new hxd.clipper.Clipper@22054();
    c.strictlySimple = true;
    // addPolygons@29299
    // execute@29321
    return c.execute([unknown enum variant], fillType, fillType);
  }

  dynamic function compareY(n2: hxd.clipper._Clipper.IntersectNode): Int {
    if (0 <= n2.pt.y - n1.pt.y) {
      return 1;
    }
    return -1;
  }

  dynamic function MinkowskiSums(pols: hl.types.ArrayObj, kind: other): hl.types.ArrayObj {
    var c = new hxd.clipper.Clipper@22054();
    if (kind == null) {
    }
    c.resultKind = kind;
    while (pols.length > 0) {
      var i = 0;
      i++;
      if (pols.length <= i) {
      }
      // Minkowski@29405
      var tmp = c.Minkowski(pattern, pols.array[i], true);
      // addPolygons@29299
      if (pols.length <= i) {
      }
      if (pattern.length <= 0) {
      }
      // TranslatePath@29407
      var path = c.TranslatePath(pols.array[i], pattern.array[0]);
      // addPolygon@29300
    }
    // execute@29321
    return c.execute([unknown enum variant], [unknown enum variant], [unknown enum variant]);
  }

  dynamic function SimplifyPolygon(fillType: other): hl.types.ArrayObj {
    if (fillType == null) {
      fillType = [unknown enum variant];
    }
    var c = new hxd.clipper.Clipper@22054();
    c.strictlySimple = true;
    // addPolygon@29300
    // execute@29321
    return c.execute([unknown enum variant], fillType, fillType);
  }

  dynamic function polArea(): Float {
    var cnt = poly.length;
    if (3 > cnt) {
      return 0;
    }
    var a = 0;
    var j = cnt - 1;
    while (cnt > 0) {
      var i = 0;
      i++;
      if (poly.length <= j) {
      }
      if (poly.length <= i) {
      }
      if (poly.length <= j) {
      }
      if (poly.length <= i) {
      }
      a = a + poly.array[j].x + poly.array[i].x * poly.array[j].y - poly.array[i].y;
      j = i;
    }
    return -a * 0.5;
  }

  dynamic function MinkowskiDiff(pol: hl.types.ArrayObj, kind: other): hl.types.ArrayObj {
    var c = new hxd.clipper.Clipper@22054();
    // Minkowski@29405
    var paths = c.Minkowski(pattern, pol, false);
    if (kind == null) {
    }
    c.resultKind = kind;
    // addPolygons@29299
    // execute@29321
    return c.execute([unknown enum variant], [unknown enum variant], [unknown enum variant]);
  }

  dynamic function __constructor__() {
    // __constructor__@29316
    __constructor__(this);
    this.m_Scanbeam = null;
    this.m_ActiveEdges = null;
    this.m_SortedEdges = null;
    // alloc_array@333
    // <none>@334
    this.m_IntersectList = <none>(alloc_array([missing expr], 0));
    this.m_ExecuteLocked = false;
    this.m_UsingPolyTree = false;
    // alloc_array@333
    // <none>@334
    this.m_PolyOuts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.m_Joins = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.m_GhostJoins = <none>(alloc_array([missing expr], 0));
    this.reverseSolution = false;
    this.strictlySimple = false;
    this.preserveCollinear = false;
    this.resultKind = [unknown enum variant];
  }
}

class hxd.clipper._Clipper.TEdge {
  var botX: Int;
  var botY: Int;
  var currX: Int;
  var currY: Int;
  var topX: Int;
  var topY: Int;
  var deltaX: Int;
  var deltaY: Int;
  var dx: Float;
  var polyType: other;
  var side: other;
  var windDelta: Int;
  var windCnt: Int;
  var windCnt2: Int;
  var outIdx: Int;
  var next: hxd.clipper._Clipper.TEdge;
  var prev: hxd.clipper._Clipper.TEdge;
  var nextInLML: hxd.clipper._Clipper.TEdge;
  var nextInAEL: hxd.clipper._Clipper.TEdge;
  var prevInAEL: hxd.clipper._Clipper.TEdge;
  var nextInSEL: hxd.clipper._Clipper.TEdge;
  var prevInSEL: hxd.clipper._Clipper.TEdge;

  static function __constructor__(_: hxd.clipper._Clipper.TEdge) {}

  function get_top(): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.topX, this.topY);
  }

  function get_bot(): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.botX, this.botY);
  }

  function get_curr(): h2d.col.IPoint {
    return new h2d.col.IPoint@3742(this.currX, this.currY);
  }

  function set_top(_: h2d.col.IPoint): h2d.col.IPoint {
    this.topX = p.x;
    this.topY = p.y;
    return p;
  }

  function set_bot(_: h2d.col.IPoint): h2d.col.IPoint {
    this.botX = p.x;
    this.botY = p.y;
    return p;
  }

  function set_curr(_: h2d.col.IPoint): h2d.col.IPoint {
    this.currX = p.x;
    this.currY = p.y;
    return p;
  }
}

class hxd.clipper.$ClipperOffset extends hl.Class {

  dynamic function __constructor__(arcTolerance: other, _: other) {
    miterLimit = if (miterLimit == null) {
      2;
    } else {
      miterLimit;
    };
    arcTolerance = if (arcTolerance == null) {
      0.25;
    } else {
      arcTolerance;
    };
    this.two_pi = 6.283185307179586;
    this.def_arc_tolerance = 0.25;
    this.MiterLimit = miterLimit;
    this.ArcTolerance = arcTolerance;
    this.m_lowest = new h2d.col.IPoint@3742(-1, 0);
    // alloc_array@333
    // <none>@334
    this.m_normals = <none>(alloc_array([missing expr], 0));
    this.m_polyNodes = new hxd.clipper._Clipper.PolyNode@22057();
    this.resultKind = [unknown enum variant];
  }
}

class hxd.clipper._Clipper.$PolyTree extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@29428
    __constructor__(this);
    // alloc_array@333
    // <none>@334
    this.allPolys = <none>(alloc_array([missing expr], 0));
  }
}

class hxd.clipper._Clipper.$Ref extends hl.Class {

  dynamic function __constructor__(_: Dynamic) {
    this.val = v;
  }
}

// <failed to decompile class hxd.clipper._Clipper.ClipperBase>

// <failed to decompile class hxd.clipper.Clipper>

// <failed to decompile class hxd.clipper.ClipperOffset>

class hxd.clipper._Clipper.PolyNode {
  var parent: hxd.clipper._Clipper.PolyNode;
  var childs: hl.types.ArrayObj;
  var polygon: hl.types.ArrayObj;
  var index: Int;
  var jointype: other;
  var endtype: other;

  static function __constructor__(_: hxd.clipper._Clipper.PolyNode) {
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
      // alloc_array@333
      // <none>@334
    }
    this.polygon = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.childs = <none>(alloc_array([missing expr], 0));
  }

  function isHoleNode(): Bool {
    var result = true;
    var node = this.parent;
    while (node != null) {
      result = !result;
      node = node.parent;
    }
    return result;
  }

  function get_childCount(): Int {
    return this.childs.length;
  }

  function get_contour(): hl.types.ArrayObj {
    return this.polygon;
  }

  function addChild(_: hxd.clipper._Clipper.PolyNode) {
    var cnt = this.childs.length;
    // push@64
    child.parent = this;
    child.index = cnt;
  }

  function getNext(): hxd.clipper._Clipper.PolyNode {
    if (this.childs.length > 0) {
      if (this.childs.length <= 0) {
      }
      return this.childs.array[0];
    }
    // getNextSiblingUp@29426
    return this.getNextSiblingUp();
  }

  function getNextSiblingUp(): hxd.clipper._Clipper.PolyNode {
    if (this.parent == null) {
      return null;
    }
    if (this.index == this.parent.childs.length - 1) {
      // getNextSiblingUp@29426
      return this.parent.getNextSiblingUp();
    }
    if (this.parent.childs.length <= this.index + 1) {
    }
    return this.parent.childs.array[this.index + 1];
  }

  function isHole(): Bool {
    // isHoleNode@29421
    return this.isHoleNode();
  }
}

class hxd.clipper._Clipper.PolyTree extends hxd.clipper._Clipper.PolyNode {
  var allPolys: hl.types.ArrayObj;

  static function __constructor__(_: hxd.clipper._Clipper.PolyTree) {
    // __constructor__@29428
    __constructor__(this);
    // alloc_array@333
    // <none>@334
    this.allPolys = <none>(alloc_array([missing expr], 0));
  }

  function toPolygons(_: hl.types.ArrayObj) {
    // alloc_array@333
    // <none>@334
    polygons = <none>(alloc_array([missing expr], 0));
    // addRec@36396
    this.addRec(this, polygons);
  }

  function addRec(polygons: hxd.clipper._Clipper.PolyNode, _: hl.types.ArrayObj) {
    if (polynode.polygon.length > 0) {
      // push@64
    }
    while (polynode.childs.length > 0) {
      if (polynode.childs.length <= 0) {
        var pn = null;
      }
      pn = polynode.childs.array[0];
      0++;
      // addRec@36396
      this.addRec(pn, polygons);
    }
  }

  function clear() {
    // alloc_array@333
    // <none>@334
    this.allPolys = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.childs = <none>(alloc_array([missing expr], 0));
  }

  function getFirst(): hxd.clipper._Clipper.PolyNode {
    if (this.childs.length > 0) {
      if (this.childs.length <= 0) {
      }
      return this.childs.array[0];
    }
    return null;
  }

  function get_total(): Int {
    var result = this.allPolys.length;
    if (result > 0) {
      if (this.childs.length <= 0) {
      }
      if (this.allPolys.length <= 0) {
      }
      if (this.childs.array[0] != this.allPolys.array[0]) {
        result--;
      }
    }
    return result;
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

