// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.TexCubeSRV extends dx.ShaderResourceViewDesc {
  var mostDetailedMip: Int;
  var mipLevels: Int;
  var resourceMinLODClamp: other;
  var unused1: Int;
  var unused2: Int;
  var unused3: Int;

  static function __constructor__(_: other) {
    this.dimension = 9;
  }
}

