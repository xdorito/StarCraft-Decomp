// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$VignettingShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.softness__ = 0;
    this.radius__ = 0;
    this.color__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
  }
}

// <failed to decompile class hrt.prefab.rfx.Vignetting>

static function <none>(f: other, _: Float) {
  f.2.color = f.0.color >> 24 && 255 * 1 - reg1 + f.1.color >> 24 && 255 * reg1 << 24 || f.0.color >> 16 && 255 * 1 - reg1 + f.1.color >> 16 && 255 * reg1 << 16 || f.0.color >> 8 && 255 * 1 - reg1 + f.1.color >> 8 && 255 * reg1 << 8 || f.0.color && 255 * 1 - reg1 + f.1.color && 255 * reg1;
  f.2.alpha = f.0.alpha + reg1 * f.1.alpha - f.0.alpha;
  f.2.radius = f.0.radius + reg1 * f.1.radius - f.0.radius;
  f.2.softness = f.0.softness + reg1 * f.1.softness - f.0.softness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.color = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.Vignetting): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.alpha = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Vignetting): Float {
  return reg0.alpha;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Vignetting): Float {
  return reg0.radius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.softness = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.Vignetting): Float {
  return reg0.softness;
}

