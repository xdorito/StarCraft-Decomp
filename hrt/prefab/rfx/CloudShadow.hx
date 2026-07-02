// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$DirLightWithClouds extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.lightDir__ = new h3d.VectorImpl@664(0, 0, 0);
    this.cameraPosition__ = new h3d.VectorImpl@664(0, 0, 0);
    this.time__ = 0;
    this.distortAmount__ = 0;
    this.distortScale__ = 0;
    this.distortSpeed__ = new h3d.VectorImpl@664(0, 0, 0);
    this.hasDistort__ = false;
    this.rotation__ = new h3d.MatrixImpl@649();
    this.opacity__ = 0;
    this.speed__ = new h3d.VectorImpl@664(0, 0, 0);
    this.scale__ = 0;
    // __constructor__@9286
    __constructor__(this);
  }
}

// <failed to decompile class hrt.prefab.rfx.CloudShadow>

static function <none>(f: other, _: Float) {
  f.2.opacity = f.0.opacity + reg1 * f.1.opacity - f.0.opacity;
  f.2.scale = f.0.scale + reg1 * f.1.scale - f.0.scale;
  f.2.speed = f.0.speed + reg1 * f.1.speed - f.0.speed;
  f.2.angle = f.0.angle + reg1 * f.1.angle - f.0.angle;
  f.2.texturePath = f.1.texturePath;
  // run@30228
  run(f.0.dlwc.clouds__, f.1.dlwc.clouds__, reg1, f.2.dlwc.clouds__);
  // run@30228
  run(f.0.dlwc.distort__, f.1.dlwc.distort__, reg1, f.2.dlwc.distort__);
  f.2.distort = {amount: f.0.distort.amount + reg1 * f.1.distort.amount - f.0.distort.amount, angle: f.0.distort.angle + reg1 * f.1.distort.angle - f.0.distort.angle, path: f.1.distort.path, scale: f.0.distort.scale + reg1 * f.1.distort.scale - f.0.distort.scale, speed: f.0.distort.speed + reg1 * f.1.distort.speed - f.0.distort.speed};
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.opacity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.CloudShadow): Float {
  return reg0.opacity;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.CloudShadow): Float {
  return reg0.scale;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.speed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.CloudShadow): Float {
  return reg0.speed;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.angle = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.CloudShadow): Float {
  return reg0.angle;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.texturePath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.CloudShadow): <none> {
  return reg0.texturePath;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.path = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.path;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.amount = temp.1.get_value();
}

static function <none>(_: other): Float {
  return reg0.amount;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scale = temp.1.get_value();
}

static function <none>(_: other): Float {
  return reg0.scale;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.speed = temp.1.get_value();
}

static function <none>(_: other): Float {
  return reg0.speed;
}

static function <none>(_: other, _: Bool) {
  if (_.0.path == null) {
    _.1.distort = null;
  } else {
    _.1.distort = _.0;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.angle = temp.1.get_value();
}

static function <none>(_: other): Float {
  return reg0.angle;
}

