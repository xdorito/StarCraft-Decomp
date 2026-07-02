// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$IPoint extends hl.Class {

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

class h3d.col.IPoint {
  var x: Int;
  var y: Int;
  var z: Int;

  static function __constructor__(x: h3d.col.IPoint, y: other, z: other, _: other) {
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

  function toString(): <none> {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "IPoint{" + this.x + "," + this.y + "," + this.z + "}";
  }

  function scaled(_: Int): h3d.col.IPoint {
    return new h3d.col.IPoint@22427(this.x * v, this.y * v, this.z * v);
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

  function equals(_: h3d.col.IPoint): Bool {
    if (this.x == other.x) {
      if (this.y == other.y) {
      }
    }
    if (this.z == other.z) {
    }
    return false;
  }

  function load(_: h3d.col.IPoint) {
    this.x = p.x;
    this.y = p.y;
    this.z = p.z;
  }

  function distanceSq(_: h3d.col.IPoint): Int {
    var dx = p.x - this.x;
    var dy = p.y - this.y;
    var dz = p.z - this.z;
    return dx * dx + dy * dy + dz * dz;
  }

  function distance(_: h3d.col.IPoint): Float {
    // math_sqrt@15808
    return math_sqrt(p.x - this.x * p.x - this.x + p.y - this.y * p.y - this.y + p.z - this.z * p.z - this.z);
  }

  function lengthSq(): Int {
    return this.x * this.x + this.y * this.y + this.z * this.z;
  }

  function length(): Float {
    // math_sqrt@15808
    return math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
  }

  function clone(): h3d.col.IPoint {
    return new h3d.col.IPoint@22427(this.x, this.y, this.z);
  }

  function scale(_: Int) {
    this.x = this.x * v;
    this.y = this.y * v;
    this.z = this.z * v;
  }

  function add(_: h3d.col.IPoint): h3d.col.IPoint {
    return new h3d.col.IPoint@22427(this.x + p.x, this.y + p.y, this.z + p.z);
  }

  function sub(_: h3d.col.IPoint): h3d.col.IPoint {
    return new h3d.col.IPoint@22427(this.x - p.x, this.y - p.y, this.z - p.z);
  }

  function dot(_: h3d.col.IPoint): Int {
    return this.x * p.x + this.y * p.y + this.z * p.z;
  }

  function cross(_: h3d.col.IPoint): h3d.col.IPoint {
    return new h3d.col.IPoint@22427(this.y * p.z - this.z * p.y, this.z * p.x - this.x * p.z, this.x * p.y - this.y * p.x);
  }

  function __string(): hl.Bytes {
    // toString@29757
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

