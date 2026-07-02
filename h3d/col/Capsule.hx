// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$Capsule extends hl.Class {
  var tmpSphere: h3d.col.Sphere;

  dynamic function __constructor__(b: h3d.VectorImpl, r: h3d.VectorImpl, _: Float) {
    this.a = a;
    this.b = b;
    this.r = r;
  }
}

class h3d.col.Capsule extends h3d.col.Collider {
  var a: h3d.VectorImpl;
  var b: h3d.VectorImpl;
  var r: Float;
  static var tmpSphere: h3d.col.Sphere;

  static function __constructor__(a: h3d.col.Capsule, b: h3d.VectorImpl, r: h3d.VectorImpl, _: Float) {
    this.a = a;
    this.b = b;
    this.r = r;
  }

  function contains(_: h3d.VectorImpl): Bool {
    return false;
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
    var oa = new h3d.VectorImpl@664(ro.x - pa.x, ro.y - pa.y, ro.z - pa.z);
    var baba = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var bard = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var baoa = _this.x * oa.x + _this.y * oa.y + _this.z * oa.z;
    var rdoa = _this.x * oa.x + _this.y * oa.y + _this.z * oa.z;
    var oaoa = oa.x * oa.x + oa.y * oa.y + oa.z * oa.z;
    var a = baba - bard * bard;
    var b = baba * rdoa - baoa * bard;
    var c = baba * oaoa - baoa * baoa - ra * ra * baba;
    var h = b * b - a * c;
    // math_sqrt@15808
    var t = -b - math_sqrt(h) / a;
    var y = baoa + t * bard;
    return t;
    var oc = oa;
    oc = new h3d.VectorImpl@664(ro.x - pb.x, ro.y - pb.y, ro.z - pb.z);
    b = _this.x * oc.x + _this.y * oc.y + _this.z * oc.z;
    c = oc.x * oc.x + oc.y * oc.y + oc.z * oc.z - ra * ra;
    h = b * b - c;
    // math_sqrt@15808
    return -b - math_sqrt(h);
    return -1;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    if (m != null) {
      // thrown@23
      throw thrown("Not implemented")
    }
    // math_sqrt@15808
    h3d.col.$Capsule.tmpSphere.x = this.a.x + this.b.x - this.a.x;
    h3d.col.$Capsule.tmpSphere.y = this.a.y + this.b.y - this.a.y;
    h3d.col.$Capsule.tmpSphere.z = this.a.z + this.b.z - this.a.z;
    h3d.col.$Capsule.tmpSphere.r = math_sqrt(this.a.x - this.b.x * this.a.x - this.b.x + this.a.y - this.b.y * this.a.y - this.b.y + this.a.z - this.b.z * this.a.z - this.b.z) / 2 + this.r;
    if (null != null) {
      // inFrustumMatrix@6543
      return h3d.col.$Capsule.tmpSphere.inFrustumMatrix(f, null);
    }
    // hasSphere@4208
    return f.hasSphere(h3d.col.$Capsule.tmpSphere);
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    // math_sqrt@15808
    h3d.col.$Capsule.tmpSphere.x = this.a.x + this.b.x - this.a.x;
    h3d.col.$Capsule.tmpSphere.y = this.a.y + this.b.y - this.a.y;
    h3d.col.$Capsule.tmpSphere.z = this.a.z + this.b.z - this.a.z;
    h3d.col.$Capsule.tmpSphere.r = math_sqrt(this.a.x - this.b.x * this.a.x - this.b.x + this.a.y - this.b.y * this.a.y - this.b.y + this.a.z - this.b.z * this.a.z - this.b.z) / 2 + this.r;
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
    return "Capsule{" + string(this.a) + "," + string(this.b) + "," + __alloc__(ftos(fmt(this.r), [missing expr]), [missing expr]) + "}";
  }

  function dimension(): Float {
    // math_sqrt@15808
    return math_sqrt(this.b.x - this.a.x * this.b.x - this.a.x + this.b.y - this.a.y * this.b.y - this.a.y + this.b.z - this.a.z * this.b.z - this.a.z) + 2 * this.r;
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
    var prim = new h3d.prim.Sphere@4977(this.r, segW, segH, 0.5);
    prim = new h3d.prim.Sphere@4977(0, 0, dist / 2);
    // addNormals@23884
    prim.addNormals();
    var spherea = new h3d.scene.Mesh@794(prim, null, null);
    var sphereb = spherea.x(null);
    // rotate@3947
    rotate(spherea, 0, $Math.PI / 2, 0, null);
    // addChild@3909
    obj.addChild(spherea);
    // rotate@3947
    rotate(sphereb, 0, -1 * $Math.PI / 2, 0, null);
    // addChild@3909
    obj.addChild(sphereb);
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
    // toString@20034
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

