// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$Seg extends hl.Class {

  dynamic function __constructor__(p2: h3d.VectorImpl, _: h3d.VectorImpl) {
    this.p1 = p1;
    this.p2 = p2;
    this.lenSq = p2.x - p1.x * p2.x - p1.x + p2.y - p1.y * p2.y - p1.y + p2.z - p1.z * p2.z - p1.z;
  }
}

class h3d.col.Seg {
  var p1: h3d.VectorImpl;
  var p2: h3d.VectorImpl;
  var lenSq: Float;

  static function __constructor__(p1: h3d.col.Seg, p2: h3d.VectorImpl, _: h3d.VectorImpl) {
    this.p1 = p1;
    this.p2 = p2;
    this.lenSq = p2.x - p1.x * p2.x - p1.x + p2.y - p1.y * p2.y - p1.y + p2.z - p1.z * p2.z - p1.z;
  }

  function distanceSq(_: h3d.VectorImpl): Float {
    var t = p.x - this.p1.x * this.p2.x - this.p1.x + p.y - this.p1.y * this.p2.y - this.p1.y + p.z - this.p1.z * this.p2.z - this.p1.z / this.lenSq;
    return this.p1.x - p.x * this.p1.x - p.x + this.p1.y - p.y * this.p1.y - p.y + this.p1.z - p.z * this.p1.z - p.z;
    return this.p2.x - p.x * this.p2.x - p.x + this.p2.y - p.y * this.p2.y - p.y + this.p2.z - p.z * this.p2.z - p.z;
    return this.p1.x + t * this.p2.x - this.p1.x - p.x * this.p1.x + t * this.p2.x - this.p1.x - p.x + this.p1.y + t * this.p2.y - this.p1.y - p.y * this.p1.y + t * this.p2.y - this.p1.y - p.y + this.p1.z + t * this.p2.z - this.p1.z - p.z * this.p1.z + t * this.p2.z - this.p1.z - p.z;
  }

  function distance(_: h3d.VectorImpl): Float {
    // math_sqrt@15808
    return math_sqrt(this.p1.x + p.x - this.p1.x * this.p2.x - this.p1.x + p.y - this.p1.y * this.p2.y - this.p1.y + p.z - this.p1.z * this.p2.z - this.p1.z / this.lenSq * this.p2.x - this.p1.x - p.x * this.p1.x + p.x - this.p1.x * this.p2.x - this.p1.x + p.y - this.p1.y * this.p2.y - this.p1.y + p.z - this.p1.z * this.p2.z - this.p1.z / this.lenSq * this.p2.x - this.p1.x - p.x + this.p1.y + p.x - this.p1.x * this.p2.x - this.p1.x + p.y - this.p1.y * this.p2.y - this.p1.y + p.z - this.p1.z * this.p2.z - this.p1.z / this.lenSq * this.p2.y - this.p1.y - p.y * this.p1.y + p.x - this.p1.x * this.p2.x - this.p1.x + p.y - this.p1.y * this.p2.y - this.p1.y + p.z - this.p1.z * this.p2.z - this.p1.z / this.lenSq * this.p2.y - this.p1.y - p.y + this.p1.z + p.x - this.p1.x * this.p2.x - this.p1.x + p.y - this.p1.y * this.p2.y - this.p1.y + p.z - this.p1.z * this.p2.z - this.p1.z / this.lenSq * this.p2.z - this.p1.z - p.z * this.p1.z + p.x - this.p1.x * this.p2.x - this.p1.x + p.y - this.p1.y * this.p2.y - this.p1.y + p.z - this.p1.z * this.p2.z - this.p1.z / this.lenSq * this.p2.z - this.p1.z - p.z);
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    return "Seg{" + string(this.p1) + "," + string(this.p2) + "}";
  }

  function __string(): hl.Bytes {
    // toString@29809
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

