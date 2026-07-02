// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.atmosphere.$AtmosphereShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@23984
    __constructor__(this);
  }
}

class prefab.planet.atmosphere.$AtmosphereBakerShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.groundIntensity__ = 0;
    this.shipPos__ = new h3d.VectorImpl@664(0, 0, 0);
    this.camMatrix__ = new h3d.MatrixImpl@649();
    this.HAS_LUT__ = false;
    this.ditheringStrength__ = 1;
    this.ditheringSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.targetSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.LIGHT_STEPS__ = 4;
    this.STEPS__ = 16;
    this.opacityFalloff__ = 0;
    this.g__ = 0.5;
    this.densityFalloff__ = 0;
    this.sunIntensity__ = 10;
    this.betaMie__ = new h3d.VectorImpl@664(0, 0, 0);
    this.betaRayleigh__ = new h3d.VectorImpl@664(0, 0, 0);
    this.planetPos__ = new h3d.VectorImpl@664(0, 0, 0);
    this.liquidRadius__ = 0;
    this.planetRadius__ = 0;
    this.atmoHeight__ = 0;
    this.alpha__ = 1;
    this.underWater__ = false;
    this.doDiscard__ = true;
    // __constructor__@6575
    __constructor__(this);
  }
}

class prefab.planet.atmosphere.AtmosphereShaderBase extends hxsl.Shader {
  var lutPixels: hxd.Pixels;
  var doDiscard__: Bool;
  var underWater__: Bool;
  var alpha__: Float;
  var atmoHeight__: Float;
  var planetRadius__: Float;
  var liquidRadius__: Float;
  var planetPos__: h3d.VectorImpl;
  var betaRayleigh__: h3d.VectorImpl;
  var betaMie__: h3d.VectorImpl;
  var sunIntensity__: Float;
  var densityFalloff__: Float;
  var g__: Float;
  var opacityFalloff__: Float;
  var STEPS__: Int;
  var LIGHT_STEPS__: Int;
  var ditheringNoise__: h3d.mat.Texture;
  var targetSize__: h3d.VectorImpl;
  var ditheringSize__: h3d.VectorImpl;
  var ditheringStrength__: Float;
  var HAS_LUT__: Bool;
  var lut__: h3d.mat.Texture;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: prefab.planet.atmosphere.AtmosphereShaderBase) {
    this.HAS_LUT__ = false;
    this.ditheringStrength__ = 1;
    this.ditheringSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.targetSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.LIGHT_STEPS__ = 4;
    this.STEPS__ = 16;
    this.opacityFalloff__ = 0;
    this.g__ = 0.5;
    this.densityFalloff__ = 0;
    this.sunIntensity__ = 10;
    this.betaMie__ = new h3d.VectorImpl@664(0, 0, 0);
    this.betaRayleigh__ = new h3d.VectorImpl@664(0, 0, 0);
    this.planetPos__ = new h3d.VectorImpl@664(0, 0, 0);
    this.liquidRadius__ = 0;
    this.planetRadius__ = 0;
    this.atmoHeight__ = 0;
    this.alpha__ = 1;
    this.underWater__ = false;
    this.doDiscard__ = true;
    // __constructor__@3459
    __constructor__(this);
  }

  function multiply(v2: h3d.VectorImpl, _: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(v1.x * v2.x, v1.y * v2.y, v1.z * v2.z);
  }

  function saturate(_: Float): Float {
    return 0;
    return 1;
    return v;
  }

  function exp(_: Float): Float {
    // math_exp@16702
    return math_exp(v);
  }

  function pow(v2: Float, _: Float): Float {
    // math_pow@620
    return math_pow(v1, v2);
  }

  function dot(v2: h3d.VectorImpl, _: h3d.VectorImpl): Float {
    return v1.x * v2.x + v1.y * v2.y + v1.z * v2.z;
  }

  function PI(): Float {
    return 3.141592653589793;
  }

  function sqrt(_: Float): Float {
    // math_sqrt@15808
    return math_sqrt(v);
  }

  function max(v2: Float, _: Float): Float {
    return v2;
    return v1;
  }

  function min(v2: Float, _: Float): Float {
    return v2;
    return v1;
  }

  function length(_: h3d.VectorImpl): Float {
    // math_sqrt@15808
    return math_sqrt(v.x * v.x + v.y * v.y + v.z * v.z);
  }

  function expVector(_: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(v.x, v.y, v.z);
  }

  function maxVector(f: h3d.VectorImpl, _: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(v.x, v.y, v.z);
  }

  function raySphere(radius: h3d.VectorImpl, start: Float, dir: h3d.VectorImpl, maxDist: h3d.VectorImpl, _: Float): h3d.VectorImpl {
    var relative = new h3d.VectorImpl@664(start.x - center.x, start.y - center.y, start.z - center.z);
    var a = 1;
    // dot@23924
    var b = 2 * this.dot(dir, relative);
    // dot@23924
    var c = this.dot(relative, relative) - radius * radius;
    var d = b * b - 4 * a * c;
    var res = new h3d.VectorImpl@664(0, -1, 0);
    // sqrt@23926
    var detSqrt = this.sqrt(d);
    // max@23927
    res.x = this.max(-b - detSqrt / 2 * a, 0);
    // min@23928
    res.y = this.min(-b + detSqrt / 2 * a, maxDist);
    return res;
  }

  function densityAt(bottom: Float, top: Float, _: Float): Float {
    // saturate@23921
    var hNorm = this.saturate(h - bottom / top - bottom);
    // exp@23922
    var res = this.exp(-hNorm * this.densityFalloff__);
    if (this.underWater__) {
      res = 0;
    }
    return res;
  }

  function scatter(dir: h3d.VectorImpl, maxDist: h3d.VectorImpl, lightDir: Float, _: h3d.VectorImpl): h3d.Vector4Impl {
    var fadeInDist = 1000;
    var start = new h3d.VectorImpl@664(worldStart.x - this.planetPos__.x, worldStart.y - this.planetPos__.y, worldStart.z - this.planetPos__.z);
    var atmoRadius = this.atmoHeight__ + this.planetRadius__;
    var dithering = 0;
    var totalRayleigh = new h3d.VectorImpl@664(0, 0, 0);
    var totalMie = new h3d.VectorImpl@664(0, 0, 0);
    var opticalDepth = 0;
    var opacity = 0;
    // raySphere@23932
    var intersection = raySphere(this, new h3d.VectorImpl@664(0, 0, 0), atmoRadius, start, dir, maxDist);
    if (this.doDiscard__) {
      return new h3d.Vector4Impl@323(0, 0, 0, 0);
    }
    var stepSize = intersection.y - intersection.x / this.STEPS__;
    var rayPosI = intersection.x + dithering * stepSize;
    var i = 0;
    while (this.STEPS__ > i) {
      i++;
      var curPos = new h3d.VectorImpl@664(start.x + dir.x * rayPosI, start.y + dir.y * rayPosI, start.z + dir.z * rayPosI);
      var curHeight = [missing expr] - this.planetRadius__;
      var density = this.planetRadius__ * stepSize;
      opticalDepth = opticalDepth + density;
      var lightStepSize = new h3d.VectorImpl@664(0, 0, 0).y - new h3d.VectorImpl@664(0, 0, 0).x / this.LIGHT_STEPS__;
      var rayPosL = dithering * lightStepSize;
      var opticalDepthL = 0;
      var l = 0;
      while (this.LIGHT_STEPS__ > l) {
        l++;
        var curPosL = new h3d.VectorImpl@664(curPos.x + lightDir.x * rayPosL, curPos.y + lightDir.y * rayPosL, curPos.z + lightDir.z * rayPosL);
        var curHeightL = [missing expr] - this.planetRadius__;
        var densityL = this.planetRadius__ * lightStepSize;
        opticalDepthL = opticalDepthL + densityL;
        rayPosL = rayPosL + lightStepSize;
      }
      var sumDepth = opticalDepth + opticalDepthL;
      totalRayleigh = new h3d.VectorImpl@664(totalRayleigh.x + new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).x * density, totalRayleigh.y + new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).y * density, totalRayleigh.z + new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).z * density);
      totalMie = new h3d.VectorImpl@664(totalMie.x + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).x * density, totalMie.y + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).y * density, totalMie.z + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).z * density);
      var curOpacity = density * new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).x + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).x * new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).x + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).x + new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).y + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).y * new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).y + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).y + new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).z + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).z * new h3d.VectorImpl@664(this.betaRayleigh__.x * -sumDepth, this.betaRayleigh__.y * -sumDepth, this.betaRayleigh__.z * -sumDepth).z + new h3d.VectorImpl@664(this.betaMie__.x * -sumDepth, this.betaMie__.y * -sumDepth, this.betaMie__.z * -sumDepth).z / this.opacityFalloff__;
      opacity = opacity + curOpacity * 1 - opacity;
      opacity = opacity;
      rayPosI = rayPosI + stepSize;
    }
    var muSq = dir.x * rayPosI * dir.x * rayPosI;
    var gSq = this.g__ * this.g__;
    var phaseRayleigh = 3 / 16 * lightStepSize * 1 + muSq;
    var phaseMie = 3 / 8 * rayPosL * 1 - gSq * muSq + 1 / 1 + gSq - 2 * dir.x * rayPosI * this.g__ * 2 + gSq;
    var res = new h3d.VectorImpl@664(totalRayleigh.x * phaseRayleigh, totalRayleigh.y * phaseRayleigh, totalRayleigh.z * phaseRayleigh);
    res = new h3d.VectorImpl@664(0, 0, 0);
    res = new h3d.VectorImpl@664(res.x + new h3d.VectorImpl@664(totalMie.x * phaseMie, totalMie.y * phaseMie, totalMie.z * phaseMie).x, res.y + new h3d.VectorImpl@664(totalMie.x * phaseMie, totalMie.y * phaseMie, totalMie.z * phaseMie).y, res.z + new h3d.VectorImpl@664(totalMie.x * phaseMie, totalMie.y * phaseMie, totalMie.z * phaseMie).z);
    res = res;
    opacity = intersection.x;
    if (this.HAS_LUT__) {
      res = res;
    }
    return new h3d.Vector4Impl@323(res.x, res.y, res.z, opacity);
  }

  function get_doDiscard(): Bool {
    return this.doDiscard__;
  }

  function set_doDiscard(_: Bool): Bool {
    this.constModified = true;
    this.doDiscard__ = _v;
    return _v;
  }

  function get_underWater(): Bool {
    return this.underWater__;
  }

  function set_underWater(_: Bool): Bool {
    this.constModified = true;
    this.underWater__ = _v;
    return _v;
  }

  function get_alpha(): Float {
    return this.alpha__;
  }

  function set_alpha(_: Float): Float {
    this.alpha__ = _v;
    return _v;
  }

  function get_atmoHeight(): Float {
    return this.atmoHeight__;
  }

  function set_atmoHeight(_: Float): Float {
    this.atmoHeight__ = _v;
    return _v;
  }

  function get_planetRadius(): Float {
    return this.planetRadius__;
  }

  function set_planetRadius(_: Float): Float {
    this.planetRadius__ = _v;
    return _v;
  }

  function get_liquidRadius(): Float {
    return this.liquidRadius__;
  }

  function set_liquidRadius(_: Float): Float {
    this.liquidRadius__ = _v;
    return _v;
  }

  function get_planetPos(): h3d.VectorImpl {
    return this.planetPos__;
  }

  function set_planetPos(_: h3d.VectorImpl): h3d.VectorImpl {
    this.planetPos__ = _v;
    return _v;
  }

  function get_betaRayleigh(): h3d.VectorImpl {
    return this.betaRayleigh__;
  }

  function set_betaRayleigh(_: h3d.VectorImpl): h3d.VectorImpl {
    this.betaRayleigh__ = _v;
    return _v;
  }

  function get_betaMie(): h3d.VectorImpl {
    return this.betaMie__;
  }

  function set_betaMie(_: h3d.VectorImpl): h3d.VectorImpl {
    this.betaMie__ = _v;
    return _v;
  }

  function get_sunIntensity(): Float {
    return this.sunIntensity__;
  }

  function set_sunIntensity(_: Float): Float {
    this.sunIntensity__ = _v;
    return _v;
  }

  function get_densityFalloff(): Float {
    return this.densityFalloff__;
  }

  function set_densityFalloff(_: Float): Float {
    this.densityFalloff__ = _v;
    return _v;
  }

  function get_g(): Float {
    return this.g__;
  }

  function set_g(_: Float): Float {
    this.g__ = _v;
    return _v;
  }

  function get_opacityFalloff(): Float {
    return this.opacityFalloff__;
  }

  function set_opacityFalloff(_: Float): Float {
    this.opacityFalloff__ = _v;
    return _v;
  }

  function get_STEPS(): Int {
    return this.STEPS__;
  }

  function set_STEPS(_: Int): Int {
    this.STEPS__ = _v;
    return _v;
  }

  function get_LIGHT_STEPS(): Int {
    return this.LIGHT_STEPS__;
  }

  function set_LIGHT_STEPS(_: Int): Int {
    this.LIGHT_STEPS__ = _v;
    return _v;
  }

  function get_ditheringNoise(): h3d.mat.Texture {
    return this.ditheringNoise__;
  }

  function set_ditheringNoise(_: h3d.mat.Texture): h3d.mat.Texture {
    this.ditheringNoise__ = _v;
    return _v;
  }

  function get_targetSize(): h3d.VectorImpl {
    return this.targetSize__;
  }

  function set_targetSize(_: h3d.VectorImpl): h3d.VectorImpl {
    this.targetSize__ = _v;
    return _v;
  }

  function get_ditheringSize(): h3d.VectorImpl {
    return this.ditheringSize__;
  }

  function set_ditheringSize(_: h3d.VectorImpl): h3d.VectorImpl {
    this.ditheringSize__ = _v;
    return _v;
  }

  function get_ditheringStrength(): Float {
    return this.ditheringStrength__;
  }

  function set_ditheringStrength(_: Float): Float {
    this.ditheringStrength__ = _v;
    return _v;
  }

  function get_HAS_LUT(): Bool {
    return this.HAS_LUT__;
  }

  function set_HAS_LUT(_: Bool): Bool {
    this.constModified = true;
    this.HAS_LUT__ = _v;
    return _v;
  }

  function get_lut(): h3d.mat.Texture {
    return this.lut__;
  }

  function set_lut(_: h3d.mat.Texture): h3d.mat.Texture {
    this.lut__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    if (this.doDiscard__) {
      this.constBits = this.constBits || 1;
    }
    if (this.underWater__) {
      this.constBits = this.constBits || 2;
    }
    if (this.HAS_LUT__) {
      this.constBits = this.constBits || 4;
    }
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.doDiscard__;
        return this.underWater__;
        return this.alpha__;
        return this.atmoHeight__;
        return this.planetRadius__;
        return this.liquidRadius__;
        return this.planetPos__;
        return this.betaRayleigh__;
        return this.betaMie__;
        return this.sunIntensity__;
        return this.densityFalloff__;
        return this.g__;
        return this.opacityFalloff__;
        return this.STEPS__;
        return this.LIGHT_STEPS__;
        return this.ditheringNoise__;
        return this.targetSize__;
        return this.ditheringSize__;
        return this.ditheringStrength__;
        return this.HAS_LUT__;
        return this.lut__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    switch (index) {
      case 2:
        return this.alpha__;
        return this.atmoHeight__;
        return this.planetRadius__;
        return this.liquidRadius__;
        return this.sunIntensity__;
        return this.densityFalloff__;
        return this.g__;
        return this.opacityFalloff__;
        return this.STEPS__;
        return this.LIGHT_STEPS__;
        return this.ditheringStrength__;
    }
    return 0;
  }

  function setParamIndexValue(val: Int, _: Dynamic) {
    switch (index) {
      case 0:
        this.doDiscard__ = val;
      case 1:
        this.underWater__ = val;
      case 2:
        this.alpha__ = val;
      case 3:
        this.atmoHeight__ = val;
      case 4:
        this.planetRadius__ = val;
      case 5:
        this.liquidRadius__ = val;
      case 6:
        this.planetPos__ = val;
      case 7:
        this.betaRayleigh__ = val;
      case 8:
        this.betaMie__ = val;
      case 9:
        this.sunIntensity__ = val;
      case 10:
        this.densityFalloff__ = val;
      case 11:
        this.g__ = val;
      case 12:
        this.opacityFalloff__ = val;
      case 13:
        this.STEPS__ = val;
      case 14:
        this.LIGHT_STEPS__ = val;
      case 15:
        this.ditheringNoise__ = val;
      case 16:
        this.targetSize__ = val;
      case 17:
        this.ditheringSize__ = val;
      case 18:
        this.ditheringStrength__ = val;
      case 19:
        this.HAS_LUT__ = val;
      case 20:
        this.lut__ = val;
    }
  }

  function setParamIndexFloatValue(val: Int, _: Float) {
    switch (index) {
      case 2:
        this.alpha__ = val;
      case 3:
        this.atmoHeight__ = val;
      case 4:
        this.planetRadius__ = val;
      case 5:
        this.liquidRadius__ = val;
      case 9:
        this.sunIntensity__ = val;
      case 10:
        this.densityFalloff__ = val;
      case 11:
        this.g__ = val;
      case 12:
        this.opacityFalloff__ = val;
      case 18:
        this.ditheringStrength__ = val;
    }
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@3348
        writeParam(this, index, type, out, pos);
      case 0:
        if (this.doDiscard__) {
        }
        out[pos << 2] = 0;
      case 1:
        if (this.underWater__) {
        }
        out[pos << 2] = 0;
      case 2:
        out[pos << 2] = this.alpha__;
      case 3:
        out[pos << 2] = this.atmoHeight__;
      case 4:
        out[pos << 2] = this.planetRadius__;
      case 5:
        out[pos << 2] = this.liquidRadius__;
      case 6:
        var v = this.planetPos__;
        reg6++;
        out[pos << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
        reg6++;
        out[reg6 << 2] = v.z;
      case 7:
        v = this.betaRayleigh__;
        reg6++;
        out[reg6 << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
        reg6++;
        out[reg6 << 2] = v.z;
      case 8:
        v = this.betaMie__;
        reg6++;
        out[reg6 << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
        reg6++;
        out[reg6 << 2] = v.z;
      case 9:
        out[reg6 << 2] = this.sunIntensity__;
      case 10:
        out[reg6 << 2] = this.densityFalloff__;
      case 11:
        out[reg6 << 2] = this.g__;
      case 12:
        out[reg6 << 2] = this.opacityFalloff__;
      case 13:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.STEPS__);
      case 14:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.LIGHT_STEPS__);
      case 15:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 16:
        v = this.targetSize__;
        reg6++;
        out[reg6 << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
      case 17:
        v = this.ditheringSize__;
        reg6++;
        out[reg6 << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
      case 18:
        out[reg6 << 2] = this.ditheringStrength__;
      case 19:
        if (this.HAS_LUT__) {
        }
        out[reg6 << 2] = 0;
      case 20:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(prefab.planet.atmosphere.$AtmosphereShaderBase);
    s.shader = this.shader;
    s.doDiscard__ = this.doDiscard__;
    s.underWater__ = this.underWater__;
    s.alpha__ = this.alpha__;
    s.atmoHeight__ = this.atmoHeight__;
    s.planetRadius__ = this.planetRadius__;
    s.liquidRadius__ = this.liquidRadius__;
    s.planetPos__ = this.planetPos__;
    s.betaRayleigh__ = this.betaRayleigh__;
    s.betaMie__ = this.betaMie__;
    s.sunIntensity__ = this.sunIntensity__;
    s.densityFalloff__ = this.densityFalloff__;
    s.g__ = this.g__;
    s.opacityFalloff__ = this.opacityFalloff__;
    s.STEPS__ = this.STEPS__;
    s.LIGHT_STEPS__ = this.LIGHT_STEPS__;
    s.ditheringNoise__ = this.ditheringNoise__;
    s.targetSize__ = this.targetSize__;
    s.ditheringSize__ = this.ditheringSize__;
    s.ditheringStrength__ = this.ditheringStrength__;
    s.HAS_LUT__ = this.HAS_LUT__;
    s.lut__ = this.lut__;
    return s;
  }
}

