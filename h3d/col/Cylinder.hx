// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$Cylinder extends hl.Class {
  var tmpSphere: h3d.col.Sphere;

  dynamic function __constructor__(b: h3d.VectorImpl, r: h3d.VectorImpl, _: Float) {
    this.a = a;
    this.b = b;
    this.r = r;
  }
}

class h3d.col.Cylinder extends h3d.col.Collider {
  var a: h3d.VectorImpl;
  var b: h3d.VectorImpl;
  var r: Float;
  static var tmpSphere: h3d.col.Sphere;

  static function __constructor__(a: h3d.col.Cylinder, b: h3d.VectorImpl, r: h3d.VectorImpl, _: Float) {
    this.a = a;
    this.b = b;
    this.r = r;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var ro.x = r.px;
    var ro.y = r.py;
    var ro.z = r.pz;
    var _this.x = r.lx;
    var _this.y = r.ly;
    var _this.z = r.lz;
    var ra = this.r;
    var pa = this.a;
    var pb = this.b;
    _this.x = pb.x - pa.x;
    _this.y = pb.y - pa.y;
    _this.z = pb.z - pa.z;
    _this.x = ro.x - pa.x;
    _this.y = ro.y - pa.y;
    _this.z = ro.z - pa.z;
    var baba = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var bard = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var baoa = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var rdoa = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var oaoa = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var a = baba - bard * bard;
    var b = baba * rdoa - baoa * bard;
    var c = baba * oaoa - baoa * baoa - ra * ra * baba;
    var h = b * b - a * c;
    // math_sqrt@15808
    var hs = math_sqrt(h);
    var t = -b - hs / a;
    var y = baoa + t * bard;
    return t;
    t = baba - baoa / bard;
    return t;
    return -1;
  }

  function contains(_: h3d.VectorImpl): Bool {
    var t = p.x - this.a.x * this.b.x - this.a.x + p.y - this.a.y * this.b.y - this.a.y + p.z - this.a.z * this.b.z - this.a.z / this.b.x - this.a.x * this.b.x - this.a.x + this.b.y - this.a.y * this.b.y - this.a.y + this.b.z - this.a.z * this.b.z - this.a.z;
    if (0 <= t) {
    }
    return false;
    return false;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    if (m != null) {
      // thrown@23
      throw thrown("Not implemented")
    }
    // math_sqrt@15808
    // math_sqrt@15808
    h3d.col.$Cylinder.tmpSphere.x = this.a.x + this.b.x - this.a.x;
    h3d.col.$Cylinder.tmpSphere.y = this.a.y + this.b.y - this.a.y;
    h3d.col.$Cylinder.tmpSphere.z = this.a.z + this.b.z - this.a.z;
    h3d.col.$Cylinder.tmpSphere.r = 2 * math_sqrt(math_sqrt(this.b.x - this.a.x * this.b.x - this.a.x + this.b.y - this.a.y * this.b.y - this.a.y + this.b.z - this.a.z * this.b.z - this.a.z) * 0.5 * math_sqrt(this.b.x - this.a.x * this.b.x - this.a.x + this.b.y - this.a.y * this.b.y - this.a.y + this.b.z - this.a.z * this.b.z - this.a.z) * 0.5 + this.r * this.r) * 0.5;
    if (null != null) {
      // inFrustumMatrix@6543
      return h3d.col.$Cylinder.tmpSphere.inFrustumMatrix(f, null);
    }
    // hasSphere@4208
    return f.hasSphere(h3d.col.$Cylinder.tmpSphere);
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    // math_sqrt@15808
    // math_sqrt@15808
    h3d.col.$Cylinder.tmpSphere.x = this.a.x + this.b.x - this.a.x;
    h3d.col.$Cylinder.tmpSphere.y = this.a.y + this.b.y - this.a.y;
    h3d.col.$Cylinder.tmpSphere.z = this.a.z + this.b.z - this.a.z;
    h3d.col.$Cylinder.tmpSphere.r = 2 * math_sqrt(math_sqrt(this.b.x - this.a.x * this.b.x - this.a.x + this.b.y - this.a.y * this.b.y - this.a.y + this.b.z - this.a.z * this.b.z - this.a.z) * 0.5 * math_sqrt(this.b.x - this.a.x * this.b.x - this.a.x + this.b.y - this.a.y * this.b.y - this.a.y + this.b.z - this.a.z * this.b.z - this.a.z) * 0.5 + this.r * this.r) * 0.5;
    return false;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "Cylinder{" + string(this.a) + "," + string(this.b) + "," + __alloc__(ftos(fmt(this.r), [missing expr]), [missing expr]) + "}";
  }

  function dimension(): Float {
    // math_sqrt@15808
    var h2 = math_sqrt(this.b.x - this.a.x * this.b.x - this.a.x + this.b.y - this.a.y * this.b.y - this.a.y + this.b.z - this.a.z * this.b.z - this.a.z) * 0.5;
    // math_sqrt@15808
    return 2 * math_sqrt(h2 * h2 + this.r * this.r);
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    // thrown@23
    throw thrown("not implemented")
  }

  function makeDebugObj(): h3d.scene.Object {
    var obj = new h3d.scene.Object@653(null);
    var segW = 12;
    var segH = 6;
    var dir.x = this.a.x - this.b.x;
    var dir.y = this.a.y - this.b.y;
    var dir.z = this.a.z - this.b.z;
    var full.x = this.a.x + this.b.x;
    var full.y = this.a.y + this.b.y;
    var full.z = this.a.z + this.b.z;
    // math_sqrt@15808
    var dist = math_sqrt(this.b.x - this.a.x * this.b.x - this.a.x + this.b.y - this.a.y * this.b.y - this.a.y + this.b.z - this.a.z * this.b.z - this.a.z);
    var midPoint.x = full.x / 2;
    var midPoint.y = full.y / 2;
    var midPoint.z = full.z / 2;
    var prim = new h3d.prim.Disc@5970(this.r, segW, null, null);
    prim = new h3d.prim.Disc@5970(0, 0, dist / 2);
    // addNormals@9345
    prim.addNormals();
    var disca = new h3d.scene.Mesh@794(prim, null, null);
    var discb = disca.x(null);
    // rotate@3947
    rotate(disca, 0, $Math.PI / 2, 0, null);
    // addChild@3909
    obj.addChild(disca);
    // rotate@3947
    rotate(discb, 0, -1 * $Math.PI / 2, 0, null);
    // addChild@3909
    obj.addChild(discb);
    var cyl = new h3d.prim.Cylinder@5966(reg29, this.r, dist, true);
    cyl = new h3d.prim.Cylinder@5966();
    var cylMesh = new h3d.scene.Mesh@794(cyl, null, null);
    // rotate@3947
    rotate(cylMesh, 0, $Math.PI / 2, 0, null);
    // addChild@3909
    obj.addChild(cylMesh);
    // setDirection@3950
    obj.setDirection(new h3d.VectorImpl@664(dir.x, dir.y, dir.z), null);
    if (obj.x != midPoint.x) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.x = midPoint.x;
    if (obj.y != midPoint.y) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.y = midPoint.y;
    if (obj.z != midPoint.z) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.z = midPoint.z;
    return obj;
  }

  function __string(): hl.Bytes {
    // toString@29736
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

