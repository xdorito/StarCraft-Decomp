// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.Tex2DArraySRV extends dx.ShaderResourceViewDesc {
  var mostDetailedMip: Int;
  var mipLevels: Int;
  var firstArraySlice: Int;
  var arraySize: Int;
  var planeSlice: Int;
  var resourceMinLODClamp: other;

  static function __constructor__(_: other) {
    this.dimension = 5;
  }
}

