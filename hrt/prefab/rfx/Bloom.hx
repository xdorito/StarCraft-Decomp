// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$BloomTonemap extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

// <failed to decompile class hrt.prefab.rfx.Bloom>

static function <none>(f: other, _: Float) {
  f.2.size = f.0.size + reg1 * f.1.size - f.0.size;
  f.2.threshold = f.0.threshold + reg1 * f.1.threshold - f.0.threshold;
  f.2.intensity = f.0.intensity + reg1 * f.1.intensity - f.0.intensity;
  f.2.blur = f.0.blur + reg1 * f.1.blur - f.0.blur;
  f.2.saturation = f.0.saturation + reg1 * f.1.saturation - f.0.saturation;
  f.2.blurQuality = f.0.blurQuality + reg1 * f.1.blurQuality - f.0.blurQuality;
  f.2.blurLinear = f.0.blurLinear + reg1 * f.1.blurLinear - f.0.blurLinear;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.intensity = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.Bloom): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.threshold = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Bloom): Float {
  return reg0.threshold;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.size = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Bloom): Float {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Bloom): Float {
  return reg0.blur;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.saturation = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Bloom): Float {
  return reg0.saturation;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurQuality = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Bloom): Float {
  return reg0.blurQuality;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurLinear = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Bloom): Float {
  return reg0.blurLinear;
}

