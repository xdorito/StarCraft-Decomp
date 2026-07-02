// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$TransformCollider extends hl.Class {
  var TMP_RAY: h3d.col.Ray;
  var TMP_MAT: h3d.MatrixImpl;

  dynamic function make(col: h3d.col.Collider): h3d.col.Collider {
    // isIdentityEpsilon@4149
    if (mat.isIdentityEpsilon(0.0000000001)) {
      return col;
    }
    return new h3d.col.TransformCollider@20552(mat, col);
  }

  dynamic function __constructor__(collider: h3d.MatrixImpl, _: h3d.col.Collider) {
    this.invMat = new h3d.MatrixImpl@649();
    // set_mat@28192
    this.collider = collider;
  }
}

class h3d.col.TransformCollider extends h3d.col.Collider {
  var collider: h3d.col.Collider;
  var mat: h3d.MatrixImpl;
  var invMat: h3d.MatrixImpl;
  static var TMP_RAY: h3d.col.Ray;
  static var TMP_MAT: h3d.MatrixImpl;

  static function make(mat: h3d.MatrixImpl, col: h3d.col.Collider): h3d.col.Collider {
    // isIdentityEpsilon@4149
    if (mat.isIdentityEpsilon(0.0000000001)) {
      return col;
    }
    return new h3d.col.TransformCollider@20552(mat, col);
  }

  static function __constructor__(mat: h3d.col.TransformCollider, collider: h3d.MatrixImpl, _: h3d.col.Collider) {
    this.invMat = new h3d.MatrixImpl@649();
    // set_mat@28192
    this.collider = collider;
  }

  function set_mat(_: h3d.MatrixImpl): h3d.MatrixImpl {
    this.mat = m;
    // initInverse@4176
    this.invMat.initInverse(m);
    return m;
  }

  function transform(_: h3d.MatrixImpl): h3d.col.TransformCollider {
    var mt = new h3d.MatrixImpl@649();
    // multiply3x4@4168
    mt.multiply3x4(m, this.mat);
    return new h3d.col.TransformCollider@20552(mt, this.collider);
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var tmpRay = h3d.col.$TransformCollider.TMP_RAY;
    h3d.col.$TransformCollider.TMP_RAY = null;
    tmpRay.px = r.px;
    tmpRay.py = r.py;
    tmpRay.pz = r.pz;
    tmpRay.lx = r.lx;
    tmpRay.ly = r.ly;
    tmpRay.lz = r.lz;
    r.px = r.px * this.invMat._11 + r.py * this.invMat._21 + r.pz * this.invMat._31 + this.invMat._41;
    r.py = r.px * this.invMat._12 + r.py * this.invMat._22 + r.pz * this.invMat._32 + this.invMat._42;
    r.pz = r.px * this.invMat._13 + r.py * this.invMat._23 + r.pz * this.invMat._33 + this.invMat._43;
    r.lx = r.lx * this.invMat._11 + r.ly * this.invMat._21 + r.lz * this.invMat._31;
    r.ly = r.lx * this.invMat._12 + r.ly * this.invMat._22 + r.lz * this.invMat._32;
    r.lz = r.lx * this.invMat._13 + r.ly * this.invMat._23 + r.lz * this.invMat._33;
    // normalize@7425
    r.normalize();
    var hit = this.collider.<field0>(r, bestMatch);
    r.px = tmpRay.px;
    r.py = tmpRay.py;
    r.pz = tmpRay.pz;
    r.lx = tmpRay.lx;
    r.ly = tmpRay.ly;
    r.lz = tmpRay.lz;
    h3d.col.$TransformCollider.TMP_RAY = tmpRay;
    return hit;
    var pt.x = r.px + hit * r.lx;
    var pt.y = r.py + hit * r.ly;
    var pt.z = r.pz + hit * r.lz;
    pt.x = pt.x * this.mat._11 + pt.y * this.mat._21 + pt.z * this.mat._31 + this.mat._41;
    pt.y = pt.x * this.mat._12 + pt.y * this.mat._22 + pt.z * this.mat._32 + this.mat._42;
    pt.z = pt.x * this.mat._13 + pt.y * this.mat._23 + pt.z * this.mat._33 + this.mat._43;
    r.px = tmpRay.px;
    r.py = tmpRay.py;
    r.pz = tmpRay.pz;
    r.lx = tmpRay.lx;
    r.ly = tmpRay.ly;
    r.lz = tmpRay.lz;
    h3d.col.$TransformCollider.TMP_RAY = tmpRay;
    // math_sqrt@15808
    return math_sqrt(pt.x - r.px * pt.x - r.px + pt.y - r.py * pt.y - r.py + pt.z - r.pz * pt.z - r.pz);
  }

  function contains(_: h3d.VectorImpl): Bool {
    var ptmp.x = p.x;
    var ptmp.y = p.y;
    var ptmp.z = p.z;
    p.x = p.x * this.invMat._11 + p.y * this.invMat._21 + p.z * this.invMat._31 + this.invMat._41;
    p.y = p.x * this.invMat._12 + p.y * this.invMat._22 + p.z * this.invMat._32 + this.invMat._42;
    p.z = p.x * this.invMat._13 + p.y * this.invMat._23 + p.z * this.invMat._33 + this.invMat._43;
    var b = this.collider.<field1>(p);
    p.x = ptmp.x;
    p.y = ptmp.y;
    p.z = ptmp.z;
    return b;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    if (m == null) {
      return this.collider.<field2>(f, this.mat);
    }
    var mat = h3d.col.$TransformCollider.TMP_MAT;
    mat._11 = m._11 * this.mat._11 + m._12 * this.mat._21 + m._13 * this.mat._31;
    mat._12 = m._11 * this.mat._12 + m._12 * this.mat._22 + m._13 * this.mat._32;
    mat._13 = m._11 * this.mat._13 + m._12 * this.mat._23 + m._13 * this.mat._33;
    mat._14 = 0;
    mat._21 = m._21 * this.mat._11 + m._22 * this.mat._21 + m._23 * this.mat._31;
    mat._22 = m._21 * this.mat._12 + m._22 * this.mat._22 + m._23 * this.mat._32;
    mat._23 = m._21 * this.mat._13 + m._22 * this.mat._23 + m._23 * this.mat._33;
    mat._24 = 0;
    mat._31 = m._31 * this.mat._11 + m._32 * this.mat._21 + m._33 * this.mat._31;
    mat._32 = m._31 * this.mat._12 + m._32 * this.mat._22 + m._33 * this.mat._32;
    mat._33 = m._31 * this.mat._13 + m._32 * this.mat._23 + m._33 * this.mat._33;
    mat._34 = 0;
    mat._41 = m._41 * this.mat._11 + m._42 * this.mat._21 + m._43 * this.mat._31 + this.mat._41;
    mat._42 = m._41 * this.mat._12 + m._42 * this.mat._22 + m._43 * this.mat._32 + this.mat._42;
    mat._43 = m._41 * this.mat._13 + m._42 * this.mat._23 + m._43 * this.mat._33 + this.mat._43;
    mat._44 = 1;
    return this.collider.<field2>(f, mat);
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    var oldX = s.x;
    var oldY = s.y;
    var oldZ = s.z;
    var oldR = s.r;
    var center.x = s.x;
    var center.y = s.y;
    var center.z = s.z;
    center.x = center.x * this.invMat._11 + center.y * this.invMat._21 + center.z * this.invMat._31 + this.invMat._41;
    center.y = center.x * this.invMat._12 + center.y * this.invMat._22 + center.z * this.invMat._32 + this.invMat._42;
    center.z = center.x * this.invMat._13 + center.y * this.invMat._23 + center.z * this.invMat._33 + this.invMat._43;
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(this.invMat._11 * this.invMat._11 + this.invMat._12 * this.invMat._12 + this.invMat._13 * this.invMat._13);
    // math_sqrt@15808
    scale.y = math_sqrt(this.invMat._21 * this.invMat._21 + this.invMat._22 * this.invMat._22 + this.invMat._23 * this.invMat._23);
    // math_sqrt@15808
    scale.z = math_sqrt(this.invMat._31 * this.invMat._31 + this.invMat._32 * this.invMat._32 + this.invMat._33 * this.invMat._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    s.x = center.x;
    s.y = center.y;
    s.z = center.z;
    // max@394
    // max@394
    s.r = s.r * max(max(scale.x, scale.y), scale.z);
    var res = this.collider.<field3>(s);
    s.x = oldX;
    s.y = oldY;
    s.z = oldZ;
    s.r = oldR;
    return res;
  }

  function dimension(): Float {
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(this.mat._11 * this.mat._11 + this.mat._12 * this.mat._12 + this.mat._13 * this.mat._13);
    // math_sqrt@15808
    scale.y = math_sqrt(this.mat._21 * this.mat._21 + this.mat._22 * this.mat._22 + this.mat._23 * this.mat._23);
    // math_sqrt@15808
    scale.z = math_sqrt(this.mat._31 * this.mat._31 + this.mat._32 * this.mat._32 + this.mat._33 * this.mat._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    // max@394
    // max@394
    var scaleMax = max(scale.x, max(scale.y, scale.z));
    return this.collider.<field4>() * scaleMax;
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    var localp = new h3d.VectorImpl@664(p.x, p.y, p.z);
    localp.x = localp.x * this.invMat._11 + localp.y * this.invMat._21 + localp.z * this.invMat._31 + this.invMat._41;
    localp.y = localp.x * this.invMat._12 + localp.y * this.invMat._22 + localp.z * this.invMat._32 + this.invMat._42;
    localp.z = localp.x * this.invMat._13 + localp.y * this.invMat._23 + localp.z * this.invMat._33 + this.invMat._43;
    var c = this.collider.<field5>(localp);
    c.x = c.x * this.mat._11 + c.y * this.mat._21 + c.z * this.mat._31 + this.mat._41;
    c.y = c.x * this.mat._12 + c.y * this.mat._22 + c.z * this.mat._32 + this.mat._42;
    c.z = c.x * this.mat._13 + c.y * this.mat._23 + c.z * this.mat._33 + this.mat._43;
    return c;
  }

  function makeDebugObj(): h3d.scene.Object {
    var obj = this.collider.<field6>();
    obj.defaultTransform = this.mat;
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
    return obj;
  }
}

