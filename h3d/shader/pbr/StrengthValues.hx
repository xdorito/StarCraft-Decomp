// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.$StrengthValues extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(normalStrength: other, pbrStrength: other, emissiveStrength: other, _: other) {
    albedoStrength = if (albedoStrength == null) {
      1;
    } else {
      albedoStrength;
    };
    normalStrength = if (normalStrength == null) {
      1;
    } else {
      normalStrength;
    };
    pbrStrength = if (pbrStrength == null) {
      1;
    } else {
      pbrStrength;
    };
    emissiveStrength = if (emissiveStrength == null) {
      1;
    } else {
      emissiveStrength;
    };
    this.emissiveStrength__ = 0;
    this.pbrStrength__ = 0;
    this.normalStrength__ = 0;
    this.albedoStrength__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.albedoStrength__ = albedoStrength;
    this.normalStrength__ = normalStrength;
    this.pbrStrength__ = pbrStrength;
    this.emissiveStrength__ = emissiveStrength;
  }
}

