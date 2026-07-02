// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$FPoint extends hl.Class {

  dynamic function __constructor__(y: other, z: other, _: other) {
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
    this.x = x;
    this.y = y;
    this.z = z;
  }
}

class h3d.col.FPoint {
  var x: other;
  var y: other;
  var z: other;

  static function __constructor__(x: h3d.col.FPoint, y: other, z: other, _: other) {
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
    this.x = x;
    this.y = y;
    this.z = z;
  }

  function set(y: other, z: other, _: other) {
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
    this.x = x;
    this.y = y;
    this.z = z;
  }

  function sub(_: h3d.col.FPoint): h3d.col.FPoint {
    return new h3d.col.FPoint@22418(this.x - p.x, this.y - p.y, this.z - p.z);
  }

  function add(_: h3d.col.FPoint): h3d.col.FPoint {
    return new h3d.col.FPoint@22418(this.x + p.x, this.y + p.y, this.z + p.z);
  }

  function cross(_: h3d.col.FPoint): h3d.col.FPoint {
    return new h3d.col.FPoint@22418(this.y * p.z - this.z * p.y, this.z * p.x - this.x * p.z, this.x * p.y - this.y * p.x);
  }

  function dot(_: h3d.col.FPoint): other {
    return this.x * p.x + this.y * p.y + this.z * p.z;
  }

  function distanceSq(_: h3d.col.FPoint): other {
    var dx = v.x - this.x;
    var dy = v.y - this.y;
    var dz = v.z - this.z;
    return dx * dx + dy * dy + dz * dz;
  }

  function lengthSq(): other {
    return this.x * this.x + this.y * this.y + this.z * this.z;
  }

  function normalized(): h3d.col.FPoint {
    var k = this.x * this.x + this.y * this.y + this.z * this.z;
    k = 0;
    // math_sqrt@15808
    k = 1 / math_sqrt(k);
    return new h3d.col.FPoint@22418(this.x * k, this.y * k, this.z * k);
  }

  function scaled(_: Float): h3d.col.FPoint {
    return new h3d.col.FPoint@22418(this.x * v, this.y * v, this.z * v);
  }

  function toString(): <none> {
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "FPoint{" + __alloc__(ftos(fmt(this.x), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.y), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.z), [missing expr]), [missing expr]) + "}";
  }

  function __string(): hl.Bytes {
    // toString@29754
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

