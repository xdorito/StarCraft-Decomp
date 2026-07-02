// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.$ToneMapping extends hl.Class {

  dynamic function __constructor__(_: other) {
    // __constructor__@3853
    __constructor__(this);
    this.shader = new h3d.shader.pbr.ToneMapping@17999();
    // set_gamma@26159
    this.pass = new h3d.pass.ScreenFx@972(this.shader, null);
  }
}

class h2d.filter.ToneMapping extends h2d.filter.Filter {
  var pass: h3d.pass.ScreenFx;
  var shader: h3d.shader.pbr.ToneMapping;

  static function __constructor__(g: h2d.filter.ToneMapping, _: other) {
    // __constructor__@3853
    __constructor__(this);
    this.shader = new h3d.shader.pbr.ToneMapping@17999();
    // set_gamma@26159
    this.pass = new h3d.pass.ScreenFx@972(this.shader, null);
  }

  function get_gamma(): Float {
    return this.shader.gamma;
  }

  function set_gamma(_: Float): Float {
    // set_gamma@26159
    return this.shader.set_gamma(v);
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    // allocTileTarget@3743
    var tout = allocTileTarget(ctx.textures, "toneMappingOut", t, null, null);
    // pushTarget@2552
    pushTarget(ctx.engine, tout, null, null, null);
    this.shader.hdrTexture__ = t.innerTex;
    // render@6564
    this.pass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // fromTexture@8488
    return fromTexture(tout);
  }
}

