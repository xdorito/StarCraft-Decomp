// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.ShaderInstanceDesc {
  var shader: hxsl.SharedShader;
  var bits: Int;
  var index: Int;

  static function __constructor__(shader: hxsl.ShaderInstanceDesc, bits: hxsl.SharedShader, _: Int) {
    this.shader = shader;
    this.bits = bits;
  }
}

