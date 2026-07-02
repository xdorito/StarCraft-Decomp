// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$Outline extends hl.Class {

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
    // __constructor__@3853
    __constructor__(this);
    this.pass = new h3d.pass.Outline@11301(size, color, quality, multiplyAlpha);
  }
}

class h2d.filter.Outline extends h2d.filter.Filter {
  var pass: h3d.pass.Outline;

  static function __constructor__(size: h2d.filter.Outline, color: other, quality: other, multiplyAlpha: other, _: other) {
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
    // __constructor__@3853
    __constructor__(this);
    this.pass = new h3d.pass.Outline@11301(size, color, quality, multiplyAlpha);
  }

  function get_alpha(): Float {
    return this.pass.alpha;
  }

  function set_alpha(_: Float): Float {
    this.pass.alpha = v;
    return v;
  }

  function get_size(): Float {
    return this.pass.size;
  }

  function set_size(_: Float): Float {
    this.pass.size = v;
    return v;
  }

  function get_color(): Int {
    return this.pass.color;
  }

  function set_color(_: Int): Int {
    this.pass.color = v;
    return v;
  }

  function get_quality(): Float {
    return this.pass.quality;
  }

  function set_quality(_: Float): Float {
    this.pass.quality = v;
    return v;
  }

  function get_multiplyAlpha(): Bool {
    return this.pass.multiplyAlpha;
  }

  function set_multiplyAlpha(_: Bool): Bool {
    this.pass.multiplyAlpha = v;
    return v;
  }

  function sync(s: h2d.RenderContext, _: h2d.Object) {
    this.boundsExtend = this.pass.size * 2;
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    var out = t.innerTex;
    var old = out.filter;
    // set_filter@2623
    // apply@18402
    this.pass.apply(ctx, out, null);
    // set_filter@2623
    return t;
  }
}

