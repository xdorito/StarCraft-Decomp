// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$SaoMerge extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.materialOcclusionChannel__ = [unknown enum variant];
    this.materialOcclusionIntensity__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

// <failed to decompile class hrt.prefab.rfx.Sao>

static function <none>(f: other, _: Float) {
  f.2.size = f.0.size + reg1 * f.1.size - f.0.size;
  f.2.blur = f.0.blur + reg1 * f.1.blur - f.0.blur;
  f.2.blurQuality = f.0.blurQuality + reg1 * f.1.blurQuality - f.0.blurQuality;
  f.2.noiseScale = f.0.noiseScale + reg1 * f.1.noiseScale - f.0.noiseScale;
  f.2.samples = f.0.samples + reg1 * f.1.samples - f.0.samples;
  f.2.radius = f.0.radius + reg1 * f.1.radius - f.0.radius;
  f.2.intensity = f.0.intensity + reg1 * f.1.intensity - f.0.intensity;
  f.2.bias = f.0.bias + reg1 * f.1.bias - f.0.bias;
  f.2.microIntensity = f.0.microIntensity + reg1 * f.1.microIntensity - f.0.microIntensity;
  f.2.useWorldUV = f.1.useWorldUV;
  f.2.noiseTexturePath = f.1.noiseTexturePath;
  f.2.USE_START_FADE = f.1.USE_START_FADE;
  f.2.startFadeStart = f.0.startFadeStart + reg1 * f.1.startFadeStart - f.0.startFadeStart;
  f.2.startFadeEnd = f.0.startFadeEnd + reg1 * f.1.startFadeEnd - f.0.startFadeEnd;
  f.2.USE_FADE = f.1.USE_FADE;
  f.2.fadeStart = f.0.fadeStart + reg1 * f.1.fadeStart - f.0.fadeStart;
  f.2.fadeEnd = f.0.fadeEnd + reg1 * f.1.fadeEnd - f.0.fadeEnd;
  f.2.useScalableBias = f.1.useScalableBias;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.intensity = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.radius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.bias = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.bias;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useScalableBias = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Bool {
  return reg0.useScalableBias;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.size = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.samples = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Int {
  return reg0.samples;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.microIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.microIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.noiseScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useWorldUV = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Bool {
  return reg0.useWorldUV;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseTexturePath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): <none> {
  return reg0.noiseTexturePath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.blur;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurQuality = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.blurQuality;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.USE_START_FADE = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Bool {
  return reg0.USE_START_FADE;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.startFadeStart = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.startFadeStart;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.startFadeEnd = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.startFadeEnd;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.USE_FADE = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Bool {
  return reg0.USE_FADE;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fadeStart = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.fadeStart;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fadeEnd = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sao): Float {
  return reg0.fadeEnd;
}

