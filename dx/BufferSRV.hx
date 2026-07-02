// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.BufferSRV extends dx.ShaderResourceViewDesc {
  var firstElement: other;
  var numElements: Int;
  var structureByteStride: Int;
  var flags: Int;
  var unused: Int;

  static function __constructor__(_: other) {
    this.dimension = 1;
  }
}

