// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$FlatValue extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.dirVector__ = new h3d.VectorImpl@664(0, 0, 0);
    this.intensity__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.shader.$AnisotropicForward extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@7930
    __constructor__(this);
  }
}

class hrt.shader.$NoiseTexture extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.rotationOffset__ = 0;
    this.intensityFactor__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.shader.$FrequencyValue extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.dirVector__ = new h3d.VectorImpl@664(0, 0, 0);
    this.noiseFrequency__ = 0;
    this.noiseIntensity__ = 0;
    this.intensity__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

