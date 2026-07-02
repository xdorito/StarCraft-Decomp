// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.$PropsTexture extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: h3d.mat.Texture) {
    this.custom2Value__ = 0;
    this.custom1Value__ = 0;
    this.emissiveValue__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.texture__ = t;
  }
}

