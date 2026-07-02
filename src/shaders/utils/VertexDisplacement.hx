// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$VertexDisplacement extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.UNIFORM__ = false;
    this.smoothEdge__ = 0;
    this.scrollSpeed__ = new h3d.VectorImpl@664(0, 0, 0);
    this.intensity__ = 0;
    this.Z__ = false;
    this.Y__ = false;
    this.X__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

