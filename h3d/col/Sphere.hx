// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.Sphere extends h3d.col.Collider {
  var x: Float;
  var y: Float;
  var z: Float;
  var r: Float;

  static function __constructor__(x: h3d.col.Sphere, y: other, z: other, r: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    z = if (z == null) {
      0;
    } else {
      z;
    };
    r = if (r == null) {
      1;
    } else {
      r;
    };
    this.x = x;
    this.y = y;
    this.z = z;
    this.r = r;
  }

  function load(sy: other, sz: other, sr: other, _: other) {
    sx = if (sx == null) {
      0;
    } else {
      sx;
    };
    sy = if (sy == null) {
      0;
    } else {
      sy;
    };
    sz = if (sz == null) {
      0;
    } else {
      sz;
    };
    sr = if (sr == null) {
      0;
    } else {
      sr;
    };
    this.x = sx;
    this.y = sy;
    this.z = sz;
    this.r = sr;
  }

  function getCenter(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  function distance(_: h3d.VectorImpl): Float {
    var d = p.x - this.x * p.x - this.x + p.y - this.y * p.y - this.y + p.z - this.z * p.z - this.z - this.r * this.r;
    // math_sqrt@15808
    return -math_sqrt(-d);
    // math_sqrt@15808
    return math_sqrt(d);
  }

  function distanceSq(_: h3d.VectorImpl): Float {
    var dx = p.x - this.x;
    var dy = p.y - this.y;
    var dz = p.z - this.z;
    return dx * dx + dy * dy + dz * dz - this.r * this.r;
  }

  function contains(_: h3d.VectorImpl): Bool {
    return false;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var mx = r.px - this.x;
    var my = r.py - this.y;
    var mz = r.pz - this.z;
    var b = mx * r.lx + my * r.ly + mz * r.lz;
    var c = mx * mx + my * my + mz * mz - this.r * this.r;
    return -1;
    var d = b * b - c;
    return -1;
    // math_sqrt@15808
    var t = -b - math_sqrt(d);
    return 0;
    return t;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    if (m != null) {
      // inFrustumMatrix@6543
      return this.inFrustumMatrix(f, m);
    }
    // hasSphere@4208
    return f.hasSphere(this);
  }

  function inFrustumMatrix(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    var oldX = this.x;
    var oldY = this.y;
    var oldZ = this.z;
    var oldR = this.r;
    var v.x = this.x;
    var v.y = this.y;
    var v.z = this.z;
    v.x = v.x * m._11 + v.y * m._21 + v.z * m._31 + m._41;
    v.y = v.x * m._12 + v.y * m._22 + v.z * m._32 + m._42;
    v.z = v.x * m._13 + v.y * m._23 + v.z * m._33 + m._43;
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13);
    // math_sqrt@15808
    scale.y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23);
    // math_sqrt@15808
    scale.z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    // max@394
    // max@394
    // math_abs@16696
    this.r = this.r * math_abs(max(max(scale.x, scale.y), scale.z));
    // hasSphere@4208
    var res = f.hasSphere(this);
    this.x = oldX;
    this.y = oldY;
    this.z = oldZ;
    this.r = oldR;
    return res;
  }

  function transform(_: h3d.MatrixImpl) {
    var s.x = 0;
    var s.y = 0;
    var s.z = 0;
    // math_sqrt@15808
    s.x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13);
    // math_sqrt@15808
    s.y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23);
    // math_sqrt@15808
    s.z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33);
    s.x = s.x * -1;
    s.y = s.y * -1;
    s.z = s.z * -1;
    var smax = s.z;
    smax = s.x;
    this.r = this.r * smax;
    var pt.x = this.x;
    var pt.y = this.y;
    var pt.z = this.z;
    pt.x = pt.x * m._11 + pt.y * m._21 + pt.z * m._31 + m._41;
    pt.y = pt.x * m._12 + pt.y * m._22 + pt.z * m._32 + m._42;
    pt.z = pt.x * m._13 + pt.y * m._23 + pt.z * m._33 + m._43;
    this.x = pt.x;
    this.y = pt.y;
    this.z = pt.z;
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    return false;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "Sphere{" + string(new h3d.VectorImpl@664(this.x, this.y, this.z)) + "," + __alloc__(ftos(fmt(this.r), [missing expr]), [missing expr]) + "}";
  }

  function dimension(): Float {
    return this.r;
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    // math_sqrt@15808
    var d.x = p.x - this.x * 1 / math_sqrt(0) * this.r;
    var d.y = p.y - this.y * 1 / math_sqrt(0) * this.r;
    var d.z = p.z - this.z * 1 / math_sqrt(0) * this.r;
    return new h3d.VectorImpl@664(d.x + this.x, d.y + this.y, d.z + this.z);
  }

  function clone(): h3d.col.Sphere {
    var s = new h3d.col.Sphere@953(null, null, null, null);
    return s;
  }

  function makeDebugObj(): h3d.scene.Object {
    var prim = defaultUnitSphere();
    var mesh = new h3d.scene.Mesh@794(prim, null, null);
    if (mesh.scaleX != mesh.scaleX * this.r) {
      if (true) {
        mesh.flags = mesh.flags || 1;
      } else {
        mesh.flags = mesh.flags && 1 ^ -1;
      }
      if (true) {
        if (mesh.flags && 131072 != 0) {
          mesh.flags = mesh.flags || 262144;
        }
      }
    }
    mesh.scaleX = mesh.scaleX * this.r;
    if (mesh.scaleY != mesh.scaleY * this.r) {
      if (true) {
        mesh.flags = mesh.flags || 1;
      } else {
        mesh.flags = mesh.flags && 1 ^ -1;
      }
      if (true) {
        if (mesh.flags && 131072 != 0) {
          mesh.flags = mesh.flags || 262144;
        }
      }
    }
    mesh.scaleY = mesh.scaleY * this.r;
    if (mesh.scaleZ != mesh.scaleZ * this.r) {
      if (true) {
        mesh.flags = mesh.flags || 1;
      } else {
        mesh.flags = mesh.flags && 1 ^ -1;
      }
      if (true) {
        if (mesh.flags && 131072 != 0) {
          mesh.flags = mesh.flags || 262144;
        }
      }
    }
    mesh.scaleZ = mesh.scaleZ * this.r;
    if (true) {
      mesh.flags = mesh.flags || 1;
    } else {
      mesh.flags = mesh.flags && 1 ^ -1;
    }
    if (true) {
      if (mesh.flags && 131072 != 0) {
        mesh.flags = mesh.flags || 262144;
      }
    }
    if (mesh.x != this.x) {
      if (true) {
        mesh.flags = mesh.flags || 1;
      } else {
        mesh.flags = mesh.flags && 1 ^ -1;
      }
      if (true) {
        if (mesh.flags && 131072 != 0) {
          mesh.flags = mesh.flags || 262144;
        }
      }
    }
    mesh.x = this.x;
    if (mesh.y != this.y) {
      if (true) {
        mesh.flags = mesh.flags || 1;
      } else {
        mesh.flags = mesh.flags && 1 ^ -1;
      }
      if (true) {
        if (mesh.flags && 131072 != 0) {
          mesh.flags = mesh.flags || 262144;
        }
      }
    }
    mesh.y = this.y;
    if (mesh.z != this.z) {
      if (true) {
        mesh.flags = mesh.flags || 1;
      } else {
        mesh.flags = mesh.flags && 1 ^ -1;
      }
      if (true) {
        if (mesh.flags && 131072 != 0) {
          mesh.flags = mesh.flags || 262144;
        }
      }
    }
    mesh.z = this.z;
    return mesh;
  }

  function __string(): hl.Bytes {
    // toString@6546
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h3d.col.$Sphere extends hl.Class {

  dynamic function __constructor__(y: other, z: other, r: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    z = if (z == null) {
      0;
    } else {
      z;
    };
    r = if (r == null) {
      1;
    } else {
      r;
    };
    this.x = x;
    this.y = y;
    this.z = z;
    this.r = r;
  }
}

