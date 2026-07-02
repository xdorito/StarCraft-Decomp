// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.TexCubeArraySRV extends dx.ShaderResourceViewDesc {
  var mostDetailedMip: Int;
  var mipLevels: Int;
  var first2DArrayFace: Int;
  var numCubes: Int;
  var resourceMinLODClamp: other;
  var unused1: Int;

  static function __constructor__(_: other) {
    this.dimension = 10;
  }
}

