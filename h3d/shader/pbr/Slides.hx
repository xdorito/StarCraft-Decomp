// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.Slides extends h3d.shader.ScreenShader {
  var shadowMap__: h3d.mat.Texture;
  var shadowMapChannel__: other;
  var shadowMapCube__: h3d.mat.Texture;
  var velocity__: h3d.mat.Texture;
  var shadowIsCube__: Bool;
  var smode__: Int;
  var HAS_VELOCITY__: Bool;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: h3d.shader.pbr.Slides) {
    this.HAS_VELOCITY__ = false;
    this.smode__ = 0;
    this.shadowIsCube__ = false;
    this.shadowMapChannel__ = [unknown enum variant];
    // __constructor__@6575
    __constructor__(this);
  }

  function get_mode(): Int {
    return this.smode__;
  }

  function set_mode(_: Int): Int {
    this.constModified = true;
    this.smode__ = m;
    return m;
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

  function get_shadowMapCube(): h3d.mat.Texture {
    return this.shadowMapCube__;
  }

  function set_shadowMapCube(_: h3d.mat.Texture): h3d.mat.Texture {
    this.shadowMapCube__ = _v;
    return _v;
  }

  function get_velocity(): h3d.mat.Texture {
    return this.velocity__;
  }

  function set_velocity(_: h3d.mat.Texture): h3d.mat.Texture {
    this.velocity__ = _v;
    return _v;
  }

  function get_shadowIsCube(): Bool {
    return this.shadowIsCube__;
  }

  function set_shadowIsCube(_: Bool): Bool {
    this.constModified = true;
    this.shadowIsCube__ = _v;
    return _v;
  }

  function get_smode(): Int {
    return this.smode__;
  }

  function set_smode(_: Int): Int {
    this.constModified = true;
    this.smode__ = _v;
    return _v;
  }

  function get_HAS_VELOCITY(): Bool {
    return this.HAS_VELOCITY__;
  }

  function set_HAS_VELOCITY(_: Bool): Bool {
    this.constModified = true;
    this.HAS_VELOCITY__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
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
    this.constBits = this.constBits || globals.allocChannelID(this.shadowMap__) << 3 || this.shadowMapChannel__.constructorIndex;
    if (this.shadowIsCube__) {
      this.constBits = this.constBits || 64;
    }
    var v = this.smode__;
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
      throw thrown("smode" + " is out of range " + v + ">" + 255 + ", consider using @const(MAX_VALUE)")
    }
    this.constBits = this.constBits || reg13 << 7;
    if (this.HAS_VELOCITY__) {
      this.constBits = this.constBits || 32768;
    }
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.flipY__;
        return this.shadowMap__;
        return this.shadowMapCube__;
        return this.velocity__;
        return this.shadowIsCube__;
        return this.smode__;
        return this.HAS_VELOCITY__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    switch (index) {
      case 0:
        return this.flipY__;
        return this.smode__;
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
        // writeParam@6573
        writeParam(this, index, type, out, pos);
      case 3:
        // writeParam@6573
        writeParam(this, index, type, out, pos);
      case 4:
        if (this.shadowIsCube__) {
        }
        out[pos << 2] = 0;
      case 5:
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(this.smode__);
      case 6:
        if (this.HAS_VELOCITY__) {
        }
        out[pos << 2] = 0;
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(h3d.shader.pbr.$Slides);
    s.shader = this.shader;
    s.flipY__ = this.flipY__;
    s.shadowMap__ = this.shadowMap__;
    s.shadowMapCube__ = this.shadowMapCube__;
    s.velocity__ = this.velocity__;
    s.shadowIsCube__ = this.shadowIsCube__;
    s.smode__ = this.smode__;
    s.HAS_VELOCITY__ = this.HAS_VELOCITY__;
    return s;
  }
}

