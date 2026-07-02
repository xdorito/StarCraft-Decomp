// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$PolygonBuffer extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.col.PolygonBuffer extends h3d.col.Collider {
  var buffer: hl.types.ArrayBytes_hl_F32;
  var indexes: hl.types.ArrayBytes_Int;
  var startIndex: Int;
  var triCount: Int;
  var isConvex: Bool;
  var source: other;

  static function __constructor__(_: h3d.col.PolygonBuffer) {}

  function setData(indexes: hl.types.ArrayBytes_hl_F32, startIndex: hl.types.ArrayBytes_Int, triCount: other, isConvex: other, _: other) {
    startIndex = if (startIndex == null) {
      0;
    } else {
      startIndex;
    };
    triCount = if (triCount == null) {
      -1;
    } else {
      triCount;
    };
    isConvex = if (isConvex == null) {
      false;
    } else {
      isConvex;
    };
    this.buffer = buffer;
    this.indexes = indexes;
    this.startIndex = startIndex;
    if (0 <= triCount) {
    }
    this.triCount = indexes.length - startIndex / 3;
    this.isConvex = isConvex;
  }

  function getBounds(): h3d.col.Bounds {
    var i = this.startIndex;
    var b = new h3d.col.Bounds@672();
    var t = 0;
    while (this.triCount * 3 > t) {
      t++;
      reg7++;
      if (this.indexes.length <= i) {
      }
      var pos = this.indexes.bytes[0 << 2] * 3;
      reg9++;
      if (this.buffer.length <= pos) {
      }
      reg9++;
      if (this.buffer.length <= reg9) {
      }
      if (this.buffer.length <= reg9) {
      }
      b.xMin = this.buffer.bytes[pos << 2];
      b.xMax = this.buffer.bytes[pos << 2];
      b.yMin = this.buffer.bytes[reg9 << 2];
      b.yMax = this.buffer.bytes[reg9 << 2];
      b.zMin = this.buffer.bytes[reg9 << 2];
      b.zMax = this.buffer.bytes[reg9 << 2];
    }
    return b;
  }

  function getPoints(): hl.types.ArrayObj {
    var vmin = 1073741824;
    var vmax = -1073741824;
    while (this.startIndex + this.triCount * 3 > this.startIndex) {
      var i = this.startIndex;
      i++;
      if (this.indexes.length <= i) {
        var pos = 0;
      }
      pos = this.indexes.bytes[i << 2];
      if (vmin > pos) {
        vmin = pos;
      }
      if (vmin > vmax) {
        vmax = vmin;
      }
    }
    var vcount = vmax + 1 - vmin;
    // _hx_new@29803
    var bits = _hx_new(vcount);
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    while (this.startIndex + this.triCount * 3 > this.startIndex) {
      i = this.startIndex;
      i++;
      if (this.indexes.length <= i) {
        pos = 0;
      }
      pos = this.indexes.bytes[i << 2];
      var vidx = pos - vmin;
      // get@29804
      if (!get(bits, vidx)) {
        pos = pos * 3;
        pos++;
        if (this.buffer.length <= pos) {
        }
        reg17++;
        if (this.buffer.length <= pos) {
        }
        if (this.buffer.length <= reg17) {
        }
        // push@64
        // set@29805
        set(bits, vidx);
      }
    }
    return points;
  }

  function contains(_: h3d.VectorImpl): Bool {
    var i = this.startIndex;
    var p.x = p.x;
    var p.y = p.y;
    var p.z = p.z;
    var t = 0;
    while (this.triCount > t) {
      t++;
      reg9++;
      if (this.indexes.length <= i) {
      }
      var i0 = this.indexes.bytes[0 << 2] * 3;
      reg11++;
      if (this.buffer.length <= i0) {
      }
      var p0.x = this.buffer.bytes[i0 << 2];
      reg11++;
      if (this.buffer.length <= reg11) {
      }
      var p0.y = this.buffer.bytes[reg11 << 2];
      if (this.buffer.length <= reg11) {
      }
      var p0.z = this.buffer.bytes[reg11 << 2];
      reg11++;
      if (this.indexes.length <= reg9) {
      }
      var i1 = this.indexes.bytes[0 << 2] * 3;
      reg14++;
      if (this.buffer.length <= i1) {
      }
      var p1.x = this.buffer.bytes[i1 << 2];
      reg14++;
      if (this.buffer.length <= reg14) {
      }
      var p1.y = this.buffer.bytes[reg14 << 2];
      if (this.buffer.length <= reg14) {
      }
      var p1.z = this.buffer.bytes[reg14 << 2];
      reg14++;
      if (this.indexes.length <= reg11) {
      }
      var i2 = this.indexes.bytes[0 << 2] * 3;
      reg18++;
      if (this.buffer.length <= i2) {
      }
      var p2.x = this.buffer.bytes[i2 << 2];
      reg18++;
      if (this.buffer.length <= reg18) {
      }
      var p2.y = this.buffer.bytes[reg18 << 2];
      if (this.buffer.length <= reg18) {
      }
      var p2.z = this.buffer.bytes[reg18 << 2];
      var d1.x = p1.x - p0.x;
      var d1.y = p1.y - p0.y;
      var d1.z = p1.z - p0.z;
      var d2.x = p2.x - p0.x;
      var d2.y = p2.y - p0.y;
      var d2.z = p2.z - p0.z;
      var n.x = d1.y * d2.z - d1.z * d2.y;
      var n.y = d1.z * d2.x - d1.x * d2.z;
      var n.z = d1.x * d2.y - d1.y * d2.x;
      var d = n.x * p0.x + n.y * p0.y + n.z * p0.z;
      return false;
    }
    return true;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    // thrown@23
    throw thrown("Not implemented")
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    // thrown@23
    throw thrown("Not implemented")
  }

  function dimension(): Float {
    // getBounds@12116
    return this.getBounds().yMax - this.getBounds().yMin;
    return this.getBounds().xMax - this.getBounds().xMin;
  }

  function isPointInTriangle(d1: h3d.col.FPoint, d2: h3d.col.FPoint, _: h3d.col.FPoint): Bool {
    var dot02 = d1.x * d.x + d1.y * d.y + d1.z * d.z;
    var dot12 = d2.x * d.x + d2.y * d.y + d2.z * d.z;
    var dot00 = d1.x * d1.x + d1.y * d1.y + d1.z * d1.z;
    var dot01 = d1.x * d2.x + d1.y * d2.y + d1.z * d2.z;
    var dot11 = d2.x * d2.x + d2.y * d2.y + d2.z * d2.z;
    var invDenom = 1 / dot00 * dot11 - dot01 * dot01;
    var u = dot11 * dot02 - dot01 * dot12 * invDenom;
    var v = dot00 * dot12 - dot01 * dot02 * invDenom;
    return false;
  }

  function closestPointLine(start: h3d.col.FPoint, d: h3d.col.FPoint, _: h3d.col.FPoint): h3d.col.FPoint {
    var t = p.x - start.x * d.x + p.y - start.y * d.y + p.z - start.z * d.z / d.x * d.x + d.y * d.y + d.z * d.z;
    t = 0;
    t = 1;
    return new h3d.col.FPoint@22418(start.x + d.x * t, start.y + d.y * t, start.z + d.z * t);
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    var p.x = p.x;
    var p.y = p.y;
    var p.z = p.z;
    var minDistSq = $Math.POSITIVE_INFINITY;
    var closest = null;
    var i = this.startIndex;
    var t = 0;
    while (this.triCount > t) {
      t++;
      reg13++;
      if (this.indexes.length <= i) {
      }
      var i0 = this.indexes.bytes[0 << 2] * 3;
      reg15++;
      if (this.buffer.length <= i0) {
      }
      var p0.x = this.buffer.bytes[i0 << 2];
      reg15++;
      if (this.buffer.length <= reg15) {
      }
      var p0.y = this.buffer.bytes[reg15 << 2];
      if (this.buffer.length <= reg15) {
      }
      var p0.z = this.buffer.bytes[reg15 << 2];
      reg15++;
      if (this.indexes.length <= reg13) {
      }
      var i1 = this.indexes.bytes[0 << 2] * 3;
      reg18++;
      if (this.buffer.length <= i1) {
      }
      var p1.x = this.buffer.bytes[i1 << 2];
      reg18++;
      if (this.buffer.length <= reg18) {
      }
      var p1.y = this.buffer.bytes[reg18 << 2];
      if (this.buffer.length <= reg18) {
      }
      var p1.z = this.buffer.bytes[reg18 << 2];
      reg18++;
      if (this.indexes.length <= reg15) {
      }
      var i2 = this.indexes.bytes[0 << 2] * 3;
      reg23++;
      if (this.buffer.length <= i2) {
      }
      var p2.x = this.buffer.bytes[i2 << 2];
      reg23++;
      if (this.buffer.length <= reg23) {
      }
      var p2.y = this.buffer.bytes[reg23 << 2];
      if (this.buffer.length <= reg23) {
      }
      var p2.z = this.buffer.bytes[reg23 << 2];
      var c = null;
      var d1.x = p1.x - p0.x;
      var d1.y = p1.y - p0.y;
      var d1.z = p1.z - p0.z;
      var d2.x = p2.x - p0.x;
      var d2.y = p2.y - p0.y;
      var d2.z = p2.z - p0.z;
      var d.x = p.x - p0.x;
      var d.y = p.y - p0.y;
      var d.z = p.z - p0.z;
      // math_sqrt@15808
      var n.x = d1.y * d2.z - d1.z * d2.y * 1 / math_sqrt(0);
      var n.y = d1.z * d2.x - d1.x * d2.z * 1 / math_sqrt(0);
      var n.z = d1.x * d2.y - d1.y * d2.x * 1 / math_sqrt(0);
      var dProj.x = d.x - n.x * d.x * n.x + d.y * n.y + d.z * n.z;
      var dProj.y = d.y - n.y * d.x * n.x + d.y * n.y + d.z * n.z;
      var dProj.z = d.z - n.z * d.x * n.x + d.y * n.y + d.z * n.z;
      c = new h3d.col.FPoint@22418(p0.x + dProj.x, p0.y + dProj.y, p0.z + dProj.z);
      var c1 = new h3d.col.FPoint@22418(p0.x + d1.x * 1, p0.y + d1.y * 1, p0.z + d1.z * 1);
      var c2 = new h3d.col.FPoint@22418(p1.x + d2.x - d1.x * 1, p1.y + d2.y - d1.y * 1, p1.z + d2.z - d1.z * 1);
      var c3 = new h3d.col.FPoint@22418(p0.x + d2.x * 1, p0.y + d2.y * 1, p0.z + d2.z * 1);
      var mag1 = p.x - c1.x * p.x - c1.x + p.y - c1.y * p.y - c1.y + p.z - c1.z * p.z - c1.z;
      var mag2 = p.x - c2.x * p.x - c2.x + p.y - c2.y * p.y - c2.y + p.z - c2.z * p.z - c2.z;
      var mag3 = p.x - c3.x * p.x - c3.x + p.y - c3.y * p.y - c3.y + p.z - c3.z * p.z - c3.z;
      var min = mag1;
      c = c1;
      min = mag2;
      c = c2;
      c = c3;
      var distSq = c.x - p.x * c.x - p.x + c.y - p.y * c.y - p.y + c.z - p.z * c.z - p.z;
      closest = c;
      minDistSq = distSq;
    }
    return new h3d.VectorImpl@664(closest.x, closest.y, closest.z);
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var i = this.startIndex;
    var rdir.x = r.lx;
    var rdir.y = r.ly;
    var rdir.z = r.lz;
    var r0.x = r.px;
    var r0.y = r.py;
    var r0.z = r.pz;
    var best = -1;
    var t = 0;
    while (this.triCount > t) {
      t++;
      reg13++;
      if (this.indexes.length <= i) {
      }
      var i0 = this.indexes.bytes[0 << 2] * 3;
      reg15++;
      if (this.buffer.length <= i0) {
      }
      var p0.x = this.buffer.bytes[i0 << 2];
      reg15++;
      if (this.buffer.length <= reg15) {
      }
      var p0.y = this.buffer.bytes[reg15 << 2];
      if (this.buffer.length <= reg15) {
      }
      var p0.z = this.buffer.bytes[reg15 << 2];
      reg15++;
      if (this.indexes.length <= reg13) {
      }
      var i1 = this.indexes.bytes[0 << 2] * 3;
      reg18++;
      if (this.buffer.length <= i1) {
      }
      var p1.x = this.buffer.bytes[i1 << 2];
      reg18++;
      if (this.buffer.length <= reg18) {
      }
      var p1.y = this.buffer.bytes[reg18 << 2];
      if (this.buffer.length <= reg18) {
      }
      var p1.z = this.buffer.bytes[reg18 << 2];
      reg18++;
      if (this.indexes.length <= reg15) {
      }
      var i2 = this.indexes.bytes[0 << 2] * 3;
      reg23++;
      if (this.buffer.length <= i2) {
      }
      var p2.x = this.buffer.bytes[i2 << 2];
      reg23++;
      if (this.buffer.length <= reg23) {
      }
      var p2.y = this.buffer.bytes[reg23 << 2];
      if (this.buffer.length <= reg23) {
      }
      var p2.z = this.buffer.bytes[reg23 << 2];
      var e1.x = p1.x - p0.x;
      var e1.y = p1.y - p0.y;
      var e1.z = p1.z - p0.z;
      var e2.x = p2.x - p0.x;
      var e2.y = p2.y - p0.y;
      var e2.z = p2.z - p0.z;
      var p.x = rdir.y * e2.z - rdir.z * e2.y;
      var p.y = rdir.z * e2.x - rdir.x * e2.z;
      var p.z = rdir.x * e2.y - rdir.y * e2.x;
      var det = e1.x * p.x + e1.y * p.y + e1.z * p.z;
      continue;
      var invDet = 1 / det;
      var T.x = r0.x - p0.x;
      var T.y = r0.y - p0.y;
      var T.z = r0.z - p0.z;
      var u = T.x * p.x + T.y * p.y + T.z * p.z * invDet;
      if (0 <= u) {
      }
      continue;
      var q.x = T.y * e1.z - T.z * e1.y;
      var q.y = T.z * e1.x - T.x * e1.z;
      var q.z = T.x * e1.y - T.y * e1.x;
      var v = rdir.x * q.x + rdir.y * q.y + rdir.z * q.z * invDet;
      if (0 <= v) {
      }
      continue;
      t = e2.x * q.x + e2.y * q.y + e2.z * q.z * invDet;
      continue;
      if (!bestMatch) {
        return t;
      }
      if (0 <= best) {
      }
      best = t;
    }
    return best;
  }

  function makeDebugObj(): h3d.scene.Object {
    var points = new hl.types.ArrayObj@45();
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    var idx = new hl.types.ArrayBytes_hl_UI16@32();
    var i = this.startIndex;
    var t = 0;
    while (this.triCount > t) {
      t++;
      reg11++;
      if (this.indexes.length <= i) {
      }
      // push@234
      reg11++;
      if (this.indexes.length <= reg11) {
      }
      // push@234
      reg11++;
      if (this.indexes.length <= reg11) {
      }
      // push@234
    }
    i = 0;
    while (this.buffer.length > i) {
      reg6++;
      if (this.buffer.length <= i) {
      }
      reg6++;
      if (this.buffer.length <= reg6) {
      }
      reg6++;
      if (this.buffer.length <= reg6) {
      }
      // push@64
    }
    var prim = new h3d.prim.Polygon@1556(points, idx);
    prim.<field15>();
    return new h3d.scene.Mesh@794(prim, null, null);
  }
}

