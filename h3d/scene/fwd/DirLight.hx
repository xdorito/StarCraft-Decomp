// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.fwd.$DirLight extends hl.Class {

  dynamic function __constructor__(parent: h3d.VectorImpl, _: h3d.scene.Object) {
    this.dshader = new h3d.shader.DirLight@23629();
    // __constructor__@30606
    __constructor__(this, this.dshader, parent);
    this.priority = 100;
    if (dir != null) {
      // setDirection@3950
      this.setDirection(dir, null);
    }
  }
}

class h3d.scene.fwd.DirLight extends h3d.scene.fwd.Light {
  var dshader: h3d.shader.DirLight;

  static function __constructor__(dir: h3d.scene.fwd.DirLight, parent: h3d.VectorImpl, _: h3d.scene.Object) {
    this.dshader = new h3d.shader.DirLight@23629();
    // __constructor__@30606
    __constructor__(this, this.dshader, parent);
    this.priority = 100;
    if (dir != null) {
      // setDirection@3950
      this.setDirection(dir, null);
    }
  }

  function get_color(): h3d.VectorImpl {
    return this.dshader.color__;
  }

  function set_color(_: h3d.VectorImpl): h3d.VectorImpl {
    this.dshader.color__ = v;
    return v;
  }

  function get_enableSpecular(): Bool {
    return this.dshader.enableSpecular__;
  }

  function set_enableSpecular(_: Bool): Bool {
    this.dshader.constModified = true;
    this.dshader.enableSpecular__ = b;
    return b;
  }

  function getShadowDirection(_: h3d.VectorImpl): h3d.VectorImpl {
    if (v == null) {
      v = new h3d.VectorImpl@664(0, 0, 0);
    }
    // math_sqrt@15808
    v.x = this.absPos._11 * 1 / math_sqrt(0);
    v.y = this.absPos._12 * 1 / math_sqrt(0);
    v.z = this.absPos._13 * 1 / math_sqrt(0);
    return v;
  }

  function emit(_: h3d.scene.RenderContext) {
    // math_sqrt@15808
    this.dshader.direction__.x = this.absPos._11 * 1 / math_sqrt(0);
    this.dshader.direction__.y = this.absPos._12 * 1 / math_sqrt(0);
    this.dshader.direction__.z = this.absPos._13 * 1 / math_sqrt(0);
    // math_sqrt@15808
    this.dshader.direction__.x = this.dshader.direction__.x * 1 / math_sqrt(0);
    this.dshader.direction__.y = this.dshader.direction__.y * 1 / math_sqrt(0);
    this.dshader.direction__.z = this.dshader.direction__.z * 1 / math_sqrt(0);
    // emit@4091
    this.emit(ctx);
  }
}

