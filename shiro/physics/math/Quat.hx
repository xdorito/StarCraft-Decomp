// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math.$Quat extends hl.Class {

  dynamic function identityNeg(): other {
    return new shiro.physics.math.Quat@1885(0, 0, 0, -1);
  }

  dynamic function fromTo(to: other): other {
    // math_sqrt@15808
    var len = math_sqrt(from.x * from.x + from.y * from.y + from.z * from.z * to.x * to.x + to.y * to.y + to.z * to.z);
    var w = len + from.x * to.x + from.y * to.y + from.z * to.z;
    var q = new shiro.physics.math.Quat@1885(null, null, null, null);
    if (w == 0) {
      if (len == 0) {
      } else {
        var per.x = 0;
        var per.y = 0;
        var per.z = 0;
        per.x = from.z * 1 / from.x * from.x + from.z * from.z;
        per.y = 0 * 1 / from.x * from.x + from.z * from.z;
        per.z = -from.x * 1 / from.x * from.x + from.z * from.z;
        per.x = 0 * from.y * from.y + from.z * from.z;
        per.y = from.z * from.y * from.y + from.z * from.z;
        per.z = -from.y * from.y * from.y + from.z * from.z;
      }
    } else {
      var v.x = from.y * to.z - from.z * to.y;
      var v.y = from.z * to.x - from.x * to.z;
      var v.z = from.x * to.y - from.y * to.x;
    }
    return q;
  }

  dynamic function fromHeaps(): other {
    return new shiro.physics.math.Quat@1885(v.x, v.y, v.z, v.w);
  }

  dynamic function __constructor__(y: other, z: other, w: other, _: other) {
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
    w = if (w == null) {
      0;
    } else {
      w;
    };
    this.value = new shiro.physics.math.Vec4Impl@1949(x, y, z, w);
  }

  dynamic function identity(): other {
    return new shiro.physics.math.Quat@1885(0, 0, 0, 1);
  }
}

class shiro.physics.math.Quat {
  var value: other;

  static function identityNeg(): other {
    return new shiro.physics.math.Quat@1885(0, 0, 0, -1);
  }

  static function fromTo(from: other, to: other): other {
    // math_sqrt@15808
    var len = math_sqrt(from.x * from.x + from.y * from.y + from.z * from.z * to.x * to.x + to.y * to.y + to.z * to.z);
    var w = len + from.x * to.x + from.y * to.y + from.z * to.z;
    var q = new shiro.physics.math.Quat@1885(null, null, null, null);
    if (w == 0) {
      if (len == 0) {
      } else {
        var per.x = 0;
        var per.y = 0;
        var per.z = 0;
        per.x = from.z * 1 / from.x * from.x + from.z * from.z;
        per.y = 0 * 1 / from.x * from.x + from.z * from.z;
        per.z = -from.x * 1 / from.x * from.x + from.z * from.z;
        per.x = 0 * from.y * from.y + from.z * from.z;
        per.y = from.z * from.y * from.y + from.z * from.z;
        per.z = -from.y * from.y * from.y + from.z * from.z;
      }
    } else {
      var v.x = from.y * to.z - from.z * to.y;
      var v.y = from.z * to.x - from.x * to.z;
      var v.z = from.x * to.y - from.y * to.x;
    }
    return q;
  }

  static function fromHeaps(v: h3d.Quat): other {
    return new shiro.physics.math.Quat@1885(v.x, v.y, v.z, v.w);
  }

  static function __constructor__(x: other, y: other, z: other, w: other, _: other) {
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
    w = if (w == null) {
      0;
    } else {
      w;
    };
    this.value = new shiro.physics.math.Vec4Impl@1949(x, y, z, w);
  }

  static function identity(): other {
    return new shiro.physics.math.Quat@1885(0, 0, 0, 1);
  }

  function get_x(): Float {
    return this.value.x;
  }

  function set_x(_: Float): Float {
    this.value.x = v;
    return v;
  }

  function get_y(): Float {
    return this.value.y;
  }

  function set_y(_: Float): Float {
    this.value.y = v;
    return v;
  }

  function get_z(): Float {
    return this.value.z;
  }

  function set_z(_: Float): Float {
    this.value.z = v;
    return v;
  }

  function get_w(): Float {
    return this.value.w;
  }

  function set_w(_: Float): Float {
    this.value.w = v;
    return v;
  }

  function load(_: other) {
    this.value.x = v.value.x;
    this.value.y = v.value.y;
    this.value.z = v.value.z;
    this.value.w = v.value.w;
  }

  function set(y: Float, z: Float, w: Float, _: Float) {
    this.value.x = x;
    this.value.y = y;
    this.value.z = z;
    this.value.w = w;
  }

  function toMatrix(): other {
    var m = new shiro.physics.math.MatImpl@1994();
    m._11 = 1 - this.value.y + this.value.y * this.value.y - this.value.z + this.value.z * this.value.z;
    m._12 = this.value.x + this.value.x * this.value.y + this.value.z + this.value.z * this.value.w;
    m._13 = this.value.x + this.value.x * this.value.z - this.value.y + this.value.y * this.value.w;
    m._14 = 0;
    m._21 = this.value.x + this.value.x * this.value.y - this.value.z + this.value.z * this.value.w;
    m._22 = 1 - this.value.z + this.value.z * this.value.z - this.value.x + this.value.x * this.value.x;
    m._23 = this.value.y + this.value.y * this.value.z + this.value.x + this.value.x * this.value.w;
    m._24 = 0;
    m._31 = this.value.x + this.value.x * this.value.z + this.value.y + this.value.y * this.value.w;
    m._32 = this.value.y + this.value.y * this.value.z - this.value.x + this.value.x * this.value.w;
    m._33 = 1 - this.value.x + this.value.x * this.value.x - this.value.y + this.value.y * this.value.y;
    m._34 = 0;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    return m;
  }

  function normalize() {
    var lenSq = this.value.x * this.value.x + this.value.y * this.value.y + this.value.z * this.value.z + this.value.w * this.value.w;
    this.value.z = 0;
    this.value.y = 0;
    this.value.x = 0;
    this.value.w = 1;
    // math_sqrt@15808
    var m = 1 / math_sqrt(lenSq);
    this.value.x = this.value.x * m;
    this.value.y = this.value.y * m;
    this.value.z = this.value.z * m;
    this.value.w = this.value.w * m;
  }

  function initRotation(ay: Float, az: Float, _: Float) {
    // math_sin@16701
    var sinX = math_sin(ax * 0.5);
    // math_cos@16700
    var cosX = math_cos(ax * 0.5);
    // math_sin@16701
    var sinY = math_sin(ay * 0.5);
    // math_cos@16700
    var cosY = math_cos(ay * 0.5);
    // math_sin@16701
    var sinZ = math_sin(az * 0.5);
    // math_cos@16700
    var cosZ = math_cos(az * 0.5);
    var cosYZ = cosY * cosZ;
    var sinYZ = sinY * sinZ;
    this.value.x = sinX * cosYZ - cosX * sinYZ;
    this.value.y = cosX * sinY * cosZ + sinX * cosY * sinZ;
    this.value.z = cosX * cosY * sinZ - sinX * sinY * cosZ;
    this.value.w = cosX * cosYZ + sinX * sinYZ;
  }

  function getEulerAngles(): other {
    var y2 = this.value.y * this.value.y;
    var t0 = 2 * this.value.w * this.value.x + this.value.y * this.value.z;
    var t1 = 1 - 2 * this.value.x * this.value.x + y2;
    var t2 = 2 * this.value.w * this.value.y - this.value.z * this.value.x;
    t2 = 1;
    t2 = -1;
    var t3 = 2 * this.value.w * this.value.z + this.value.x * this.value.y;
    var t4 = 1 - 2 * y2 + this.value.z * this.value.z;
    return new shiro.physics.math.Vec3Impl@1637(2 * y2 + this.value.z * this.value.z, y2 + this.value.z * this.value.z, this.value.z * this.value.z);
  }

  function toString(): <none> {
    // toString@11873
    return this.value.toString();
  }

  function isClose(maxDistSq: other, _: other): Bool {
    maxDistSq = if (maxDistSq == null) {
      0.000000000001;
    } else {
      maxDistSq;
    };
    return false;
  }

  function toHeaps(): h3d.Quat {
    return new h3d.Quat@656(this.value.x, this.value.y, this.value.z, this.value.w);
  }

  function __string(): hl.Bytes {
    // toString@11853
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

