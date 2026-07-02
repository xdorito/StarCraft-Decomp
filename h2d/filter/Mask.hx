// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$Mask extends hl.Class {

  dynamic function __constructor__(maskVisible: h2d.Object, smoothAlpha: other, _: other) {
    maskVisible = if (maskVisible == null) {
      false;
    } else {
      maskVisible;
    };
    smoothAlpha = if (smoothAlpha == null) {
      false;
    } else {
      smoothAlpha;
    };
    // __constructor__@20597
    __constructor__(this, mask);
    this.pass = new h3d.pass.ScreenFx@972(new h2d.filter._Mask.MaskShader@22178(), null);
    // set_maskVisible@20589
    // set_smoothAlpha@20599
  }
}

class h2d.filter._Mask.$MaskShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.smoothAlpha__ = false;
    this.maskMatB__ = new h3d.VectorImpl@664(0, 0, 0);
    this.maskMatA__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@6575
    __constructor__(this);
  }
}

class h2d.filter.Mask extends h2d.filter.AbstractMask {
  var pass: h3d.pass.ScreenFx;

  static function __constructor__(mask: h2d.filter.Mask, maskVisible: h2d.Object, smoothAlpha: other, _: other) {
    maskVisible = if (maskVisible == null) {
      false;
    } else {
      maskVisible;
    };
    smoothAlpha = if (smoothAlpha == null) {
      false;
    } else {
      smoothAlpha;
    };
    // __constructor__@20597
    __constructor__(this, mask);
    this.pass = new h3d.pass.ScreenFx@972(new h2d.filter._Mask.MaskShader@22178(), null);
    // set_maskVisible@20589
    // set_smoothAlpha@20599
  }

  function get_smoothAlpha(): Bool {
    return this.pass.shader.smoothAlpha__;
  }

  function set_smoothAlpha(_: Bool): Bool {
    this.pass.shader.constModified = true;
    this.pass.shader.smoothAlpha__ = v;
    return v;
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    // getMaskTexture@20593
    var mask = this.getMaskTexture(ctx, t);
    if (mask == null) {
      if (this.mask == null) {
        // thrown@23
        throw thrown("Mask filter has no mask object")
      }
      return null;
    }
    // allocTileTarget@3743
    var out = allocTileTarget(ctx.textures, "maskTmp", t, null, null);
    // pushTarget@2552
    pushTarget(ctx.engine, out, null, null, null);
    this.pass.shader.texture__ = t.innerTex;
    // getMaskTexture@20593
    this.pass.shader.mask__ = this.getMaskTexture(ctx, t);
    this.pass.shader.maskMatA__.x = this.maskMatrix.a;
    this.pass.shader.maskMatA__.y = this.maskMatrix.c;
    this.pass.shader.maskMatA__.z = this.maskMatrix.x;
    this.pass.shader.maskMatB__.x = this.maskMatrix.b;
    this.pass.shader.maskMatB__.y = this.maskMatrix.d;
    this.pass.shader.maskMatB__.z = this.maskMatrix.y;
    // render@6564
    this.pass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // fromTexture@8488
    return fromTexture(out);
  }
}

