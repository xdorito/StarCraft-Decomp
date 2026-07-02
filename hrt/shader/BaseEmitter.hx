// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$BaseEmitter extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.billboardMode__ = false;
    this.emitPosition__ = new h3d.VectorImpl@664(0, 0, 0);
    this.random__ = 0;
    this.life__ = 0;
    this.lifeTime__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

