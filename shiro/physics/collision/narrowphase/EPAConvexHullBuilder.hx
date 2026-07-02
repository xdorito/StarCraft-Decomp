// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.narrowphase.$Triangle extends hl.Class {
  var MIN_TRIANGLE_AREA: Float;
  var BARYCENTRIC_EPSILON: Float;

  dynamic function __constructor__() {
    this.inQueue = false;
    this.removed = false;
    this.closestPointInterior = false;
    this.closestLenSq = 340282347000000000000000000000000000000;
  }
}

class shiro.physics.collision.narrowphase.$Triangles extends hl.Class {

  dynamic function __constructor__(_: Int) {
    // alloc_array@333
    this.container = alloc_array([missing expr], capacity);
    this.capacity = capacity;
    this.length = 0;
  }
}

class shiro.physics.collision.narrowphase.$TriangleQueue extends hl.Class {

  dynamic function __constructor__() {
    this.triangles = new shiro.physics.collision.narrowphase.Triangles@2002(256);
  }

  dynamic function trianglePredicat(t2: other): Bool {
    return false;
  }
}

class shiro.physics.collision.narrowphase.Triangle {
  var edge0: other;
  var edge1: other;
  var edge2: other;
  var normal: other;
  var centroid: other;
  var closestLenSq: Float;
  var lambdaX: Float;
  var lambdaY: Float;
  var lambdaRelativeTo0: Bool;
  var closestPointInterior: Bool;
  var removed: Bool;
  var inQueue: Bool;
  static var MIN_TRIANGLE_AREA: Float;
  static var BARYCENTRIC_EPSILON: Float;

  static function __constructor__(_: other) {
    this.inQueue = false;
    this.removed = false;
    this.closestPointInterior = false;
    this.closestLenSq = 340282347000000000000000000000000000000;
  }

  function initialize(idx1: Int, idx2: Int, positions: Int, _: other) {
    this.removed = false;
    this.inQueue = false;
    this.closestPointInterior = false;
    this.closestLenSq = 340282347000000000000000000000000000000;
    this.edge0.startIdx = idx0;
    this.edge1.startIdx = idx1;
    this.edge2.startIdx = idx2;
    this.edge0.neighbourTriangle = null;
    this.edge1.neighbourTriangle = null;
    this.edge2.neighbourTriangle = null;
    var _this.x = positions[idx0].x;
    var _this.y = positions[idx0].y;
    var _this.z = positions[idx0].z;
    _this.x = positions[idx1].x;
    _this.y = positions[idx1].y;
    _this.z = positions[idx1].z;
    var y2.x = positions[idx2].x;
    var y2.y = positions[idx2].y;
    var y2.z = positions[idx2].z;
    this.centroid.x = _this.x + _this.x + y2.x * 0.3333333333333333;
    this.centroid.y = _this.y + _this.y + y2.y * 0.3333333333333333;
    this.centroid.z = _this.z + _this.z + y2.z * 0.3333333333333333;
    _this.x = _this.x - _this.x;
    _this.y = _this.y - _this.y;
    _this.z = _this.z - _this.z;
    _this.x = y2.x - _this.x;
    _this.y = y2.y - _this.y;
    _this.z = y2.z - _this.z;
    _this.x = y2.x - _this.x;
    _this.y = y2.y - _this.y;
    _this.z = y2.z - _this.z;
    var y20DotY20 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var y21DotY21 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    this.normal.x = _this.y * _this.z - _this.z * _this.y;
    this.normal.y = _this.z * _this.x - _this.x * _this.z;
    this.normal.z = _this.x * _this.y - _this.y * _this.x;
    var normalLenSq = this.normal.x * this.normal.x + this.normal.y * this.normal.y + this.normal.z * this.normal.z;
    var cDotN = this.centroid.x * this.normal.x + this.centroid.y * this.normal.y + this.centroid.z * this.normal.z;
    this.closestLenSq = cDotN * reg37 / normalLenSq;
    var y10DotY10 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var y10DotY20 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var determinant = y10DotY10 * y20DotY20 - y10DotY20 * y10DotY20;
    var y0DotY10 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var y0DotY20 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var l0 = y10DotY20 * y0DotY20 - y20DotY20 * y0DotY10 / determinant;
    var l1 = y10DotY20 * y0DotY10 - y10DotY10 * y0DotY20 / determinant;
    this.lambdaX = l0;
    this.lambdaY = l1;
    this.lambdaRelativeTo0 = true;
    this.closestPointInterior = true;
    this.normal.x = _this.y * _this.z - _this.z * _this.y;
    this.normal.y = _this.z * _this.x - _this.x * _this.z;
    this.normal.z = _this.x * _this.y - _this.y * _this.x;
    normalLenSq = this.normal.x * this.normal.x + this.normal.y * this.normal.y + this.normal.z * this.normal.z;
    cDotN = this.centroid.x * this.normal.x + this.centroid.y * this.normal.y + this.centroid.z * this.normal.z;
    this.closestLenSq = cDotN * reg37 / normalLenSq;
    y10DotY10 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var y10DotY21 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    determinant = y10DotY10 * y21DotY21 - y10DotY21 * y10DotY21;
    var y1DotY10 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var y1DotY21 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    l0 = y21DotY21 * y1DotY10 - y10DotY21 * y1DotY21 / determinant;
    l1 = y10DotY21 * y1DotY10 - y10DotY10 * y1DotY21 / determinant;
    this.lambdaX = l0;
    this.lambdaY = l1;
    this.lambdaRelativeTo0 = false;
    this.closestPointInterior = true;
  }

  function isFacing(_: other): Bool {
    return false;
  }

  function isFacingOrigin(): Bool {
    return false;
  }

  function getNextEdge(_: Int): other {
    idx = idx + 1 % 3;
    switch (idx) {
      default:
        // thrown@23
        throw thrown("assert")
        return this.edge0;
        return this.edge1;
        return this.edge2;
    }
  }

  function getEdge(_: Int): other {
    switch (idx) {
      default:
        // thrown@23
        throw thrown("assert")
        return this.edge0;
        return this.edge1;
        return this.edge2;
    }
  }
}

class shiro.physics.collision.narrowphase.$TriangleFactory extends hl.Class {

  dynamic function __constructor__() {
    this.nextFree = null;
    // alloc_carray@25691
    this.container = alloc_carray(shiro.physics.collision.narrowphase.$Triangle.__type__, 256);
    // clear@12179
    this.clear();
  }
}

class shiro.physics.collision.narrowphase.$EPAConvexHullBuilder extends hl.Class {
  var MAX_EDGE_LENGTH: Int;
  var MAX_TRIANGLES: Int;

  dynamic function __constructor__() {
    this.factory = new shiro.physics.collision.narrowphase.TriangleFactory@2004();
    this.triangleQueue = new shiro.physics.collision.narrowphase.TriangleQueue@2006();
    this.newTriangles = new shiro.physics.collision.narrowphase.Triangles@2002(128);
    // alloc_carray@25691
    this.stack = alloc_carray(shiro.physics.collision.narrowphase.$StackEntry.__type__, 128);
    // alloc_carray@25691
    this.edges = alloc_carray(shiro.physics.collision.narrowphase.$Edge.__type__, 128);
  }

  dynamic function linkTriangle(edge1: Int, t2: other, edge2: Int) {
    switch (edge1) {
      default:
        // thrown@23
        throw thrown("assert")
        var e1 = t1.edge0;
      case 1:
        e1 = t1.edge1;
      case 2:
        e1 = t1.edge2;
    }
    switch (edge2) {
      default:
        // thrown@23
        throw thrown("assert")
        var e2 = t2.edge0;
      case 1:
        e2 = t2.edge1;
      case 2:
        e2 = t2.edge2;
    }
    switch (edge2 + 1 % 3) {
      default:
        // thrown@23
        throw thrown("assert")
      case 1:
      case 2:
    }
    if (e1.startIdx == t2.edge2.startIdx) {
    }
    switch (edge1 + 1 % 3) {
      default:
        // thrown@23
        throw thrown("assert")
      case 1:
      case 2:
    }
    if (e2.startIdx == t1.edge2.startIdx) {
    }
    e1.neighbourTriangle = t2;
    e1.neighbourEdge = edge2;
    e2.neighbourTriangle = t1;
    e2.neighbourEdge = edge1;
  }
}

class shiro.physics.collision.narrowphase.EPAConvexHullBuilder {
  var positions: other;
  var newTriangles: shiro.physics.collision.narrowphase.Triangles;
  var factory: shiro.physics.collision.narrowphase.TriangleFactory;
  var triangleQueue: shiro.physics.collision.narrowphase.TriangleQueue;
  var stack: other;
  var edges: other;
  var numEdges: Int;
  static var MAX_EDGE_LENGTH: Int;
  static var MAX_TRIANGLES: Int;

  static function __constructor__(_: shiro.physics.collision.narrowphase.EPAConvexHullBuilder) {
    this.factory = new shiro.physics.collision.narrowphase.TriangleFactory@2004();
    this.triangleQueue = new shiro.physics.collision.narrowphase.TriangleQueue@2006();
    this.newTriangles = new shiro.physics.collision.narrowphase.Triangles@2002(128);
    // alloc_carray@25691
    this.stack = alloc_carray(shiro.physics.collision.narrowphase.$StackEntry.__type__, 128);
    // alloc_carray@25691
    this.edges = alloc_carray(shiro.physics.collision.narrowphase.$Edge.__type__, 128);
  }

  static function linkTriangle(t1: other, edge1: Int, t2: other, edge2: Int) {
    switch (edge1) {
      default:
        // thrown@23
        throw thrown("assert")
        var e1 = t1.edge0;
      case 1:
        e1 = t1.edge1;
      case 2:
        e1 = t1.edge2;
    }
    switch (edge2) {
      default:
        // thrown@23
        throw thrown("assert")
        var e2 = t2.edge0;
      case 1:
        e2 = t2.edge1;
      case 2:
        e2 = t2.edge2;
    }
    switch (edge2 + 1 % 3) {
      default:
        // thrown@23
        throw thrown("assert")
      case 1:
      case 2:
    }
    if (e1.startIdx == t2.edge2.startIdx) {
    }
    switch (edge1 + 1 % 3) {
      default:
        // thrown@23
        throw thrown("assert")
      case 1:
      case 2:
    }
    if (e2.startIdx == t1.edge2.startIdx) {
    }
    e1.neighbourTriangle = t2;
    e1.neighbourEdge = edge2;
    e2.neighbourTriangle = t1;
    e2.neighbourEdge = edge1;
  }

  function reset(_: other) {
    this.positions = positions;
    // reset@12160
    this.triangleQueue.reset();
    while (this.newTriangles.length > 0) {
      reg7++;
      this.newTriangles.container[0] = null;
    }
    this.newTriangles.length = 0;
    this.numEdges = 0;
  }

  function initialize(idx2: Int, idx3: Int, _: Int) {
    // clear@12179
    this.factory.clear();
    // createTriangle@12180
    var t1 = createTriangle(this.factory, idx1, idx2, idx3, this.positions);
    // createTriangle@12180
    var t2 = createTriangle(this.factory, idx1, idx3, idx2, this.positions);
    // linkTriangle@12183
    linkTriangle(t1, 0, t2, 2);
    // linkTriangle@12183
    linkTriangle(t1, 1, t2, 1);
    // linkTriangle@12183
    linkTriangle(t1, 2, t2, 0);
    // push@12161
    this.triangleQueue.push(t1);
    // push@12161
    this.triangleQueue.push(t2);
  }

  function hasNextTriangle(): Bool {
    if (this.triangleQueue.triangles.length != 0) {
    }
    return false;
  }

  function peekClosestTriangleInQueue(): other {
    // peekClosest@12162
    return this.triangleQueue.peekClosest();
  }

  function popClosestTriangleFromQueue(): other {
    // popClosest@12163
    return this.triangleQueue.popClosest();
  }

  function findFacingTriangle(out: other, _: other): other {
    var best = null;
    var bestDistSq = 0;
    while (this.triangleQueue.triangles.length > 0) {
      reg9++;
      var t = this.triangleQueue.triangles.container[0];
      if (!t.removed) {
        var dot = t.normal.x * pos.x - t.centroid.x + t.normal.y * pos.y - t.centroid.y + t.normal.z * pos.z - t.centroid.z;
        var distSq = dot * dot / t.normal.x * t.normal.x + t.normal.y * t.normal.y + t.normal.z * t.normal.z;
        best = t;
        bestDistSq = distSq;
      }
    }
    out.bestDistSq = bestDistSq;
    return best;
  }

  function addPoint(idx: other, closestDistSq: Int, _: Float): Bool {
    var pos = this.positions[idx];
    while (this.newTriangles.length > 0) {
      reg10++;
      this.newTriangles.container[0] = null;
    }
    this.newTriangles.length = 0;
    var triangles = this.newTriangles;
    this.numEdges = 0;
    // findEdge@12156
    if (!this.findEdge(facingTriangle, pos, this.edges)) {
      return false;
    }
    while (this.numEdges > 0) {
      var i = 0;
      i++;
      // createTriangle@12180
      var nt = createTriangle(this.factory, this.edges[i].startIdx, this.edges[i + 1 % this.numEdges].startIdx, idx, this.positions);
      if (nt == null) {
        return false;
      }
      reg19++;
      triangles.length = reg19;
      triangles.container[triangles.length] = nt;
      if (nt.closestPointInterior) {
      }
      if (closestDistSq <= nt.closestLenSq) {
      }
      // push@12161
      this.triangleQueue.push(nt);
    }
    while (this.numEdges > 0) {
      i = 0;
      i++;
      // linkTriangle@12183
      linkTriangle(triangles.container[i], 0, this.edges[i].neighbourTriangle, this.edges[i].neighbourEdge);
      // linkTriangle@12183
      linkTriangle(triangles.container[i], 1, triangles.container[i + 1 % this.numEdges], 2);
    }
    return true;
  }

  function findEdge(vertex: other, edges: other, _: other): Bool {
    facingTriangle.removed = true;
    var curStackPos = 0;
    var s = this.stack[0];
    s.triangle = facingTriangle;
    s.edge = 0;
    s.iter = -1;
    var nextExpectedStartIdx = -1;
    while (true) {
      var cur = this.stack[curStackPos];
      cur.iter++;
      cur.iter = cur.iter;
      if (3 <= cur.iter) {
        // unlinkTriangle@12158
        this.unlinkTriangle(cur.triangle);
        curStackPos--;
        if (0 > curStackPos) {
          break;
        }
      }
      switch (cur.edge + cur.iter % 3) {
        default:
          // thrown@23
          throw thrown("assert")
          var e = cur.triangle.edge0;
        case 1:
          e = cur.triangle.edge1;
        case 2:
          e = cur.triangle.edge2;
      }
      var n = e.neighbourTriangle;
      if (n != null) {
        if (!n.removed) {
          n.removed = true;
          curStackPos++;
          var newEntry = this.stack[curStackPos];
          newEntry.triangle = n;
          newEntry.edge = e.neighbourEdge;
          newEntry.iter = 0;
          if (e.startIdx != nextExpectedStartIdx) {
            if (nextExpectedStartIdx != -1) {
              return false;
            }
          }
          switch (e.neighbourEdge) {
            default:
              // thrown@23
              throw thrown("assert")
            case 1:
            case 2:
          }
          nextExpectedStartIdx = n.edge2.startIdx;
          reg20++;
          this.numEdges = reg20;
          edges[this.numEdges] = e;
        }
      }
    }
    if (3 <= this.numEdges) {
    }
    return false;
  }

  function freeTriangle(_: other) {
    // freeTriangle@12181
    this.factory.freeTriangle(t);
  }

  function unlinkTriangle(_: other) {
    var edge = t.edge0;
    if (edge.neighbourTriangle != null) {
      switch (edge.neighbourEdge) {
        default:
          // thrown@23
          throw thrown("assert")
          var neighbourEdge = edge.neighbourTriangle.edge0;
        case 1:
          neighbourEdge = edge.neighbourTriangle.edge1;
        case 2:
          neighbourEdge = edge.neighbourTriangle.edge2;
      }
      neighbourEdge.neighbourTriangle = null;
      edge.neighbourTriangle = null;
    }
    edge = t.edge1;
    if (edge.neighbourTriangle != null) {
      switch (edge.neighbourEdge) {
        default:
          // thrown@23
          throw thrown("assert")
          neighbourEdge = edge.neighbourTriangle.edge0;
        case 1:
          neighbourEdge = edge.neighbourTriangle.edge1;
        case 2:
          neighbourEdge = edge.neighbourTriangle.edge2;
      }
      neighbourEdge.neighbourTriangle = null;
      edge.neighbourTriangle = null;
    }
    edge = t.edge2;
    if (edge.neighbourTriangle != null) {
      switch (edge.neighbourEdge) {
        default:
          // thrown@23
          throw thrown("assert")
          neighbourEdge = edge.neighbourTriangle.edge0;
        case 1:
          neighbourEdge = edge.neighbourTriangle.edge1;
        case 2:
          neighbourEdge = edge.neighbourTriangle.edge2;
      }
      neighbourEdge.neighbourTriangle = null;
      edge.neighbourTriangle = null;
    }
    if (!t.inQueue) {
      // freeTriangle@12181
      this.factory.freeTriangle(t);
    }
  }

  function createTriangle(idx2: Int, idx3: Int, _: Int): other {
    // createTriangle@12180
    return createTriangle(this.factory, idx1, idx2, idx3, this.positions);
  }
}

class shiro.physics.collision.narrowphase.Triangles {
  var container: other;
  var capacity: Int;
  var length: Int;

  static function __constructor__(capacity: shiro.physics.collision.narrowphase.Triangles, _: Int) {
    // alloc_array@333
    this.container = alloc_array([missing expr], capacity);
    this.capacity = capacity;
    this.length = 0;
  }

  function get(_: Int): other {
    return this.container[idx];
  }

  function set(t: Int, _: other): other {
    this.container[idx] = t;
    return t;
  }

  function push(_: other) {
    reg5++;
    this.length = reg5;
    this.container[this.length] = t;
  }

  function pop(): other {
    this.length--;
    this.length = this.length;
    var t = this.container[this.length];
    this.container[this.length] = null;
    return t;
  }

  function clear() {
    while (this.length > 0) {
      var i = 0;
      i++;
      this.container[i] = null;
    }
    this.length = 0;
  }

  function iterator(): shiro.physics.collision.narrowphase.TrianglesIterator {
    return new shiro.physics.collision.narrowphase.TrianglesIterator@36108(this, 0);
  }
}

class shiro.physics.collision.narrowphase.TriangleFactory {
  var container: other;
  var nextFree: other;
  var cursor: Int;

  static function __constructor__(_: shiro.physics.collision.narrowphase.TriangleFactory) {
    this.nextFree = null;
    // alloc_carray@25691
    this.container = alloc_carray(shiro.physics.collision.narrowphase.$Triangle.__type__, 256);
    // clear@12179
    this.clear();
  }

  function clear() {
    this.nextFree = null;
    this.cursor = 0;
  }

  function createTriangle(idx1: Int, idx2: Int, positions: Int, _: other): other {
    var t = null;
    if (this.nextFree != null) {
      t = this.nextFree;
      this.nextFree = this.nextFree.nextFree;
    } else {
      if (256 <= this.cursor) {
        return null;
      }
      reg11++;
      this.cursor = reg11;
      t = this.container[this.cursor];
    }
    // initialize@12170
    initialize(t, idx0, idx1, idx2, positions);
    return t;
  }

  function freeTriangle(_: other) {
    var freeBlock = t;
    freeBlock.nextFree = this.nextFree;
    this.nextFree = freeBlock;
  }
}

class shiro.physics.collision.narrowphase.TriangleQueue {
  var triangles: shiro.physics.collision.narrowphase.Triangles;

  static function __constructor__(_: shiro.physics.collision.narrowphase.TriangleQueue) {
    this.triangles = new shiro.physics.collision.narrowphase.Triangles@2002(256);
  }

  static function trianglePredicat(t1: other, t2: other): Bool {
    return false;
  }

  function reset() {
    while (this.triangles.length > 0) {
      reg5++;
      this.triangles.container[0] = null;
    }
    this.triangles.length = 0;
  }

  function push(_: other) {
    reg6++;
    this.triangles.length = reg6;
    this.triangles.container[this.triangles.length] = t;
    t.inQueue = true;
    var count = this.triangles.length;
    var current = count - 1;
    while (current > 0) {
      var currentElem = this.triangles.container[current];
      var parent = current - 1 >> 1;
      var parentElem = this.triangles.container[parent];
      // trianglePredicat@12177
      if (trianglePredicat(parentElem, currentElem)) {
        this.triangles.container[current] = parentElem;
        this.triangles.container[parent] = currentElem;
        current = parent;
      }
      break;
    }
  }

  function peekClosest(): other {
    return this.triangles.container[0];
  }

  function popClosest(): other {
    reg1.triangles.container[0] = reg1.triangles.container[this.triangles.length - 1];
    reg1.triangles.container[this.triangles.length - 1] = reg1.triangles.container[0];
    var count = this.triangles.length - 1;
    var largest = 0;
    while (true) {
      var child = largest << 1 + 1;
      if (count <= child) {
        break;
      }
      var prevLargest = largest;
      // trianglePredicat@12177
      if (trianglePredicat(this.triangles.container[prevLargest], this.triangles.container[child])) {
        largest = child;
      }
      largest++;
      if (count > largest) {
        // trianglePredicat@12177
      }
      if (false) {
        largest = largest;
      }
      if (prevLargest == largest) {
        break;
      }
      this.triangles.container[prevLargest] = this.triangles.container[largest];
      this.triangles.container[largest] = this.triangles.container[prevLargest];
    }
    this.triangles.length--;
    this.triangles.length = this.triangles.length;
    this.triangles.container[this.triangles.length] = null;
    return this.triangles.container[this.triangles.length];
  }
}

class shiro.physics.collision.narrowphase.$TrianglesIterator extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.collision.narrowphase.Triangles, _: Int) {
    this.i = i;
    this.a = a;
    this.l = this.a.length;
  }
}

class shiro.physics.collision.narrowphase.TrianglesIterator {
  var i: Int;
  var l: Int;
  var a: shiro.physics.collision.narrowphase.Triangles;

  static function __constructor__(a: shiro.physics.collision.narrowphase.TrianglesIterator, i: shiro.physics.collision.narrowphase.Triangles, _: Int) {
    this.i = i;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): other {
    reg2++;
    this.i = reg2;
    return this.a.container[this.i];
  }
}

