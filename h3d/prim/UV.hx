// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$UV extends hl.Class {

  dynamic function __constructor__(v: Float, _: Float) {
    this.u = u;
    this.v = v;
  }
}

class h3d.prim.UV {
  var u: Float;
  var v: Float;

  static function __constructor__(u: h3d.prim.UV, v: Float, _: Float) {
    this.u = u;
    this.v = v;
  }

  function clone(): h3d.prim.UV {
    return new h3d.prim.UV@22919(this.u, this.v);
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
    return "{" + __alloc__(ftos(fmt(this.u), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.v), [missing expr]), [missing expr]) + "}";
  }

  function __string(): hl.Bytes {
    // toString@9354
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

