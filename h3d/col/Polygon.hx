// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$TriPlane extends hl.Class {

  dynamic function __constructor__(_: other) {
    o = if (o == null) {
      false;
    } else {
      o;
    };
    this.next = null;
    this.oriented = o;
  }
}

class h3d.col.$Polygon extends hl.Class {

  dynamic function __constructor__(_: other) {
    o = if (o == null) {
      false;
    } else {
      o;
    };
    this.oriented = o;
  }

  dynamic function fromPolygon2D(z: other, oriented: other): h3d.col.Polygon {
    z = if (z == null) {
      0;
    } else {
      z;
    };
    oriented = if (oriented == null) {
      true;
    } else {
      oriented;
    };
    var pout = new h3d.col.Polygon@5976(null);
    // isConvex@29512
    if (isConvex(p)) {
      var p0 = if (p.length <= 0) {
        null;
      } else {
        p.array[0];
      };
      while (p.length - 2 > 0) {
        var i = 0;
        i++;
        if (p.length <= i + 1) {
          var p1 = null;
        }
        p1 = p.array[i + 1];
        if (p.length <= i + 2) {
          var p2 = null;
        }
        p2 = p.array[i + 2];
        var t = new h3d.col.TriPlane@5977(oriented);
        t.p0x = p0.x;
        t.p0y = p0.y;
        t.p0z = z;
        t.d = p1.y - p0.y * z - z - z - z * p2.y - p0.y * p0.x + z - z * p2.x - p0.x - p1.x - p0.x * z - z * p0.y + p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x * z;
        t.nx = p1.y - p0.y * z - z - z - z * p2.y - p0.y;
        t.ny = z - z * p2.x - p0.x - p1.x - p0.x * z - z;
        t.nz = p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x;
        t.d1x = p1.x - p0.x;
        t.d1y = p1.y - p0.y;
        t.d1z = z - z;
        t.d2x = p2.x - p0.x;
        t.d2y = p2.y - p0.y;
        t.d2z = z - z;
        t.dot00 = p1.x - p0.x * p1.x - p0.x + p1.y - p0.y * p1.y - p0.y + z - z * z - z;
        t.dot01 = p1.x - p0.x * p2.x - p0.x + p1.y - p0.y * p2.y - p0.y + z - z * z - z;
        t.dot11 = p2.x - p0.x * p2.x - p0.x + p2.y - p0.y * p2.y - p0.y + z - z * z - z;
        t.invDenom = 1 / t.dot00 * t.dot11 - t.dot01 * t.dot01;
        t.next = pout.triPlanes;
        pout.triPlanes = t;
      }
    } else {
      // fastTriangulate@29498
      var idx = fastTriangulate(p);
      while (idx.length / 3 > 0) {
        i = 0;
        i++;
        if (idx.length <= i * 3) {
        }
        if (p.length <= idx.bytes[0 << 2]) {
          p0 = null;
        }
        p0 = p.array[idx.bytes[0 << 2]];
        if (idx.length <= i * 3 + 1) {
        }
        if (p.length <= idx.bytes[0 << 2]) {
          p1 = null;
        }
        p1 = p.array[idx.bytes[0 << 2]];
        if (idx.length <= i * 3 + 2) {
        }
        if (p.length <= idx.bytes[0 << 2]) {
          p2 = null;
        }
        p2 = p.array[idx.bytes[0 << 2]];
        t = new h3d.col.TriPlane@5977(reg7);
        t.p0x = p0.x;
        t.p0y = p0.y;
        t.p0z = z;
        t.d = p1.y - p0.y * z - z - z - z * p2.y - p0.y * p0.x + z - z * p2.x - p0.x - p1.x - p0.x * z - z * p0.y + p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x * z;
        t.nx = p1.y - p0.y * z - z - z - z * p2.y - p0.y;
        t.ny = z - z * p2.x - p0.x - p1.x - p0.x * z - z;
        t.nz = p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x;
        t.d1x = p1.x - p0.x;
        t.d1y = p1.y - p0.y;
        t.d1z = z - z;
        t.d2x = p2.x - p0.x;
        t.d2y = p2.y - p0.y;
        t.d2z = z - z;
        t.dot00 = p1.x - p0.x * p1.x - p0.x + p1.y - p0.y * p1.y - p0.y + z - z * z - z;
        t.dot01 = p1.x - p0.x * p2.x - p0.x + p1.y - p0.y * p2.y - p0.y + z - z * z - z;
        t.dot11 = p2.x - p0.x * p2.x - p0.x + p2.y - p0.y * p2.y - p0.y + z - z * z - z;
        t.invDenom = 1 / t.dot00 * t.dot11 - t.dot01 * t.dot01;
        t.next = pout.triPlanes;
        pout.triPlanes = t;
      }
    }
    return pout;
  }
}

class h3d.col.Polygon extends h3d.col.Collider {
  var triPlanes: h3d.col.TriPlane;
  var oriented: Bool;

  static function __constructor__(o: h3d.col.Polygon, _: other) {
    o = if (o == null) {
      false;
    } else {
      o;
    };
    this.oriented = o;
  }

  static function fromPolygon2D(p: hl.types.ArrayObj, z: other, oriented: other): h3d.col.Polygon {
    z = if (z == null) {
      0;
    } else {
      z;
    };
    oriented = if (oriented == null) {
      true;
    } else {
      oriented;
    };
    var pout = new h3d.col.Polygon@5976(null);
    // isConvex@29512
    if (isConvex(p)) {
      var p0 = if (p.length <= 0) {
        null;
      } else {
        p.array[0];
      };
      while (p.length - 2 > 0) {
        var i = 0;
        i++;
        if (p.length <= i + 1) {
          var p1 = null;
        }
        p1 = p.array[i + 1];
        if (p.length <= i + 2) {
          var p2 = null;
        }
        p2 = p.array[i + 2];
        var t = new h3d.col.TriPlane@5977(oriented);
        t.p0x = p0.x;
        t.p0y = p0.y;
        t.p0z = z;
        t.d = p1.y - p0.y * z - z - z - z * p2.y - p0.y * p0.x + z - z * p2.x - p0.x - p1.x - p0.x * z - z * p0.y + p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x * z;
        t.nx = p1.y - p0.y * z - z - z - z * p2.y - p0.y;
        t.ny = z - z * p2.x - p0.x - p1.x - p0.x * z - z;
        t.nz = p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x;
        t.d1x = p1.x - p0.x;
        t.d1y = p1.y - p0.y;
        t.d1z = z - z;
        t.d2x = p2.x - p0.x;
        t.d2y = p2.y - p0.y;
        t.d2z = z - z;
        t.dot00 = p1.x - p0.x * p1.x - p0.x + p1.y - p0.y * p1.y - p0.y + z - z * z - z;
        t.dot01 = p1.x - p0.x * p2.x - p0.x + p1.y - p0.y * p2.y - p0.y + z - z * z - z;
        t.dot11 = p2.x - p0.x * p2.x - p0.x + p2.y - p0.y * p2.y - p0.y + z - z * z - z;
        t.invDenom = 1 / t.dot00 * t.dot11 - t.dot01 * t.dot01;
        t.next = pout.triPlanes;
        pout.triPlanes = t;
      }
    } else {
      // fastTriangulate@29498
      var idx = fastTriangulate(p);
      while (idx.length / 3 > 0) {
        i = 0;
        i++;
        if (idx.length <= i * 3) {
        }
        if (p.length <= idx.bytes[0 << 2]) {
          p0 = null;
        }
        p0 = p.array[idx.bytes[0 << 2]];
        if (idx.length <= i * 3 + 1) {
        }
        if (p.length <= idx.bytes[0 << 2]) {
          p1 = null;
        }
        p1 = p.array[idx.bytes[0 << 2]];
        if (idx.length <= i * 3 + 2) {
        }
        if (p.length <= idx.bytes[0 << 2]) {
          p2 = null;
        }
        p2 = p.array[idx.bytes[0 << 2]];
        t = new h3d.col.TriPlane@5977(reg7);
        t.p0x = p0.x;
        t.p0y = p0.y;
        t.p0z = z;
        t.d = p1.y - p0.y * z - z - z - z * p2.y - p0.y * p0.x + z - z * p2.x - p0.x - p1.x - p0.x * z - z * p0.y + p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x * z;
        t.nx = p1.y - p0.y * z - z - z - z * p2.y - p0.y;
        t.ny = z - z * p2.x - p0.x - p1.x - p0.x * z - z;
        t.nz = p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x;
        t.d1x = p1.x - p0.x;
        t.d1y = p1.y - p0.y;
        t.d1z = z - z;
        t.d2x = p2.x - p0.x;
        t.d2y = p2.y - p0.y;
        t.d2z = z - z;
        t.dot00 = p1.x - p0.x * p1.x - p0.x + p1.y - p0.y * p1.y - p0.y + z - z * z - z;
        t.dot01 = p1.x - p0.x * p2.x - p0.x + p1.y - p0.y * p2.y - p0.y + z - z * z - z;
        t.dot11 = p2.x - p0.x * p2.x - p0.x + p2.y - p0.y * p2.y - p0.y + z - z * z - z;
        t.invDenom = 1 / t.dot00 * t.dot11 - t.dot01 * t.dot01;
        t.next = pout.triPlanes;
        pout.triPlanes = t;
      }
    }
    return pout;
  }

  function addBuffers(indexes: hl.types.ArrayBytes_hl_F32, stride: hl.types.ArrayBytes_Int, _: other) {
    stride = if (stride == null) {
      3;
    } else {
      stride;
    };
    while (indexes.length / 3 > 0) {
      var i = 0;
      i++;
      var k = i * 3;
      var t = new h3d.col.TriPlane@5977(this.oriented);
      if (indexes.length <= k) {
      }
      var i0 = indexes.bytes[k << 2] * stride;
      if (indexes.length <= k + 1) {
      }
      var i1 = indexes.bytes[0 << 2] * stride;
      if (indexes.length <= k + 2) {
      }
      var i2 = indexes.bytes[0 << 2] * stride;
      if (vertexes.length <= i0) {
      }
      if (vertexes.length <= i0 + 1) {
      }
      if (vertexes.length <= i0 + 2) {
      }
      if (vertexes.length <= i1) {
      }
      if (vertexes.length <= i1 + 1) {
      }
      if (vertexes.length <= i1 + 2) {
      }
      if (vertexes.length <= i2) {
      }
      if (vertexes.length <= i2 + 1) {
      }
      if (vertexes.length <= i2 + 2) {
      }
      t.p0x = vertexes.bytes[i0 << 2];
      t.p0y = vertexes.bytes[i0 + 1 << 2];
      t.p0z = vertexes.bytes[i0 + 2 << 2];
      t.d = vertexes.bytes[i1 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] * vertexes.bytes[i2 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] - vertexes.bytes[i1 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] * vertexes.bytes[i2 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] * vertexes.bytes[i0 << 2] + vertexes.bytes[i1 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] * vertexes.bytes[i2 << 2] - vertexes.bytes[i0 << 2] - vertexes.bytes[i1 << 2] - vertexes.bytes[i0 << 2] * vertexes.bytes[i2 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] * vertexes.bytes[i0 + 1 << 2] + vertexes.bytes[i1 << 2] - vertexes.bytes[i0 << 2] * vertexes.bytes[i2 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] - vertexes.bytes[i1 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] * vertexes.bytes[i2 << 2] - vertexes.bytes[i0 << 2] * vertexes.bytes[i0 + 2 << 2];
      t.nx = vertexes.bytes[i1 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] * vertexes.bytes[i2 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] - vertexes.bytes[i1 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] * vertexes.bytes[i2 + 1 << 2] - vertexes.bytes[i0 + 1 << 2];
      t.ny = vertexes.bytes[i1 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] * vertexes.bytes[i2 << 2] - vertexes.bytes[i0 << 2] - vertexes.bytes[i1 << 2] - vertexes.bytes[i0 << 2] * vertexes.bytes[i2 + 2 << 2] - vertexes.bytes[i0 + 2 << 2];
      t.nz = vertexes.bytes[i1 << 2] - vertexes.bytes[i0 << 2] * vertexes.bytes[i2 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] - vertexes.bytes[i1 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] * vertexes.bytes[i2 << 2] - vertexes.bytes[i0 << 2];
      t.d1x = vertexes.bytes[i1 << 2] - vertexes.bytes[i0 << 2];
      t.d1y = vertexes.bytes[i1 + 1 << 2] - vertexes.bytes[i0 + 1 << 2];
      t.d1z = vertexes.bytes[i1 + 2 << 2] - vertexes.bytes[i0 + 2 << 2];
      t.d2x = vertexes.bytes[i2 << 2] - vertexes.bytes[i0 << 2];
      t.d2y = vertexes.bytes[i2 + 1 << 2] - vertexes.bytes[i0 + 1 << 2];
      t.d2z = vertexes.bytes[i2 + 2 << 2] - vertexes.bytes[i0 + 2 << 2];
      t.dot00 = vertexes.bytes[i1 << 2] - vertexes.bytes[i0 << 2] * vertexes.bytes[i1 << 2] - vertexes.bytes[i0 << 2] + vertexes.bytes[i1 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] * vertexes.bytes[i1 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] + vertexes.bytes[i1 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] * vertexes.bytes[i1 + 2 << 2] - vertexes.bytes[i0 + 2 << 2];
      t.dot01 = vertexes.bytes[i1 << 2] - vertexes.bytes[i0 << 2] * vertexes.bytes[i2 << 2] - vertexes.bytes[i0 << 2] + vertexes.bytes[i1 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] * vertexes.bytes[i2 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] + vertexes.bytes[i1 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] * vertexes.bytes[i2 + 2 << 2] - vertexes.bytes[i0 + 2 << 2];
      t.dot11 = vertexes.bytes[i2 << 2] - vertexes.bytes[i0 << 2] * vertexes.bytes[i2 << 2] - vertexes.bytes[i0 << 2] + vertexes.bytes[i2 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] * vertexes.bytes[i2 + 1 << 2] - vertexes.bytes[i0 + 1 << 2] + vertexes.bytes[i2 + 2 << 2] - vertexes.bytes[i0 + 2 << 2] * vertexes.bytes[i2 + 2 << 2] - vertexes.bytes[i0 + 2 << 2];
      t.invDenom = 1 / t.dot00 * t.dot11 - t.dot01 * t.dot01;
      t.next = this.triPlanes;
      this.triPlanes = t;
    }
  }

  function isConvex(): Bool {
    return true;
  }

  function clone(): h3d.col.Polygon {
    var clone = new h3d.col.Polygon@5976(this.oriented);
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).p0x = this.triPlanes.p0x;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).p0y = this.triPlanes.p0y;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).p0z = this.triPlanes.p0z;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).d1x = this.triPlanes.d1x;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).d1y = this.triPlanes.d1y;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).d1z = this.triPlanes.d1z;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).d2x = this.triPlanes.d2x;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).d2y = this.triPlanes.d2y;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).d2z = this.triPlanes.d2z;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).dot00 = this.triPlanes.dot00;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).dot01 = this.triPlanes.dot01;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).dot11 = this.triPlanes.dot11;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).invDenom = this.triPlanes.invDenom;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).nx = this.triPlanes.nx;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).ny = this.triPlanes.ny;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).nz = this.triPlanes.nz;
    new h3d.col.TriPlane@5977(this.triPlanes.oriented).d = this.triPlanes.d;
    if (this.triPlanes.next != null) {
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).p0x = this.triPlanes.next.p0x;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).p0y = this.triPlanes.next.p0y;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).p0z = this.triPlanes.next.p0z;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).d1x = this.triPlanes.next.d1x;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).d1y = this.triPlanes.next.d1y;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).d1z = this.triPlanes.next.d1z;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).d2x = this.triPlanes.next.d2x;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).d2y = this.triPlanes.next.d2y;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).d2z = this.triPlanes.next.d2z;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).dot00 = this.triPlanes.next.dot00;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).dot01 = this.triPlanes.next.dot01;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).dot11 = this.triPlanes.next.dot11;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).invDenom = this.triPlanes.next.invDenom;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).nx = this.triPlanes.next.nx;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).ny = this.triPlanes.next.ny;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).nz = this.triPlanes.next.nz;
      new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).d = this.triPlanes.next.d;
      if (this.triPlanes.next.next != null) {
        // clone@29775
        new h3d.col.TriPlane@5977(this.triPlanes.next.oriented).next = this.triPlanes.next.next.clone();
      }
      new h3d.col.TriPlane@5977(this.triPlanes.oriented).next = new h3d.col.TriPlane@5977(this.triPlanes.next.oriented);
    }
    clone.triPlanes = new h3d.col.TriPlane@5977(this.triPlanes.oriented);
    return clone;
  }

  function transform(_: h3d.MatrixImpl) {
    var t = this.triPlanes;
    while (t != null) {
      // transform@29777
      t.transform(m);
      t = t.next;
    }
  }

  function getPoints(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    var t = this.triPlanes;
    while (t != null) {
      // getPoints@29785
      // concat@60
      ret = ret.concat(t.getPoints());
      t = t.next;
    }
    return ret;
  }

  function getBounds(_: h3d.col.Bounds): h3d.col.Bounds {
    if (bnds == null) {
      bnds = new h3d.col.Bounds@672();
    }
    bnds.xMin = 100000000000000000000;
    bnds.xMax = -100000000000000000000;
    bnds.yMin = 100000000000000000000;
    bnds.yMax = -100000000000000000000;
    bnds.zMin = 100000000000000000000;
    bnds.zMax = -100000000000000000000;
    var t = this.triPlanes;
    while (t != null) {
      bnds.xMin = t.p0x;
      bnds.xMax = t.p0x;
      bnds.yMin = t.p0y;
      bnds.yMax = t.p0y;
      bnds.zMin = t.p0z;
      bnds.zMax = t.p0z;
      bnds.xMin = t.d1x + t.p0x;
      bnds.xMax = t.d1x + t.p0x;
      bnds.yMin = t.d1y + t.p0y;
      bnds.yMax = t.d1y + t.p0y;
      bnds.zMin = t.d1z + t.p0z;
      bnds.zMax = t.d1z + t.p0z;
      bnds.xMin = t.d2x + t.p0x;
      bnds.xMax = t.d2x + t.p0x;
      bnds.yMin = t.d2y + t.p0y;
      bnds.yMax = t.d2y + t.p0y;
      bnds.zMin = t.d2z + t.p0z;
      bnds.zMax = t.d2z + t.p0z;
      t = t.next;
    }
    return bnds;
  }

  function contains(_: h3d.VectorImpl): Bool {
    // isConvex@29790
    if (!this.isConvex()) {
      // thrown@23
      throw thrown("Not implemented for concave polygon")
    }
    var t = this.triPlanes;
    while (t != null) {
      return false;
      t = t.next;
    }
    return true;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var t = this.triPlanes;
    var best = -1;
    while (t != null) {
      if (t.oriented) {
        var d = -1;
      }
      if (t.oriented) {
        d = -1;
      }
      if (1 <= t.dot11 * t.d1x * r.px + r.lx * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0x + t.d1y * r.py + r.ly * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0y + t.d1z * r.pz + r.lz * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0z - t.dot01 * t.d2x * r.px + r.lx * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0x + t.d2y * r.py + r.ly * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0y + t.d2z * r.pz + r.lz * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0z * t.invDenom + t.dot00 * t.d2x * r.px + r.lx * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0x + t.d2y * r.py + r.ly * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0y + t.d2z * r.pz + r.lz * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0z - t.dot01 * t.d1x * r.px + r.lx * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0x + t.d1y * r.py + r.ly * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0y + t.d1z * r.pz + r.lz * t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz - t.p0z * t.invDenom) {
      }
      d = t.d - r.px * t.nx + r.py * t.ny + r.pz * t.nz / r.lx * t.nx + r.ly * t.ny + r.lz * t.nz;
      if (!bestMatch) {
        return d;
      }
      if (0 <= best) {
      }
      best = d;
      t = t.next;
    }
    return best;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    // thrown@23
    throw thrown("Not implemented")
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    // thrown@23
    throw thrown("Not implemented")
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    var t = this.triPlanes;
    var minDistSq = $Math.POSITIVE_INFINITY;
    var closest = null;
    while (t != null) {
      // closestPoint@29782
      var c = t.closestPoint(p);
      var distSq = c.x - p.x * c.x - p.x + c.y - p.y * c.y - p.y + c.z - p.z * c.z - p.z;
      minDistSq = distSq;
      closest = c;
      t = t.next;
    }
    return closest;
  }

  function dimension(): Float {
    // getBounds@29794
    return this.getBounds(null).yMax - this.getBounds(null).yMin;
    return this.getBounds(null).xMax - this.getBounds(null).xMin;
  }

  function makeDebugObj(): h3d.scene.Object {
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    var t = this.triPlanes;
    while (t != null) {
      var p0 = new h3d.VectorImpl@664(t.p0x, t.p0y, t.p0z);
      var d1.x = t.d1x;
      var d1.y = t.d1y;
      var d1.z = t.d1z;
      var d2.x = t.d2x;
      var d2.y = t.d2y;
      var d2.z = t.d2z;
      // push@64
      // push@64
      // push@64
      t = t.next;
    }
    var prim = new h3d.prim.Polygon@1556(points, null);
    prim.<field15>();
    var mesh = new h3d.scene.Mesh@794(prim, null, null);
    if (!this.oriented) {
      // set_culling@3494
    }
    return mesh;
  }
}

class h3d.col.TriPlane extends h3d.col.Collider {
  var next: h3d.col.TriPlane;
  var p0x: Float;
  var p0y: Float;
  var p0z: Float;
  var d1x: Float;
  var d1y: Float;
  var d1z: Float;
  var d2x: Float;
  var d2y: Float;
  var d2z: Float;
  var dot00: Float;
  var dot01: Float;
  var dot11: Float;
  var invDenom: Float;
  var nx: Float;
  var ny: Float;
  var nz: Float;
  var d: Float;
  var oriented: Bool;

  static function __constructor__(o: h3d.col.TriPlane, _: other) {
    o = if (o == null) {
      false;
    } else {
      o;
    };
    this.next = null;
    this.oriented = o;
  }

  function init(p1: h3d.VectorImpl, p2: h3d.VectorImpl, _: h3d.VectorImpl) {
    this.p0x = p0.x;
    this.p0y = p0.y;
    this.p0z = p0.z;
    var _this.x = p1.x - p0.x;
    var _this.y = p1.y - p0.y;
    var _this.z = p1.z - p0.z;
    _this.x = p2.x - p0.x;
    _this.y = p2.y - p0.y;
    _this.z = p2.z - p0.z;
    _this.x = _this.y * _this.z - _this.z * _this.y;
    _this.y = _this.z * _this.x - _this.x * _this.z;
    _this.z = _this.x * _this.y - _this.y * _this.x;
    this.d = _this.x * p0.x + _this.y * p0.y + _this.z * p0.z;
    this.nx = _this.x;
    this.ny = _this.y;
    this.nz = _this.z;
    this.d1x = _this.x;
    this.d1y = _this.y;
    this.d1z = _this.z;
    this.d2x = _this.x;
    this.d2y = _this.y;
    this.d2z = _this.z;
    this.dot00 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    this.dot01 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    this.dot11 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    this.invDenom = 1 / this.dot00 * this.dot11 - this.dot01 * this.dot01;
  }

  function clone(): h3d.col.TriPlane {
    var clone = new h3d.col.TriPlane@5977(this.oriented);
    clone.p0x = this.p0x;
    clone.p0y = this.p0y;
    clone.p0z = this.p0z;
    clone.d1x = this.d1x;
    clone.d1y = this.d1y;
    clone.d1z = this.d1z;
    clone.d2x = this.d2x;
    clone.d2y = this.d2y;
    clone.d2z = this.d2z;
    clone.dot00 = this.dot00;
    clone.dot01 = this.dot01;
    clone.dot11 = this.dot11;
    clone.invDenom = this.invDenom;
    clone.nx = this.nx;
    clone.ny = this.ny;
    clone.nz = this.nz;
    clone.d = this.d;
    if (this.next != null) {
      // clone@29775
      clone.next = this.next.clone();
    }
    return clone;
  }

  function load(_: h3d.col.TriPlane) {
    this.p0x = tp.p0x;
    this.p0y = tp.p0y;
    this.p0z = tp.p0z;
    this.d1x = tp.d1x;
    this.d1y = tp.d1y;
    this.d1z = tp.d1z;
    this.d2x = tp.d2x;
    this.d2y = tp.d2y;
    this.d2z = tp.d2z;
    this.dot00 = tp.dot00;
    this.dot01 = tp.dot01;
    this.dot11 = tp.dot11;
    this.invDenom = tp.invDenom;
    this.nx = tp.nx;
    this.ny = tp.ny;
    this.nz = tp.nz;
    this.d = tp.d;
  }

  function transform(_: h3d.MatrixImpl) {
    var p0.x = this.p0x;
    var p0.y = this.p0y;
    var p0.z = this.p0z;
    var p1.x = this.d1x + this.p0x;
    var p1.y = this.d1y + this.p0y;
    var p1.z = this.d1z + this.p0z;
    var p2.x = this.d2x + this.p0x;
    var p2.y = this.d2y + this.p0y;
    var p2.z = this.d2z + this.p0z;
    p0.x = p0.x * m._11 + p0.y * m._21 + p0.z * m._31 + m._41;
    p0.y = p0.x * m._12 + p0.y * m._22 + p0.z * m._32 + m._42;
    p0.z = p0.x * m._13 + p0.y * m._23 + p0.z * m._33 + m._43;
    p1.x = p1.x * m._11 + p1.y * m._21 + p1.z * m._31 + m._41;
    p1.y = p1.x * m._12 + p1.y * m._22 + p1.z * m._32 + m._42;
    p1.z = p1.x * m._13 + p1.y * m._23 + p1.z * m._33 + m._43;
    p2.x = p2.x * m._11 + p2.y * m._21 + p2.z * m._31 + m._41;
    p2.y = p2.x * m._12 + p2.y * m._22 + p2.z * m._32 + m._42;
    p2.z = p2.x * m._13 + p2.y * m._23 + p2.z * m._33 + m._43;
    this.p0x = p0.x;
    this.p0y = p0.y;
    this.p0z = p0.z;
    this.d = p1.y - p0.y * p2.z - p0.z - p1.z - p0.z * p2.y - p0.y * p0.x + p1.z - p0.z * p2.x - p0.x - p1.x - p0.x * p2.z - p0.z * p0.y + p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x * p0.z;
    this.nx = p1.y - p0.y * p2.z - p0.z - p1.z - p0.z * p2.y - p0.y;
    this.ny = p1.z - p0.z * p2.x - p0.x - p1.x - p0.x * p2.z - p0.z;
    this.nz = p1.x - p0.x * p2.y - p0.y - p1.y - p0.y * p2.x - p0.x;
    this.d1x = p1.x - p0.x;
    this.d1y = p1.y - p0.y;
    this.d1z = p1.z - p0.z;
    this.d2x = p2.x - p0.x;
    this.d2y = p2.y - p0.y;
    this.d2z = p2.z - p0.z;
    this.dot00 = p1.x - p0.x * p1.x - p0.x + p1.y - p0.y * p1.y - p0.y + p1.z - p0.z * p1.z - p0.z;
    this.dot01 = p1.x - p0.x * p2.x - p0.x + p1.y - p0.y * p2.y - p0.y + p1.z - p0.z * p2.z - p0.z;
    this.dot11 = p2.x - p0.x * p2.x - p0.x + p2.y - p0.y * p2.y - p0.y + p2.z - p0.z * p2.z - p0.z;
    this.invDenom = 1 / this.dot00 * this.dot11 - this.dot01 * this.dot01;
  }

  function contains(_: h3d.VectorImpl): Bool {
    return false;
  }

  function side(_: h3d.VectorImpl): Bool {
    return false;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    // thrown@23
    throw thrown("Not implemented")
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    // thrown@23
    throw thrown("Not implemented")
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    var p0.x = this.p0x;
    var p0.y = this.p0y;
    var p0.z = this.p0z;
    var _this.x = p.x - p0.x;
    var _this.y = p.y - p0.y;
    var _this.z = p.z - p0.z;
    _this.x = this.nx;
    _this.y = this.ny;
    _this.z = this.nz;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    var dProj.x = _this.x - _this.x * _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var dProj.y = _this.y - _this.y * _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var dProj.z = _this.z - _this.z * _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    return new h3d.VectorImpl@664(p0.x + dProj.x, p0.y + dProj.y, p0.z + dProj.z);
    _this.x = this.d1x;
    _this.y = this.d1y;
    _this.z = this.d1z;
    _this.x = this.d2x;
    _this.y = this.d2y;
    _this.z = this.d2z;
    var p1.x = this.p0x + _this.x;
    var p1.y = this.p0y + _this.y;
    var p1.z = this.p0z + _this.z;
    var c1 = new h3d.VectorImpl@664(p0.x + _this.x * 1, p0.y + _this.y * 1, p0.z + _this.z * 1);
    var c2 = new h3d.VectorImpl@664(p1.x + _this.x - _this.x * 1, p1.y + _this.y - _this.y * 1, p1.z + _this.z - _this.z * 1);
    var c3 = new h3d.VectorImpl@664(p0.x + _this.x * 1, p0.y + _this.y * 1, p0.z + _this.z * 1);
    var mag1 = p.x - c1.x * p.x - c1.x + p.y - c1.y * p.y - c1.y + p.z - c1.z * p.z - c1.z;
    var mag2 = p.x - c2.x * p.x - c2.x + p.y - c2.y * p.y - c2.y + p.z - c2.z * p.z - c2.z;
    var mag3 = p.x - c3.x * p.x - c3.x + p.y - c3.y * p.y - c3.y + p.z - c3.z * p.z - c3.z;
    var min = mag1;
    var c = c1;
    min = mag2;
    c = c2;
    c = c3;
    return c;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var dr = r.lx * this.nx + r.ly * this.ny + r.lz * this.nz;
    if (this.oriented) {
      return -1;
    }
    var nd = this.d - r.px * this.nx + r.py * this.ny + r.pz * this.nz;
    var k = nd / dr;
    if (this.oriented) {
      return -1;
    }
    var px = r.px + r.lx * k;
    var py = r.py + r.ly * k;
    var pz = r.pz + r.lz * k;
    if (1 <= this.dot11 * this.d1x * px - this.p0x + this.d1y * py - this.p0y + this.d1z * pz - this.p0z - this.dot01 * this.d2x * px - this.p0x + this.d2y * py - this.p0y + this.d2z * pz - this.p0z * this.invDenom + this.dot00 * this.d2x * px - this.p0x + this.d2y * py - this.p0y + this.d2z * pz - this.p0z - this.dot01 * this.d1x * px - this.p0x + this.d1y * py - this.p0y + this.d1z * pz - this.p0z * this.invDenom) {
      return -1;
    }
    return k;
  }

  function isPointInTriangle(y: Float, z: Float, _: Float): Bool {
    var v2.x = x - this.p0x;
    var v2.y = y - this.p0y;
    var v2.z = z - this.p0z;
    var dot02 = this.d1x * v2.x + this.d1y * v2.y + this.d1z * v2.z;
    var dot12 = this.d2x * v2.x + this.d2y * v2.y + this.d2z * v2.z;
    var u = this.dot11 * dot02 - this.dot01 * dot12 * this.invDenom;
    var v = this.dot00 * dot12 - this.dot01 * dot02 * this.invDenom;
    return false;
  }

  function getPoints(): hl.types.ArrayObj {
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = new h3d.VectorImpl@664(this.p0x, this.p0y, this.p0z);
    alloc_array([missing expr], 3)[1] = new h3d.VectorImpl@664(this.d1x + this.p0x, this.d1y + this.p0y, this.d1z + this.p0z);
    alloc_array([missing expr], 3)[2] = new h3d.VectorImpl@664(this.d2x + this.p0x, this.d2y + this.p0y, this.d2z + this.p0z);
    // <none>@334
    return <none>(alloc_array([missing expr], 3));
  }

  function makeDebugObj(): h3d.scene.Object {
    var p0 = new h3d.VectorImpl@664(this.p0x, this.p0y, this.p0z);
    var d1.x = this.d1x;
    var d1.y = this.d1y;
    var d1.z = this.d1z;
    var d2.x = this.d2x;
    var d2.y = this.d2y;
    var d2.z = this.d2z;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = p0;
    alloc_array([missing expr], 3)[1] = new h3d.VectorImpl@664(d1.x + p0.x, d1.y + p0.y, d1.z + p0.z);
    alloc_array([missing expr], 3)[2] = new h3d.VectorImpl@664(d2.x + p0.x, d2.y + p0.y, d2.z + p0.z);
    // <none>@334
    var points = <none>(alloc_array([missing expr], 3));
    var prim = new h3d.prim.Polygon@1556(points, null);
    prim.<field15>();
    return new h3d.scene.Mesh@794(prim, null, null);
  }

  function dimension(): Float {
    // thrown@23
    throw thrown("Not implemented")
  }
}

