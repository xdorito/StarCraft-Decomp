// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.PhysicalUtils {

  static function toPhysicalMatrix(matrix: h3d.MatrixImpl, origin: h3d.VectorImpl): other {
    var m = new shiro.physics.math.MatImpl@1994();
    m._11 = matrix._11;
    m._12 = matrix._12;
    m._13 = matrix._13;
    m._14 = matrix._14;
    m._21 = matrix._21;
    m._22 = matrix._22;
    m._23 = matrix._23;
    m._24 = matrix._24;
    m._31 = matrix._31;
    m._32 = matrix._32;
    m._33 = matrix._33;
    m._34 = matrix._34;
    if (origin != null) {
      m._41 = matrix._41 - origin.x;
      m._42 = matrix._42 - origin.y;
      m._43 = matrix._43 - origin.z;
    } else {
      m._41 = matrix._41;
      m._42 = matrix._42;
      m._43 = matrix._43;
    }
    m._44 = matrix._44;
    return m;
  }

  static function toPhysicalRay(ray: h3d.col.Ray, origin: h3d.VectorImpl): other {
    var r = new shiro.physics.collision.Ray@1899();
    if (origin != null) {
      r.origin.x = ray.px - origin.x;
      r.origin.y = ray.py - origin.y;
      r.origin.z = ray.pz - origin.z;
    } else {
      r.origin.x = ray.px;
      r.origin.y = ray.py;
      r.origin.z = ray.pz;
    }
    r.direction.x = ray.lx;
    r.direction.y = ray.ly;
    r.direction.z = ray.lz;
    return r;
  }

  static function toPhysicalVector(vector: h3d.VectorImpl, origin: h3d.VectorImpl): other {
    var v = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    if (origin != null) {
      v.x = vector.x - origin.x;
      v.y = vector.y - origin.y;
      v.z = vector.z - origin.z;
    } else {
      v.x = vector.x;
      v.y = vector.y;
      v.z = vector.z;
    }
    return v;
  }

  static function toHeapsMatrix(matrix: other, origin: h3d.VectorImpl): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    m._11 = matrix._11;
    m._12 = matrix._12;
    m._13 = matrix._13;
    m._14 = matrix._14;
    m._21 = matrix._21;
    m._22 = matrix._22;
    m._23 = matrix._23;
    m._24 = matrix._24;
    m._31 = matrix._31;
    m._32 = matrix._32;
    m._33 = matrix._33;
    m._34 = matrix._34;
    m._41 = matrix._41;
    m._42 = matrix._42;
    m._43 = matrix._43;
    m._44 = matrix._44;
    if (origin != null) {
      m._41 = m._41 + origin.x;
      m._42 = m._42 + origin.y;
      m._43 = m._43 + origin.z;
    }
    return m;
  }

  static function toPhysicalQuat(quat: h3d.Quat): other {
    var q = new shiro.physics.math.Quat@1885(null, null, null, null);
    return q;
  }

  static function toHeapsQuat(quat: other): h3d.Quat {
    var q = new h3d.Quat@656(null, null, null, null);
    return q;
  }

  static function toHeapsRay(ray: other, origin: h3d.VectorImpl): h3d.col.Ray {
    var r = new h3d.col.Ray@1406();
    r.px = ray.origin.x;
    r.py = ray.origin.y;
    r.pz = ray.origin.z;
    r.lx = ray.direction.x;
    r.ly = ray.direction.y;
    r.lz = ray.direction.z;
    if (origin != null) {
      r.px = r.px + origin.x;
      r.py = r.py + origin.y;
      r.pz = r.pz + origin.z;
    }
    return r;
  }

  static function initPhysicalRay(pos: h3d.VectorImpl, dir: h3d.VectorImpl, origin: h3d.VectorImpl): other {
    var r = new shiro.physics.collision.Ray@1899();
    if (origin != null) {
      r.origin.x = pos.x - origin.x;
      r.origin.y = pos.y - origin.y;
      r.origin.z = pos.z - origin.z;
    } else {
      r.origin.x = pos.x;
      r.origin.y = pos.y;
      r.origin.z = pos.z;
    }
    r.direction.x = dir.x;
    r.direction.y = dir.y;
    r.direction.z = dir.z;
    return r;
  }

  static function toHeapsVector(vector: other, origin: h3d.VectorImpl): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(0, 0, 0);
    v.x = vector.x;
    v.y = vector.y;
    v.z = vector.z;
    if (origin != null) {
      v.x = v.x + origin.x;
      v.y = v.y + origin.y;
      v.z = v.z + origin.z;
    }
    return v;
  }
}

