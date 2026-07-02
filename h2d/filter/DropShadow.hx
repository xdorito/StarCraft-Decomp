// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$DropShadow extends hl.Class {

  dynamic function __constructor__(angle: other, color: other, alpha: other, radius: other, gain: other, quality: other, smoothColor: other, _: other) {
    distance = if (distance == null) {
      4;
    } else {
      distance;
    };
    angle = if (angle == null) {
      0.785;
    } else {
      angle;
    };
    color = if (color == null) {
      0;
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
    this.alphaPass = new h3d.mat.Pass@687("", null, null);
    // __constructor__@18349
    __constructor__(this, color, alpha, radius, gain, quality, smoothColor);
    this.distance = distance;
    this.angle = angle;
  }
}

class h2d.filter.DropShadow extends h2d.filter.Glow {
  var distance: Float;
  var angle: Float;
  var alphaPass: h3d.mat.Pass;

  static function __constructor__(distance: h2d.filter.DropShadow, angle: other, color: other, alpha: other, radius: other, gain: other, quality: other, smoothColor: other, _: other) {
    distance = if (distance == null) {
      4;
    } else {
      distance;
    };
    angle = if (angle == null) {
      0.785;
    } else {
      angle;
    };
    color = if (color == null) {
      0;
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
    this.alphaPass = new h3d.mat.Pass@687("", null, null);
    // __constructor__@18349
    __constructor__(this, color, alpha, radius, gain, quality, smoothColor);
    this.distance = distance;
    this.angle = angle;
  }

  function sync(s: h2d.RenderContext, _: h2d.Object) {
    // sync@18314
    this.sync(ctx, s);
    // math_cos@16700
    // math_sin@16701
    this.boundsExtend = this.boundsExtend + math_cos(this.angle) * this.distance;
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    // setParams@18347
    this.setParams();
    // allocTileTarget@3743
    var save = allocTileTarget(ctx.textures, "glowSave", t, null, null);
    // run@18504
    run(t.innerTex, save, [unknown enum variant], null, null, null, null);
    // apply@9335
    this.pass.apply(ctx, save, null);
    // math_cos@16700
    // math_round@16697
    var dx = math_round(math_cos(this.angle) * this.distance);
    // math_sin@16701
    // math_round@16697
    var dy = math_round(math_sin(this.angle) * this.distance);
    // getShader@3478
    this.alphaPass.getShader(h3d.shader.$UVDelta).uvDelta__.x = dx / t.width;
    this.alphaPass.getShader(h3d.shader.$UVDelta).uvDelta__.y = dy / t.height;
    this.alphaPass.getShader(h3d.shader.$UVDelta).uvDelta__.z = 0;
    // run@18504
    run(t.innerTex, save, [unknown enum variant], this.alphaPass, null, null, null);
    // fromTexture@8488
    var ret = fromTexture(save);
    ret.dx = dx;
    ret.dy = dy;
    return ret;
  }
}

