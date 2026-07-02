// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$Blur extends hl.Class {

  dynamic function __constructor__(gain: other, quality: other, linear: other, _: other) {
    radius = if (radius == null) {
      1;
    } else {
      radius;
    };
    gain = if (gain == null) {
      1;
    } else {
      gain;
    };
    quality = if (quality == null) {
      1;
    } else {
      quality;
    };
    linear = if (linear == null) {
      0;
    } else {
      linear;
    };
    // __constructor__@3853
    __constructor__(this);
    this.pass = new h3d.pass.Blur@1219(radius, gain, linear, quality);
  }
}

class h2d.filter.Blur extends h2d.filter.Filter {
  var pass: h3d.pass.Blur;

  static function __constructor__(radius: h2d.filter.Blur, gain: other, quality: other, linear: other, _: other) {
    radius = if (radius == null) {
      1;
    } else {
      radius;
    };
    gain = if (gain == null) {
      1;
    } else {
      gain;
    };
    quality = if (quality == null) {
      1;
    } else {
      quality;
    };
    linear = if (linear == null) {
      0;
    } else {
      linear;
    };
    // __constructor__@3853
    __constructor__(this);
    this.pass = new h3d.pass.Blur@1219(radius, gain, linear, quality);
  }

  function get_quality(): Float {
    return this.pass.quality;
  }

  function set_quality(_: Float): Float {
    // set_quality@9329
    return this.pass.set_quality(v);
  }

  function get_radius(): Float {
    return this.pass.radius;
  }

  function set_radius(_: Float): Float {
    // set_radius@9328
    return this.pass.set_radius(v);
  }

  function get_gain(): Float {
    return this.pass.gain;
  }

  function set_gain(_: Float): Float {
    // set_gain@9330
    return this.pass.set_gain(v);
  }

  function get_linear(): Float {
    return this.pass.linear;
  }

  function set_linear(_: Float): Float {
    // set_linear@9331
    return this.pass.set_linear(v);
  }

  function sync(s: h2d.RenderContext, _: h2d.Object) {
    // math_ceil@621
    this.boundsExtend = math_ceil(this.pass.radius) * 2;
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    var out = t.innerTex;
    var old = out.filter;
    // set_filter@2623
    // apply@9335
    this.pass.apply(ctx, out, null);
    // set_filter@2623
    return t;
  }
}

