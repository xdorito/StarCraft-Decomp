// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$GenMaterial extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.rarity__ = 0;
    this.probability__ = 1;
    this.erosionPos__ = 0;
    this.slopePos__ = 0;
    this.flatPos__ = 0;
    this.secondaryColor__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

