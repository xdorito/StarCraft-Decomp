// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hrt.prefab.rfx.VolumetricLighting>

static function <none>(c1: Int, c2: Int, f: Float): Int {
  var color1 = new hrt.impl.Color@5256(null, null, null, null);
  color1 = new hrt.impl.Color@5256(c1, true);
  var color2 = new hrt.impl.Color@5256(null, null, null, null);
  color2 = new hrt.impl.Color@5256(c2, true);
  var res.r = 0;
  var res.g = 0;
  var res.b = 0;
  var res.a = 0;
  res.r = 0;
  res.g = 0;
  res.b = 0;
  res.a = 0;
  // math_ceil@621
  res.a = math_ceil(color1.a + f * color2.a - color1.a);
  // math_ceil@621
  res.r = math_ceil(color1.r + f * color2.r - color1.r);
  // math_ceil@621
  res.g = math_ceil(color1.g + f * color2.g - color1.g);
  // math_ceil@621
  res.b = math_ceil(color1.b + f * color2.b - color1.b);
  return res.r << 16 + res.g << 8 + res.b + res.a << 24;
}

static function <none>(f: other, _: Float) {
  f.2.intensity = f.0.intensity + reg1 * f.1.intensity - f.0.intensity;
  f.2.steps = f.0.steps + reg1 * f.1.steps - f.0.steps;
  f.2.mode = f.1.mode;
  f.2.blur = f.0.blur + reg1 * f.1.blur - f.0.blur;
  f.2.blurDepthThreshold = f.0.blurDepthThreshold + reg1 * f.1.blurDepthThreshold - f.0.blurDepthThreshold;
  f.2.startDistance = f.0.startDistance + reg1 * f.1.startDistance - f.0.startDistance;
  f.2.endDistance = f.0.endDistance + reg1 * f.1.endDistance - f.0.endDistance;
  f.2.maxCamDist = f.0.maxCamDist + reg1 * f.1.maxCamDist - f.0.maxCamDist;
  f.2.distanceOpacity = f.0.distanceOpacity + reg1 * f.1.distanceOpacity - f.0.distanceOpacity;
  f.2.ditheringIntensity = f.0.ditheringIntensity + reg1 * f.1.ditheringIntensity - f.0.ditheringIntensity;
  f.2.noiseScale = f.0.noiseScale + reg1 * f.1.noiseScale - f.0.noiseScale;
  f.2.noiseLacunarity = f.0.noiseLacunarity + reg1 * f.1.noiseLacunarity - f.0.noiseLacunarity;
  f.2.noiseSharpness = f.0.noiseSharpness + reg1 * f.1.noiseSharpness - f.0.noiseSharpness;
  f.2.noisePersistence = f.0.noisePersistence + reg1 * f.1.noisePersistence - f.0.noisePersistence;
  f.2.noiseTurmoil = f.0.noiseTurmoil + reg1 * f.1.noiseTurmoil - f.0.noiseTurmoil;
  f.2.noiseOctave = f.0.noiseOctave + reg1 * f.1.noiseOctave - f.0.noiseOctave;
  f.2.fogDensity = f.0.fogDensity + reg1 * f.1.fogDensity - f.0.fogDensity;
  f.2.fogUseNoise = f.0.fogUseNoise + reg1 * f.1.fogUseNoise - f.0.fogUseNoise;
  f.2.fogHeightFalloff = f.0.fogHeightFalloff + reg1 * f.1.fogHeightFalloff - f.0.fogHeightFalloff;
  f.2.fogEnvPower = f.0.fogEnvPower + reg1 * f.1.fogEnvPower - f.0.fogEnvPower;
  f.2.fogBottom = f.0.fogBottom + reg1 * f.1.fogBottom - f.0.fogBottom;
  f.2.fogTop = f.0.fogTop + reg1 * f.1.fogTop - f.0.fogTop;
  f.2.fogEnvColorMult = f.0.fogEnvColorMult + reg1 * f.1.fogEnvColorMult - f.0.fogEnvColorMult;
  f.2.secondFogUseNoise = f.0.secondFogUseNoise + reg1 * f.1.secondFogUseNoise - f.0.secondFogUseNoise;
  f.2.secondFogDensity = f.0.secondFogDensity + reg1 * f.1.secondFogDensity - f.0.secondFogDensity;
  f.2.secondFogHeightFalloff = f.0.secondFogHeightFalloff + reg1 * f.1.secondFogHeightFalloff - f.0.secondFogHeightFalloff;
  f.2.secondFogBottom = f.0.secondFogBottom + reg1 * f.1.secondFogBottom - f.0.secondFogBottom;
  f.2.secondFogTop = f.0.secondFogTop + reg1 * f.1.secondFogTop - f.0.secondFogTop;
  f.2.emissiveIntensity = f.0.emissiveIntensity + reg1 * f.1.emissiveIntensity - f.0.emissiveIntensity;
  // closure : <none>@34929
  var lerpColor = (c1: Int, c2: Int, f: Float) -> {
    var color1 = new hrt.impl.Color@5256(null, null, null, null);
    color1 = new hrt.impl.Color@5256(c1, true);
    var color2 = new hrt.impl.Color@5256(null, null, null, null);
    color2 = new hrt.impl.Color@5256(c2, true);
    var res.r = 0;
    var res.g = 0;
    var res.b = 0;
    var res.a = 0;
    res.r = 0;
    res.g = 0;
    res.b = 0;
    res.a = 0;
    // math_ceil@621
    res.a = math_ceil(color1.a + f * color2.a - color1.a);
    // math_ceil@621
    res.r = math_ceil(color1.r + f * color2.r - color1.r);
    // math_ceil@621
    res.g = math_ceil(color1.g + f * color2.g - color1.g);
    // math_ceil@621
    res.b = math_ceil(color1.b + f * color2.b - color1.b);
    return res.r << 16 + res.g << 8 + res.b + res.a << 24;
  };
  f.2.color = lerpColor(f.0.color, f.1.color, reg1);
  f.2.secondFogColor = lerpColor(f.0.secondFogColor, f.1.secondFogColor, reg1);
  f.2.emissiveColor = lerpColor(f.0.emissiveColor, f.1.emissiveColor, reg1);
  f.2.AFTER_FX = f.1.AFTER_FX;
  f.2.offsetCamHeight = f.1.offsetCamHeight;
  f.2.blend = f.1.blend;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.intensity = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blend = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): <none> {
  return reg0.blend;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.AFTER_FX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Bool {
  return reg0.AFTER_FX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.startDistance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.startDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.endDistance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.endDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.distanceOpacity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.distanceOpacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogEnvPower = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.fogEnvPower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogEnvColorMult = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.fogEnvColorMult;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogDensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.fogDensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogUseNoise = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.fogUseNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogBottom = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.fogBottom;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogTop = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.fogTop;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogHeightFalloff = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.fogHeightFalloff;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.offsetCamHeight = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Bool {
  return reg0.offsetCamHeight;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondFogColor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Int {
  return reg0.secondFogColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondFogDensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.secondFogDensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondFogUseNoise = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.secondFogUseNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondFogBottom = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.secondFogBottom;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondFogTop = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.secondFogTop;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondFogHeightFalloff = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.secondFogHeightFalloff;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.emissiveColor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Int {
  return reg0.emissiveColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.emissiveIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.emissiveIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseOctave = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Int {
  return reg0.noiseOctave;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.noiseScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseTurmoil = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.noiseTurmoil;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noisePersistence = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.noisePersistence;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseLacunarity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.noiseLacunarity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseSharpness = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.noiseSharpness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.steps = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Int {
  return reg0.steps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.blur;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurDepthThreshold = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.blurDepthThreshold;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ditheringIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.ditheringIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxCamDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): Float {
  return reg0.maxCamDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.mode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.VolumetricLighting): other {
  return reg0.mode;
}

