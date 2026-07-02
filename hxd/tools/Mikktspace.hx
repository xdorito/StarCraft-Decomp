// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.tools.$Mikktspace extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.tools.Mikktspace {
  var buffer: hl.Bytes;
  var stride: Int;
  var xPos: Int;
  var normalPos: Int;
  var uvPos: Int;
  var tangents: hl.Bytes;
  var tangentStride: Int;
  var tangentPos: Int;
  var indexes: hl.Bytes;
  var indices: Int;

  static function __constructor__(_: hxd.tools.Mikktspace) {}

  function compute(_: other) {
    threshold = if (threshold == null) {
      180;
    } else {
      threshold;
    };
    // compute_mikkt_tangents@36818
    if (!compute_mikkt_tangents(this, threshold)) {
      // thrown@23
      throw thrown("assert")
    }
  }
}

