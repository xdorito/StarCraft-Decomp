// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$Outline extends hl.Class {

  dynamic function __constructor__(color: other, quality: other, multiplyAlpha: other, _: other) {
    size = if (size == null) {
      4;
    } else {
      size;
    };
    color = if (color == null) {
      0;
    } else {
      color;
    };
    quality = if (quality == null) {
      0.3;
    } else {
      quality;
    };
    multiplyAlpha = if (multiplyAlpha == null) {
      true;
    } else {
      multiplyAlpha;
    };
    this.alpha = 1;
    // __constructor__@6577
    __constructor__(this, new h3d.shader.Outline2D@23093(), null);
    this.size = size;
    this.color = color;
    this.quality = quality;
    this.multiplyAlpha = multiplyAlpha;
  }
}

class h3d.pass.Outline extends h3d.pass.ScreenFx {
  var size: Float;
  var color: Int;
  var alpha: Float;
  var quality: Float;
  var multiplyAlpha: Bool;

  static function __constructor__(size: h3d.pass.Outline, color: other, quality: other, multiplyAlpha: other, _: other) {
    size = if (size == null) {
      4;
    } else {
      size;
    };
    color = if (color == null) {
      0;
    } else {
      color;
    };
    quality = if (quality == null) {
      0.3;
    } else {
      quality;
    };
    multiplyAlpha = if (multiplyAlpha == null) {
      true;
    } else {
      multiplyAlpha;
    };
    this.alpha = 1;
    // __constructor__@6577
    __constructor__(this, new h3d.shader.Outline2D@23093(), null);
    this.size = size;
    this.color = color;
    this.quality = quality;
    this.multiplyAlpha = multiplyAlpha;
  }

  function apply(src: h3d.impl.RenderContext, output: h3d.mat.Texture, _: h3d.mat.Texture) {
    if (output == null) {
      output = src;
    }
    // __add__@21
    // allocTarget@3741
    var tmp = allocTarget(ctx.textures, output.name + "OutlineTmp", output.width, output.height, false, output.format, null);
    this.shader.color__.x = this.color >> 16 && 255 / 255;
    this.shader.color__.y = this.color >> 8 && 255 / 255;
    this.shader.color__.z = this.color && 255 / 255;
    this.shader.color__.w = this.color >> 24 / 255;
    this.shader.color__.w = this.alpha;
    this.shader.size__.x = this.size / output.width;
    this.shader.size__.y = this.size / output.height;
    this.shader.size__.z = 0;
    // max@394
    this.shader.constModified = true;
    this.shader.samples__ = max(this.quality * 100, 1);
    this.shader.constModified = true;
    if (this.multiplyAlpha) {
    }
    this.shader.multiplyAlpha__ = 1;
    this.shader.texture__ = output;
    // get_engine@6559
    // pushTarget@2552
    pushTarget(this.get_engine(), tmp, null, null, null);
    // render@6564
    this.render();
    // get_engine@6559
    // popTarget@2556
    this.get_engine().popTarget();
    this.shader.texture__ = tmp;
    var outDepth = output.depthBuffer;
    output.depthBuffer = null;
    // get_engine@6559
    // pushTarget@2552
    pushTarget(this.get_engine(), output, null, null, null);
    // render@6564
    this.render();
    // get_engine@6559
    // popTarget@2556
    this.get_engine().popTarget();
    output.depthBuffer = outDepth;
  }
}

