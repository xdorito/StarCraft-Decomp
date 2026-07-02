// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$ObjectCollider extends hl.Class {
  var TMP_RAY: h3d.col.Ray;
  var TMP_MAT: h3d.MatrixImpl;

  dynamic function __constructor__(collider: h3d.scene.Object, _: h3d.col.Collider) {
    this.obj = obj;
    this.collider = collider;
  }
}

class h3d.col.ObjectCollider extends h3d.col.Collider {
  var obj: h3d.scene.Object;
  var collider: h3d.col.Collider;
  static var TMP_RAY: h3d.col.Ray;
  static var TMP_MAT: h3d.MatrixImpl;

  static function __constructor__(obj: h3d.col.ObjectCollider, collider: h3d.scene.Object, _: h3d.col.Collider) {
    this.obj = obj;
    this.collider = collider;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var tmpRay = h3d.col.$ObjectCollider.TMP_RAY;
    h3d.col.$ObjectCollider.TMP_RAY = null;
    tmpRay.px = r.px;
    tmpRay.py = r.py;
    tmpRay.pz = r.pz;
    tmpRay.lx = r.lx;
    tmpRay.ly = r.ly;
    tmpRay.lz = r.lz;
    // getInvPos@3902
    r.px = r.px * this.obj.getInvPos()._11 + r.py * this.obj.getInvPos()._21 + r.pz * this.obj.getInvPos()._31 + this.obj.getInvPos()._41;
    r.py = r.px * this.obj.getInvPos()._12 + r.py * this.obj.getInvPos()._22 + r.pz * this.obj.getInvPos()._32 + this.obj.getInvPos()._42;
    r.pz = r.px * this.obj.getInvPos()._13 + r.py * this.obj.getInvPos()._23 + r.pz * this.obj.getInvPos()._33 + this.obj.getInvPos()._43;
    r.lx = r.lx * this.obj.getInvPos()._11 + r.ly * this.obj.getInvPos()._21 + r.lz * this.obj.getInvPos()._31;
    r.ly = r.lx * this.obj.getInvPos()._12 + r.ly * this.obj.getInvPos()._22 + r.lz * this.obj.getInvPos()._32;
    r.lz = r.lx * this.obj.getInvPos()._13 + r.ly * this.obj.getInvPos()._23 + r.lz * this.obj.getInvPos()._33;
    // normalize@7425
    r.normalize();
    var hit = this.collider.<field0>(r, bestMatch);
    r.px = tmpRay.px;
    r.py = tmpRay.py;
    r.pz = tmpRay.pz;
    r.lx = tmpRay.lx;
    r.ly = tmpRay.ly;
    r.lz = tmpRay.lz;
    h3d.col.$ObjectCollider.TMP_RAY = tmpRay;
    return hit;
    var pt.x = r.px + hit * r.lx;
    var pt.y = r.py + hit * r.ly;
    var pt.z = r.pz + hit * r.lz;
    pt.x = pt.x * this.obj.absPos._11 + pt.y * this.obj.absPos._21 + pt.z * this.obj.absPos._31 + this.obj.absPos._41;
    pt.y = pt.x * this.obj.absPos._12 + pt.y * this.obj.absPos._22 + pt.z * this.obj.absPos._32 + this.obj.absPos._42;
    pt.z = pt.x * this.obj.absPos._13 + pt.y * this.obj.absPos._23 + pt.z * this.obj.absPos._33 + this.obj.absPos._43;
    r.px = tmpRay.px;
    r.py = tmpRay.py;
    r.pz = tmpRay.pz;
    r.lx = tmpRay.lx;
    r.ly = tmpRay.ly;
    r.lz = tmpRay.lz;
    h3d.col.$ObjectCollider.TMP_RAY = tmpRay;
    // math_sqrt@15808
    return math_sqrt(pt.x - r.px * pt.x - r.px + pt.y - r.py * pt.y - r.py + pt.z - r.pz * pt.z - r.pz);
  }

  function contains(_: h3d.VectorImpl): Bool {
    var ptmp.x = p.x;
    var ptmp.y = p.y;
    var ptmp.z = p.z;
    // getInvPos@3902
    p.x = p.x * this.obj.getInvPos()._11 + p.y * this.obj.getInvPos()._21 + p.z * this.obj.getInvPos()._31 + this.obj.getInvPos()._41;
    p.y = p.x * this.obj.getInvPos()._12 + p.y * this.obj.getInvPos()._22 + p.z * this.obj.getInvPos()._32 + this.obj.getInvPos()._42;
    p.z = p.x * this.obj.getInvPos()._13 + p.y * this.obj.getInvPos()._23 + p.z * this.obj.getInvPos()._33 + this.obj.getInvPos()._43;
    var b = this.collider.<field1>(p);
    p.x = ptmp.x;
    p.y = ptmp.y;
    p.z = ptmp.z;
    return b;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    if (m == null) {
      // getAbsPos@3919
      return this.collider.<field2>(f, this.obj.getAbsPos());
    }
    var mat = h3d.col.$ObjectCollider.TMP_MAT;
    // getAbsPos@3919
    mat._11 = m._11 * this.obj.getAbsPos()._11 + m._12 * this.obj.getAbsPos()._21 + m._13 * this.obj.getAbsPos()._31;
    mat._12 = m._11 * this.obj.getAbsPos()._12 + m._12 * this.obj.getAbsPos()._22 + m._13 * this.obj.getAbsPos()._32;
    mat._13 = m._11 * this.obj.getAbsPos()._13 + m._12 * this.obj.getAbsPos()._23 + m._13 * this.obj.getAbsPos()._33;
    mat._14 = 0;
    mat._21 = m._21 * this.obj.getAbsPos()._11 + m._22 * this.obj.getAbsPos()._21 + m._23 * this.obj.getAbsPos()._31;
    mat._22 = m._21 * this.obj.getAbsPos()._12 + m._22 * this.obj.getAbsPos()._22 + m._23 * this.obj.getAbsPos()._32;
    mat._23 = m._21 * this.obj.getAbsPos()._13 + m._22 * this.obj.getAbsPos()._23 + m._23 * this.obj.getAbsPos()._33;
    mat._24 = 0;
    mat._31 = m._31 * this.obj.getAbsPos()._11 + m._32 * this.obj.getAbsPos()._21 + m._33 * this.obj.getAbsPos()._31;
    mat._32 = m._31 * this.obj.getAbsPos()._12 + m._32 * this.obj.getAbsPos()._22 + m._33 * this.obj.getAbsPos()._32;
    mat._33 = m._31 * this.obj.getAbsPos()._13 + m._32 * this.obj.getAbsPos()._23 + m._33 * this.obj.getAbsPos()._33;
    mat._34 = 0;
    mat._41 = m._41 * this.obj.getAbsPos()._11 + m._42 * this.obj.getAbsPos()._21 + m._43 * this.obj.getAbsPos()._31 + this.obj.getAbsPos()._41;
    mat._42 = m._41 * this.obj.getAbsPos()._12 + m._42 * this.obj.getAbsPos()._22 + m._43 * this.obj.getAbsPos()._32 + this.obj.getAbsPos()._42;
    mat._43 = m._41 * this.obj.getAbsPos()._13 + m._42 * this.obj.getAbsPos()._23 + m._43 * this.obj.getAbsPos()._33 + this.obj.getAbsPos()._43;
    mat._44 = 1;
    return this.collider.<field2>(f, mat);
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    // getInvPos@3902
    var invMat = this.obj.getInvPos();
    var oldX = s.x;
    var oldY = s.y;
    var oldZ = s.z;
    var oldR = s.r;
    var center.x = s.x;
    var center.y = s.y;
    var center.z = s.z;
    center.x = center.x * invMat._11 + center.y * invMat._21 + center.z * invMat._31 + invMat._41;
    center.y = center.x * invMat._12 + center.y * invMat._22 + center.z * invMat._32 + invMat._42;
    center.z = center.x * invMat._13 + center.y * invMat._23 + center.z * invMat._33 + invMat._43;
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(invMat._11 * invMat._11 + invMat._12 * invMat._12 + invMat._13 * invMat._13);
    // math_sqrt@15808
    scale.y = math_sqrt(invMat._21 * invMat._21 + invMat._22 * invMat._22 + invMat._23 * invMat._23);
    // math_sqrt@15808
    scale.z = math_sqrt(invMat._31 * invMat._31 + invMat._32 * invMat._32 + invMat._33 * invMat._33);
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
    // getAbsPos@3919
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(this.obj.getAbsPos()._11 * this.obj.getAbsPos()._11 + this.obj.getAbsPos()._12 * this.obj.getAbsPos()._12 + this.obj.getAbsPos()._13 * this.obj.getAbsPos()._13);
    // math_sqrt@15808
    scale.y = math_sqrt(this.obj.getAbsPos()._21 * this.obj.getAbsPos()._21 + this.obj.getAbsPos()._22 * this.obj.getAbsPos()._22 + this.obj.getAbsPos()._23 * this.obj.getAbsPos()._23);
    // math_sqrt@15808
    scale.z = math_sqrt(this.obj.getAbsPos()._31 * this.obj.getAbsPos()._31 + this.obj.getAbsPos()._32 * this.obj.getAbsPos()._32 + this.obj.getAbsPos()._33 * this.obj.getAbsPos()._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    // max@394
    // max@394
    return this.collider.<field4>() * max(max(scale.x, scale.y), scale.z);
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    // thrown@23
    throw thrown("Not implemented")
  }

  function makeDebugObj(): h3d.scene.Object {
    var ret = this.collider.<field6>();
    if (ret != null) {
      // set_follow@3927
    }
    return ret;
  }
}

