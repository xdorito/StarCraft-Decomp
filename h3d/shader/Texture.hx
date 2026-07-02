// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$Texture extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: h3d.mat.Texture) {
    this.killAlphaThreshold__ = 0;
    this.specularAlpha__ = false;
    this.killAlpha__ = false;
    this.additive__ = false;
    // __constructor__@3459
    __constructor__(this);
    this.texture__ = tex;
    this.killAlphaThreshold__ = h3d.mat.$Defaults.defaultKillAlphaThreshold;
  }
}

