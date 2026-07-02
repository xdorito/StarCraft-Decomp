// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$DirShadow extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.poissonDisk__ = new hl.types.ArrayObj@45();
    this.shadowBias__ = 0;
    this.shadowProj__ = new h3d.MatrixImpl@649();
    this.shadowMapChannel__ = [unknown enum variant];
    this.shadowRes__ = new h3d.VectorImpl@664(0, 0, 0);
    this.pcfScale__ = 0;
    this.PCF_SAMPLES__ = 0;
    this.USE_PCF__ = false;
    this.shadowPower__ = 0;
    this.USE_ESM__ = false;
    this.CHECK_OUT_OF_BOUNDS__ = true;
    this.enable__ = false;
    // __constructor__@3459
    __constructor__(this);
    // set_pcfQuality@25644
  }
}

class h3d.shader.DirShadow extends hxsl.Shader {
  var enable__: Bool;
  var CHECK_OUT_OF_BOUNDS__: Bool;
  var USE_ESM__: Bool;
  var shadowPower__: Float;
  var USE_PCF__: Bool;
  var PCF_SAMPLES__: Int;
  var pcfScale__: Float;
  var shadowRes__: h3d.VectorImpl;
  var shadowMap__: h3d.mat.Texture;
  var shadowMapChannel__: other;
  var shadowProj__: h3d.MatrixImpl;
  var shadowBias__: Float;
  var poissonDisk__: hl.types.ArrayObj;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: h3d.shader.DirShadow) {
    this.poissonDisk__ = new hl.types.ArrayObj@45();
    this.shadowBias__ = 0;
    this.shadowProj__ = new h3d.MatrixImpl@649();
    this.shadowMapChannel__ = [unknown enum variant];
    this.shadowRes__ = new h3d.VectorImpl@664(0, 0, 0);
    this.pcfScale__ = 0;
    this.PCF_SAMPLES__ = 0;
    this.USE_PCF__ = false;
    this.shadowPower__ = 0;
    this.USE_ESM__ = false;
    this.CHECK_OUT_OF_BOUNDS__ = true;
    this.enable__ = false;
    // __constructor__@3459
    __constructor__(this);
    // set_pcfQuality@25644
  }

  function set_pcfQuality(_: Int): Int {
    switch (q) {
      default:
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = new h3d.Vector4Impl@323(-0.942, -0.399, 0, 1);
        alloc_array([missing expr], 4)[1] = new h3d.Vector4Impl@323(0.945, -0.768, 0, 1);
        alloc_array([missing expr], 4)[2] = new h3d.Vector4Impl@323(-0.094, -0.929, 0, 1);
        alloc_array([missing expr], 4)[3] = new h3d.Vector4Impl@323(0.344, 0.293, 0, 1);
      case 2:
        alloc_array([missing expr], 4)[0] = new h3d.Vector4Impl@323(-0.326, -0.406, 0, 1);
        alloc_array([missing expr], 4)[1] = new h3d.Vector4Impl@323(-0.84, -0.074, 0, 1);
        alloc_array([missing expr], 4)[2] = new h3d.Vector4Impl@323(-0.696, 0.457, 0, 1);
        alloc_array([missing expr], 4)[3] = new h3d.Vector4Impl@323(-0.203, 0.621, 0, 1);
        alloc_array([missing expr], 4)[4] = new h3d.Vector4Impl@323(0.962, -0.195, 0, 1);
        alloc_array([missing expr], 4)[5] = new h3d.Vector4Impl@323(0.473, -0.48, 0, 1);
        alloc_array([missing expr], 4)[6] = new h3d.Vector4Impl@323(0.519, 0.767, 0, 1);
        alloc_array([missing expr], 4)[7] = new h3d.Vector4Impl@323(0.185, -0.893, 0, 1);
        alloc_array([missing expr], 4)[8] = new h3d.Vector4Impl@323(0.507, 0.064, 0, 1);
        alloc_array([missing expr], 4)[9] = new h3d.Vector4Impl@323(0.896, 0.412, 0, 1);
        alloc_array([missing expr], 4)[10] = new h3d.Vector4Impl@323(-0.322, -0.933, 0, 1);
        alloc_array([missing expr], 4)[11] = new h3d.Vector4Impl@323(-0.792, -0.598, 0, 1);
      case 3:
        alloc_array([missing expr], 4)[0] = new h3d.Vector4Impl@323(-0.613392, 0.617481, 0, 1);
        alloc_array([missing expr], 4)[1] = new h3d.Vector4Impl@323(0.170019, -0.040254, 0, 1);
        alloc_array([missing expr], 4)[2] = new h3d.Vector4Impl@323(-0.299417, 0.791925, 0, 1);
        alloc_array([missing expr], 4)[3] = new h3d.Vector4Impl@323(0.64568, 0.49321, 0, 1);
        alloc_array([missing expr], 4)[4] = new h3d.Vector4Impl@323(-0.651784, 0.717887, 0, 1);
        alloc_array([missing expr], 4)[5] = new h3d.Vector4Impl@323(0.421003, 0.02707, 0, 1);
        alloc_array([missing expr], 4)[6] = new h3d.Vector4Impl@323(-0.817194, -0.271096, 0, 1);
        alloc_array([missing expr], 4)[7] = new h3d.Vector4Impl@323(-0.705374, -0.668203, 0, 1);
        alloc_array([missing expr], 4)[8] = new h3d.Vector4Impl@323(0.97705, -0.108615, 0, 1);
        alloc_array([missing expr], 4)[9] = new h3d.Vector4Impl@323(0.063326, 0.142369, 0, 1);
        alloc_array([missing expr], 4)[10] = new h3d.Vector4Impl@323(0.203528, 0.214331, 0, 1);
        alloc_array([missing expr], 4)[11] = new h3d.Vector4Impl@323(-0.667531, 0.32609, 0, 1);
        alloc_array([missing expr], 4)[12] = new h3d.Vector4Impl@323(-0.098422, -0.295755, 0, 1);
        alloc_array([missing expr], 4)[13] = new h3d.Vector4Impl@323(-0.885922, 0.215369, 0, 1);
        alloc_array([missing expr], 4)[14] = new h3d.Vector4Impl@323(0.566637, 0.605213, 0, 1);
        alloc_array([missing expr], 4)[15] = new h3d.Vector4Impl@323(0.039766, -0.3961, 0, 1);
        alloc_array([missing expr], 4)[16] = new h3d.Vector4Impl@323(0.751946, 0.453352, 0, 1);
        alloc_array([missing expr], 4)[17] = new h3d.Vector4Impl@323(0.078707, -0.715323, 0, 1);
        alloc_array([missing expr], 4)[18] = new h3d.Vector4Impl@323(-0.075838, -0.529344, 0, 1);
        alloc_array([missing expr], 4)[19] = new h3d.Vector4Impl@323(0.724479, -0.580798, 0, 1);
        alloc_array([missing expr], 4)[20] = new h3d.Vector4Impl@323(0.222999, -0.215125, 0, 1);
        alloc_array([missing expr], 4)[21] = new h3d.Vector4Impl@323(-0.467574, -0.405438, 0, 1);
        alloc_array([missing expr], 4)[22] = new h3d.Vector4Impl@323(-0.248268, -0.814753, 0, 1);
        alloc_array([missing expr], 4)[23] = new h3d.Vector4Impl@323(0.354411, -0.88757, 0, 1);
        alloc_array([missing expr], 4)[24] = new h3d.Vector4Impl@323(0.175817, 0.382366, 0, 1);
        alloc_array([missing expr], 4)[25] = new h3d.Vector4Impl@323(0.487472, -0.063082, 0, 1);
        alloc_array([missing expr], 4)[26] = new h3d.Vector4Impl@323(-0.084078, 0.898312, 0, 1);
        alloc_array([missing expr], 4)[27] = new h3d.Vector4Impl@323(0.488876, -0.783441, 0, 1);
        alloc_array([missing expr], 4)[28] = new h3d.Vector4Impl@323(0.470016, 0.217933, 0, 1);
        alloc_array([missing expr], 4)[29] = new h3d.Vector4Impl@323(-0.69689, -0.549791, 0, 1);
        alloc_array([missing expr], 4)[30] = new h3d.Vector4Impl@323(-0.149693, 0.605762, 0, 1);
        alloc_array([missing expr], 4)[31] = new h3d.Vector4Impl@323(0.034211, 0.97998, 0, 1);
        alloc_array([missing expr], 4)[32] = new h3d.Vector4Impl@323(0.503098, -0.308878, 0, 1);
        alloc_array([missing expr], 4)[33] = new h3d.Vector4Impl@323(-0.016205, -0.872921, 0, 1);
        alloc_array([missing expr], 4)[34] = new h3d.Vector4Impl@323(0.385784, -0.393902, 0, 1);
        alloc_array([missing expr], 4)[35] = new h3d.Vector4Impl@323(-0.146886, -0.859249, 0, 1);
        alloc_array([missing expr], 4)[36] = new h3d.Vector4Impl@323(0.643361, 0.164098, 0, 1);
        alloc_array([missing expr], 4)[37] = new h3d.Vector4Impl@323(0.634388, -0.049471, 0, 1);
        alloc_array([missing expr], 4)[38] = new h3d.Vector4Impl@323(-0.688894, 0.007843, 0, 1);
        alloc_array([missing expr], 4)[39] = new h3d.Vector4Impl@323(0.464034, -0.188818, 0, 1);
        alloc_array([missing expr], 4)[40] = new h3d.Vector4Impl@323(-0.44084, 0.137486, 0, 1);
        alloc_array([missing expr], 4)[41] = new h3d.Vector4Impl@323(0.364483, 0.511704, 0, 1);
        alloc_array([missing expr], 4)[42] = new h3d.Vector4Impl@323(0.034028, 0.325968, 0, 1);
        alloc_array([missing expr], 4)[43] = new h3d.Vector4Impl@323(0.099094, -0.308023, 0, 1);
        alloc_array([missing expr], 4)[44] = new h3d.Vector4Impl@323(0.69396, -0.366253, 0, 1);
        alloc_array([missing expr], 4)[45] = new h3d.Vector4Impl@323(0.678884, -0.204688, 0, 1);
        alloc_array([missing expr], 4)[46] = new h3d.Vector4Impl@323(0.001801, 0.780328, 0, 1);
        alloc_array([missing expr], 4)[47] = new h3d.Vector4Impl@323(0.145177, -0.898984, 0, 1);
        alloc_array([missing expr], 4)[48] = new h3d.Vector4Impl@323(0.062655, -0.611866, 0, 1);
        alloc_array([missing expr], 4)[49] = new h3d.Vector4Impl@323(0.315226, -0.604297, 0, 1);
        alloc_array([missing expr], 4)[50] = new h3d.Vector4Impl@323(-0.780145, 0.486251, 0, 1);
        alloc_array([missing expr], 4)[51] = new h3d.Vector4Impl@323(-0.371868, 0.882138, 0, 1);
        alloc_array([missing expr], 4)[52] = new h3d.Vector4Impl@323(0.200476, 0.49443, 0, 1);
        alloc_array([missing expr], 4)[53] = new h3d.Vector4Impl@323(-0.494552, -0.711051, 0, 1);
        alloc_array([missing expr], 4)[54] = new h3d.Vector4Impl@323(0.612476, 0.705252, 0, 1);
        alloc_array([missing expr], 4)[55] = new h3d.Vector4Impl@323(-0.578845, -0.768792, 0, 1);
        alloc_array([missing expr], 4)[56] = new h3d.Vector4Impl@323(-0.772454, -0.090976, 0, 1);
        alloc_array([missing expr], 4)[57] = new h3d.Vector4Impl@323(0.50444, 0.372295, 0, 1);
        alloc_array([missing expr], 4)[58] = new h3d.Vector4Impl@323(0.155736, 0.065157, 0, 1);
        alloc_array([missing expr], 4)[59] = new h3d.Vector4Impl@323(0.391522, 0.849605, 0, 1);
        alloc_array([missing expr], 4)[60] = new h3d.Vector4Impl@323(-0.620106, -0.328104, 0, 1);
        alloc_array([missing expr], 4)[61] = new h3d.Vector4Impl@323(0.789239, -0.419965, 0, 1);
        alloc_array([missing expr], 4)[62] = new h3d.Vector4Impl@323(-0.545396, 0.538133, 0, 1);
        alloc_array([missing expr], 4)[63] = new h3d.Vector4Impl@323(-0.178564, -0.596057, 0, 1);
    }
    this.poissonDisk__ = [missing expr];
    this.constModified = true;
    this.PCF_SAMPLES__ = this.poissonDisk__.length;
    return q;
  }

  function get_enable(): Bool {
    return this.enable__;
  }

  function set_enable(_: Bool): Bool {
    this.constModified = true;
    this.enable__ = _v;
    return _v;
  }

  function get_CHECK_OUT_OF_BOUNDS(): Bool {
    return this.CHECK_OUT_OF_BOUNDS__;
  }

  function set_CHECK_OUT_OF_BOUNDS(_: Bool): Bool {
    this.constModified = true;
    this.CHECK_OUT_OF_BOUNDS__ = _v;
    return _v;
  }

  function get_USE_ESM(): Bool {
    return this.USE_ESM__;
  }

  function set_USE_ESM(_: Bool): Bool {
    this.constModified = true;
    this.USE_ESM__ = _v;
    return _v;
  }

  function get_shadowPower(): Float {
    return this.shadowPower__;
  }

  function set_shadowPower(_: Float): Float {
    this.shadowPower__ = _v;
    return _v;
  }

  function get_USE_PCF(): Bool {
    return this.USE_PCF__;
  }

  function set_USE_PCF(_: Bool): Bool {
    this.constModified = true;
    this.USE_PCF__ = _v;
    return _v;
  }

  function get_PCF_SAMPLES(): Int {
    return this.PCF_SAMPLES__;
  }

  function set_PCF_SAMPLES(_: Int): Int {
    this.constModified = true;
    this.PCF_SAMPLES__ = _v;
    return _v;
  }

  function get_pcfScale(): Float {
    return this.pcfScale__;
  }

  function set_pcfScale(_: Float): Float {
    this.pcfScale__ = _v;
    return _v;
  }

  function get_shadowRes(): h3d.VectorImpl {
    return this.shadowRes__;
  }

  function set_shadowRes(_: h3d.VectorImpl): h3d.VectorImpl {
    this.shadowRes__ = _v;
    return _v;
  }

  function get_shadowMap(): h3d.mat.Texture {
    return this.shadowMap__;
  }

  function set_shadowMap(_: h3d.mat.Texture): h3d.mat.Texture {
    this.constModified = true;
    this.shadowMap__ = _v;
    return _v;
  }

  function get_shadowMapChannel(): other {
    return this.shadowMapChannel__;
  }

  function set_shadowMapChannel(_: other): other {
    this.constModified = true;
    this.shadowMapChannel__ = v;
    return v;
  }

  function get_shadowProj(): h3d.MatrixImpl {
    return this.shadowProj__;
  }

  function set_shadowProj(_: h3d.MatrixImpl): h3d.MatrixImpl {
    this.shadowProj__ = _v;
    return _v;
  }

  function get_shadowBias(): Float {
    return this.shadowBias__;
  }

  function set_shadowBias(_: Float): Float {
    this.shadowBias__ = _v;
    return _v;
  }

  function get_poissonDisk(): hl.types.ArrayObj {
    return this.poissonDisk__;
  }

  function set_poissonDisk(_: hl.types.ArrayObj): hl.types.ArrayObj {
    this.poissonDisk__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    if (this.enable__) {
      this.constBits = this.constBits || 1;
    }
    if (this.CHECK_OUT_OF_BOUNDS__) {
      this.constBits = this.constBits || 2;
    }
    if (this.USE_ESM__) {
      this.constBits = this.constBits || 4;
    }
    if (this.USE_PCF__) {
      this.constBits = this.constBits || 8;
    }
    var v = this.PCF_SAMPLES__;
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
      throw thrown("PCF_SAMPLES" + " is out of range " + v + ">" + 255 + ", consider using @const(MAX_VALUE)")
    }
    this.constBits = this.constBits || reg5 << 4;
    if (this.shadowMap__ == null) {
      this.shadowMapChannel__ = [unknown enum variant];
    } else {
      if (this.shadowMapChannel__ == [unknown enum variant]) {
        if (this.shadowMap__.format == h3d.mat.$Texture.nativeFormat) {
          this.shadowMapChannel__ = [unknown enum variant];
        } else {
          // __add__@21
          // thrown@23
          throw thrown("shadowMap" + "Channel is not set")
        }
      }
    }
    // allocChannelID@3731
    this.constBits = this.constBits || globals.allocChannelID(this.shadowMap__) << 3 || this.shadowMapChannel__.constructorIndex << 12;
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.enable__;
        return this.CHECK_OUT_OF_BOUNDS__;
        return this.USE_ESM__;
        return this.shadowPower__;
        return this.USE_PCF__;
        return this.PCF_SAMPLES__;
        return this.pcfScale__;
        return this.shadowRes__;
        return this.shadowMap__;
        return this.shadowProj__;
        return this.shadowBias__;
        return this.poissonDisk__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    switch (index) {
      case 3:
        return this.shadowPower__;
        return this.PCF_SAMPLES__;
        return this.pcfScale__;
        return this.shadowBias__;
    }
    return 0;
  }

  function setParamIndexValue(val: Int, _: Dynamic) {
    switch (index) {
      case 0:
        this.enable__ = val;
      case 1:
        this.CHECK_OUT_OF_BOUNDS__ = val;
      case 2:
        this.USE_ESM__ = val;
      case 3:
        this.shadowPower__ = val;
      case 4:
        this.USE_PCF__ = val;
      case 5:
        this.PCF_SAMPLES__ = val;
      case 6:
        this.pcfScale__ = val;
      case 7:
        this.shadowRes__ = val;
      case 8:
        this.shadowMap__ = val;
      case 9:
        this.shadowProj__ = val;
      case 10:
        this.shadowBias__ = val;
      case 11:
        this.poissonDisk__ = val;
    }
  }

  function setParamIndexFloatValue(val: Int, _: Float) {
    switch (index) {
      case 3:
        this.shadowPower__ = val;
      case 6:
        this.pcfScale__ = val;
      case 10:
        this.shadowBias__ = val;
    }
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@3348
        writeParam(this, index, type, out, pos);
      case 0:
        if (this.enable__) {
        }
        out[pos << 2] = 0;
      case 1:
        if (this.CHECK_OUT_OF_BOUNDS__) {
        }
        out[pos << 2] = 0;
      case 2:
        if (this.USE_ESM__) {
        }
        out[pos << 2] = 0;
      case 3:
        out[pos << 2] = this.shadowPower__;
      case 4:
        if (this.USE_PCF__) {
        }
        out[pos << 2] = 0;
      case 5:
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(this.PCF_SAMPLES__);
      case 6:
        out[pos << 2] = this.pcfScale__;
      case 7:
        var v = this.shadowRes__;
        reg6++;
        out[pos << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
      case 8:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 9:
        var m = this.shadowProj__;
        reg6++;
        out[reg6 << 2] = m._11;
        reg6++;
        out[reg6 << 2] = m._21;
        reg6++;
        out[reg6 << 2] = m._31;
        reg6++;
        out[reg6 << 2] = m._41;
        reg6++;
        out[reg6 << 2] = m._12;
        reg6++;
        out[reg6 << 2] = m._22;
        reg6++;
        out[reg6 << 2] = m._32;
        reg6++;
        out[reg6 << 2] = m._42;
        reg6++;
        out[reg6 << 2] = m._13;
        reg6++;
        out[reg6 << 2] = m._23;
        reg6++;
        out[reg6 << 2] = m._33;
        reg6++;
        out[reg6 << 2] = m._43;
      case 10:
        out[reg6 << 2] = this.shadowBias__;
      case 11:
        var arr = this.poissonDisk__;
        var p = reg6;
        if (type.constructorIndex == 15) {
          if (type.1.constructorIndex == 0) {
            var n = type.1.0;
          }
        }
        while (0 > 0) {
          var i = 0;
          i++;
          if (arr.length <= i) {
            v = null;
          }
          v = arr.array[i];
          if (v == null) {
            break;
          }
          if (arr.length <= i + 1) {
            var ptr = null;
          }
          ptr = arr.array[i + 1];
          reg17++;
          out[p << 2] = v.x;
          reg17++;
          out[reg17 << 2] = v.y;
          reg17++;
          out[reg17 << 2] = v.z;
          reg17++;
          out[reg17 << 2] = v.w;
        }
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(h3d.shader.$DirShadow);
    s.shader = this.shader;
    s.enable__ = this.enable__;
    s.CHECK_OUT_OF_BOUNDS__ = this.CHECK_OUT_OF_BOUNDS__;
    s.USE_ESM__ = this.USE_ESM__;
    s.shadowPower__ = this.shadowPower__;
    s.USE_PCF__ = this.USE_PCF__;
    s.PCF_SAMPLES__ = this.PCF_SAMPLES__;
    s.pcfScale__ = this.pcfScale__;
    s.shadowRes__ = this.shadowRes__;
    s.shadowMap__ = this.shadowMap__;
    s.shadowProj__ = this.shadowProj__;
    s.shadowBias__ = this.shadowBias__;
    s.poissonDisk__ = this.poissonDisk__;
    return s;
  }
}

