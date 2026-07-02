// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.$PropsValues extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(roughness: other, occlusion: other, emissive: other, custom1: other, custom2: other, _: other) {
    metalness = if (metalness == null) {
      0;
    } else {
      metalness;
    };
    roughness = if (roughness == null) {
      1;
    } else {
      roughness;
    };
    occlusion = if (occlusion == null) {
      1;
    } else {
      occlusion;
    };
    emissive = if (emissive == null) {
      0;
    } else {
      emissive;
    };
    custom1 = if (custom1 == null) {
      0;
    } else {
      custom1;
    };
    custom2 = if (custom2 == null) {
      0;
    } else {
      custom2;
    };
    this.custom2Value__ = 0;
    this.custom1Value__ = 0;
    this.emissiveValue__ = 0;
    this.occlusionValue__ = 0;
    this.roughnessValue__ = 0;
    this.metalnessValue__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.metalnessValue__ = metalness;
    this.roughnessValue__ = roughness;
    this.occlusionValue__ = occlusion;
    this.emissiveValue__ = emissive;
    this.custom1Value__ = custom1;
    this.custom2Value__ = custom2;
  }
}

