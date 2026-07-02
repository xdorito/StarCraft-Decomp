// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$Glow extends hl.Class {

  dynamic function __constructor__(alpha: other, radius: other, gain: other, quality: other, smoothColor: other, _: other) {
    color = if (color == null) {
      16777215;
    } else {
      color;
    };
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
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
    smoothColor = if (smoothColor == null) {
      false;
    } else {
      smoothColor;
    };
    // __constructor__@18316
    __constructor__(this, radius, gain, quality, null);
    this.color = color;
    this.alpha = alpha;
    this.smoothColor = smoothColor;
    this.pass.shader.constModified = true;
    this.pass.shader.hasFixedColor__ = true;
  }
}

class h2d.filter.Glow extends h2d.filter.Blur {
  var color: Int;
  var alpha: Float;
  var knockout: Bool;
  var smoothColor: Bool;

  static function __constructor__(color: h2d.filter.Glow, alpha: other, radius: other, gain: other, quality: other, smoothColor: other, _: other) {
    color = if (color == null) {
      16777215;
    } else {
      color;
    };
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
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
    smoothColor = if (smoothColor == null) {
      false;
    } else {
      smoothColor;
    };
    // __constructor__@18316
    __constructor__(this, radius, gain, quality, null);
    this.color = color;
    this.alpha = alpha;
    this.smoothColor = smoothColor;
    this.pass.shader.constModified = true;
    this.pass.shader.hasFixedColor__ = true;
  }

  function setParams() {
    this.pass.shader.fixedColor__.x = this.color >> 16 && 255 / 255;
    this.pass.shader.fixedColor__.y = this.color >> 8 && 255 / 255;
    this.pass.shader.fixedColor__.z = this.color && 255 / 255;
    this.pass.shader.fixedColor__.w = this.color >> 24 / 255;
    if (this.smoothColor) {
    }
    this.pass.shader.fixedColor__.w = this.alpha;
    this.pass.shader.constModified = true;
    this.pass.shader.smoothFixedColor__ = this.smoothColor;
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    // setParams@18347
    this.setParams();
    var tex = t.innerTex;
    var old = tex.filter;
    // allocTileTarget@3743
    var save = allocTileTarget(ctx.textures, "glowSave", t, null, null);
    // run@18504
    run(tex, save, [unknown enum variant], null, null, null, null);
    // set_filter@2623
    // apply@9335
    this.pass.apply(ctx, tex, null);
    // set_filter@2623
    if (this.knockout) {
      // run@18504
      run(save, tex, [unknown enum variant], null, null, null, null);
    } else {
      // run@18504
      run(save, tex, [unknown enum variant], null, null, null, null);
    }
    return t;
  }
}

