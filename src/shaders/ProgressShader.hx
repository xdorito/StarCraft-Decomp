// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.$ProgressShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: Int) {
    this.continuous__ = false;
    this.useIndexMask__ = false;
    this.useGradientColor__ = false;
    this.useChangeColor__ = false;
    this.useFillColor__ = false;
    this.useBackgroundColor__ = false;
    this.inversed__ = false;
    this.changeColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.fillColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.backgroundColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.continuousPower__ = 1;
    this.elementCount__ = 32;
    this.progress__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.elementCount__ = elementCount;
    this.backgroundColor__.x = 0;
    this.backgroundColor__.y = 0;
    this.backgroundColor__.z = 0;
    this.fillColor__.x = 0;
    this.fillColor__.y = 0;
    this.fillColor__.z = 0.00392156862745098;
  }
}

