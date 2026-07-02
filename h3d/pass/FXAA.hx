// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$FXAA extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@6577
    __constructor__(this, new h3d.pass._FXAA.FXAAShader@23064(), null);
  }
}

class h3d.pass._FXAA.$FXAAShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.delta__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@6575
    __constructor__(this);
  }
}

class h3d.pass.FXAA extends h3d.pass.ScreenFx {

  static function __constructor__(_: h3d.pass.FXAA) {
    // __constructor__@6577
    __constructor__(this, new h3d.pass._FXAA.FXAAShader@23064(), null);
  }

  function apply(_: h3d.mat.Texture) {
    this.shader.texture__ = texture;
    this.shader.delta__.x = 1 / texture.width;
    this.shader.delta__.y = 1 / texture.height;
    this.shader.delta__.z = 0;
    // render@6564
    this.render();
  }
}

