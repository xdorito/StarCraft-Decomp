// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.$DecalPBR extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.tangent__ = new h3d.VectorImpl@664(0, 0, 0);
    this.normal__ = new h3d.VectorImpl@664(0, 0, 0);
    this.emissiveStrength__ = 0;
    this.pbrStrength__ = 0;
    this.normalStrength__ = 0;
    this.albedoStrength__ = 0;
    this.USE_NORMAL__ = false;
    this.USE_ALBEDO__ = false;
    this.CENTERED__ = false;
    // __constructor__@15110
    __constructor__(this);
    this.constModified = true;
    this.CENTERED__ = true;
  }
}

class h3d.shader.pbr.$DecalOverlay extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.emissive__ = 0;
    this.AUTO_ALPHA__ = true;
    this.GAMMA_CORRECT__ = false;
    this.CENTERED__ = false;
    // __constructor__@15110
    __constructor__(this);
  }
}

