// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$BaseSpawn extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.absPos__ = new h3d.MatrixImpl@649();
    this.rate__ = 0;
    this.maxStartSpeed__ = 0;
    this.minStartSpeed__ = 0;
    this.maxLifeTime__ = 0;
    this.minLifeTime__ = 0;
    this.SPEED_NORMAL__ = false;
    this.INFINITE__ = false;
    this.FORCED__ = false;
    // __constructor__@31879
    __constructor__(this);
  }
}

