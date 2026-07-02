// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.$ToneMapping extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.e__ = 0;
    this.d__ = 0;
    this.c__ = 0;
    this.b__ = 0;
    this.a__ = 0;
    this.invGamma__ = 0;
    this.mode__ = 0;
    this.isSRBG__ = false;
    this.exposureExp__ = 0;
    // __constructor__@6575
    __constructor__(this);
    // set_exposure@26158
    // set_gamma@26159
    this.a__ = 2.51;
    this.b__ = 0.03;
    this.c__ = 2.43;
    this.d__ = 0.59;
    this.e__ = 0.14;
  }
}

class h3d.shader.pbr.ToneMapping extends h3d.shader.ScreenShader {
  var exposure: Float;
  var gamma: Float;
  var hdrTexture__: h3d.mat.Texture;
  var exposureExp__: Float;
  var isSRBG__: Bool;
  var mode__: Int;
  var invGamma__: Float;
  var a__: Float;
  var b__: Float;
  var c__: Float;
  var d__: Float;
  var e__: Float;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: h3d.shader.pbr.ToneMapping) {
    this.e__ = 0;
    this.d__ = 0;
    this.c__ = 0;
    this.b__ = 0;
    this.a__ = 0;
    this.invGamma__ = 0;
    this.mode__ = 0;
    this.isSRBG__ = false;
    this.exposureExp__ = 0;
    // __constructor__@6575
    __constructor__(this);
    // set_exposure@26158
    // set_gamma@26159
    this.a__ = 2.51;
    this.b__ = 0.03;
    this.c__ = 2.43;
    this.d__ = 0.59;
    this.e__ = 0.14;
  }

  function set_exposure(_: Float): Float {
    // math_exp@16702
    this.exposureExp__ = math_exp(v);
    this.exposure = v;
    return v;
  }

  function set_gamma(_: Float): Float {
    this.invGamma__ = 1 / v;
    this.gamma = v;
    return v;
  }

  function get_hdrTexture(): h3d.mat.Texture {
    return this.hdrTexture__;
  }

  function set_hdrTexture(_: h3d.mat.Texture): h3d.mat.Texture {
    this.hdrTexture__ = _v;
    return _v;
  }

  function get_exposureExp(): Float {
    return this.exposureExp__;
  }

  function set_exposureExp(_: Float): Float {
    this.exposureExp__ = _v;
    return _v;
  }

  function get_isSRBG(): Bool {
    return this.isSRBG__;
  }

  function set_isSRBG(_: Bool): Bool {
    this.constModified = true;
    this.isSRBG__ = _v;
    return _v;
  }

  function get_mode(): Int {
    return this.mode__;
  }

  function set_mode(_: Int): Int {
    this.constModified = true;
    this.mode__ = _v;
    return _v;
  }

  function get_invGamma(): Float {
    return this.invGamma__;
  }

  function set_invGamma(_: Float): Float {
    this.invGamma__ = _v;
    return _v;
  }

  function get_a(): Float {
    return this.a__;
  }

  function set_a(_: Float): Float {
    this.a__ = _v;
    return _v;
  }

  function get_b(): Float {
    return this.b__;
  }

  function set_b(_: Float): Float {
    this.b__ = _v;
    return _v;
  }

  function get_c(): Float {
    return this.c__;
  }

  function set_c(_: Float): Float {
    this.c__ = _v;
    return _v;
  }

  function get_d(): Float {
    return this.d__;
  }

  function set_d(_: Float): Float {
    this.d__ = _v;
    return _v;
  }

  function get_e(): Float {
    return this.e__;
  }

  function set_e(_: Float): Float {
    this.e__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    if (this.isSRBG__) {
      this.constBits = this.constBits || 1;
    }
    var v = this.mode__;
    if (v >> 8 != 0) {
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("mode" + " is out of range " + v + ">" + 255 + ", consider using @const(MAX_VALUE)")
    }
    this.constBits = this.constBits || reg5 << 1;
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.flipY__;
        return this.hdrTexture__;
        return this.exposureExp__;
        return this.isSRBG__;
        return this.mode__;
        return this.invGamma__;
        return this.a__;
        return this.b__;
        return this.c__;
        return this.d__;
        return this.e__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    switch (index) {
      case 0:
        return this.flipY__;
        return this.exposureExp__;
        return this.mode__;
        return this.invGamma__;
        return this.a__;
        return this.b__;
        return this.c__;
        return this.d__;
        return this.e__;
    }
    return 0;
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@6573
        writeParam(this, index, type, out, pos);
      case 0:
        out[pos << 2] = this.flipY__;
      case 1:
        // writeParam@6573
        writeParam(this, index, type, out, pos);
      case 2:
        out[pos << 2] = this.exposureExp__;
      case 3:
        if (this.isSRBG__) {
        }
        out[pos << 2] = 0;
      case 4:
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(this.mode__);
      case 5:
        out[pos << 2] = this.invGamma__;
      case 6:
        out[pos << 2] = this.a__;
      case 7:
        out[pos << 2] = this.b__;
      case 8:
        out[pos << 2] = this.c__;
      case 9:
        out[pos << 2] = this.d__;
      case 10:
        out[pos << 2] = this.e__;
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(h3d.shader.pbr.$ToneMapping);
    s.shader = this.shader;
    s.flipY__ = this.flipY__;
    s.hdrTexture__ = this.hdrTexture__;
    s.exposureExp__ = this.exposureExp__;
    s.isSRBG__ = this.isSRBG__;
    s.mode__ = this.mode__;
    s.invGamma__ = this.invGamma__;
    s.a__ = this.a__;
    s.b__ = this.b__;
    s.c__ = this.c__;
    s.d__ = this.d__;
    s.e__ = this.e__;
    return s;
  }
}

