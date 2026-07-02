// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.filter.ColorMatrix extends h2d.filter.Filter {
  var pass: h3d.pass.ColorMatrix;

  static function grayed(): h2d.filter.ColorMatrix {
    var m = new h3d.MatrixImpl@649();
    // identity@4147
    m.identity();
    // colorSaturate@4190
    m.colorSaturate(-1);
    return new h2d.filter.ColorMatrix@1095(m);
  }

  static function __constructor__(m: h2d.filter.ColorMatrix, _: h3d.MatrixImpl) {
    // __constructor__@3853
    __constructor__(this);
    this.pass = new h3d.pass.ColorMatrix@1096(m);
    this.pass.shader.constModified = true;
    this.pass.shader.useAlpha__ = true;
  }

  function get_matrix(): h3d.MatrixImpl {
    return this.pass.shader.matrix__;
  }

  function set_matrix(_: h3d.MatrixImpl): h3d.MatrixImpl {
    this.pass.shader.matrix__ = m;
    return m;
  }

  function draw(t: h2d.RenderContext, _: h2d.Tile): h2d.Tile {
    // allocTileTarget@3743
    var tout = allocTileTarget(ctx.textures, "colorMatrixOut", t, null, null);
    // apply@11074
    apply(this.pass, t.innerTex, tout, null, null);
    // fromTexture@8488
    return fromTexture(tout);
  }
}

class h2d.filter.$ColorMatrix extends hl.Class {

  dynamic function grayed(): h2d.filter.ColorMatrix {
    var m = new h3d.MatrixImpl@649();
    // identity@4147
    m.identity();
    // colorSaturate@4190
    m.colorSaturate(-1);
    return new h2d.filter.ColorMatrix@1095(m);
  }

  dynamic function __constructor__(_: h3d.MatrixImpl) {
    // __constructor__@3853
    __constructor__(this);
    this.pass = new h3d.pass.ColorMatrix@1096(m);
    this.pass.shader.constModified = true;
    this.pass.shader.useAlpha__ = true;
  }
}

