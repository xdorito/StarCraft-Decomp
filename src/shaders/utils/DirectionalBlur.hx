// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$DirectionalBlur extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.steps__ = 0;
    this.radius__ = 0;
    this.pixelSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.textureScale__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

