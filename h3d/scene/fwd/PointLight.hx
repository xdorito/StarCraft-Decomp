// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.fwd.$PointLight extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.pshader = new h3d.shader.PointLight@23648();
    // __constructor__@30606
    __constructor__(this, this.pshader, parent);
  }
}

class h3d.scene.fwd.PointLight extends h3d.scene.fwd.Light {
  var pshader: h3d.shader.PointLight;

  static function __constructor__(parent: h3d.scene.fwd.PointLight, _: h3d.scene.Object) {
    this.pshader = new h3d.shader.PointLight@23648();
    // __constructor__@30606
    __constructor__(this, this.pshader, parent);
  }

  function get_color(): h3d.VectorImpl {
    return this.pshader.color__;
  }

  function set_color(_: h3d.VectorImpl): h3d.VectorImpl {
    this.pshader.color__ = v;
    return v;
  }

  function get_enableSpecular(): Bool {
    return this.pshader.enableSpecular__;
  }

  function set_enableSpecular(_: Bool): Bool {
    this.pshader.constModified = true;
    this.pshader.enableSpecular__ = b;
    return b;
  }

  function get_params(): h3d.VectorImpl {
    return this.pshader.params__;
  }

  function set_params(_: h3d.VectorImpl): h3d.VectorImpl {
    this.pshader.params__ = p;
    return p;
  }

  function emit(_: h3d.scene.RenderContext) {
    // get_color@30642
    // get_color@30642
    // get_color@30642
    var lum = this.get_color().z;
    lum = this.get_color().x;
    var p = this.pshader.params__;
    if (p.z == 0) {
      this.cullingDistance = lum * 128 - p.x / p.y;
    } else {
      var delta = p.y * p.y - 4 * p.z * p.x - lum * 128;
      // math_sqrt@15808
      this.cullingDistance = p.y + math_sqrt(delta) / 2 * p.z;
    }
    this.pshader.lightPosition__.x = this.absPos._41;
    this.pshader.lightPosition__.y = this.absPos._42;
    this.pshader.lightPosition__.z = this.absPos._43;
    // emit@4091
    this.emit(ctx);
  }
}

