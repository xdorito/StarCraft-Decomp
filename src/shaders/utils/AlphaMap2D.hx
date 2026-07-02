// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$AlphaMap2D extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(useAlphaChannel: h3d.mat.Texture, _: other) {
    useAlphaChannel = if (useAlphaChannel == null) {
      false;
    } else {
      useAlphaChannel;
    };
    this.useSourceUVs__ = false;
    this.useAlphaChannel__ = false;
    this.uvDelta__ = new h3d.VectorImpl@664(0, 0, 0);
    this.uvScale__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
    this.uvScale__.x = 1;
    this.uvScale__.y = 1;
    this.uvScale__.z = 0;
    this.constModified = true;
    this.useAlphaChannel__ = useAlphaChannel;
    this.mask__ = mask;
  }
}

