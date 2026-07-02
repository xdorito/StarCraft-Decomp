// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$StrengthValues extends hl.Class {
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
    // __constructor__@28868
    __constructor__(this, albedoStrength, normalStrength, pbrStrength, emissiveStrength);
  }
}

