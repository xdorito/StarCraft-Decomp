// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$AlphaMap extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: h3d.mat.Texture) {
    this.vOffset__ = 0;
    this.uOffset__ = 0;
    this.vScale__ = 1;
    this.uScale__ = 1;
    this.alpha__ = 1;
    this.addAlpha__ = false;
    this.replace__ = false;
    this.invert__ = false;
    this.wrap__ = true;
    this.useSourceUVs__ = false;
    // __constructor__@3459
    __constructor__(this);
    this.texture__ = texture;
  }
}

