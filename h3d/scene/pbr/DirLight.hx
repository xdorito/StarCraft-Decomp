// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.$DirLight extends hl.Class {

  dynamic function __constructor__(parent: h3d.VectorImpl, cascade: h3d.scene.Object, _: other) {
    this.pbr = new h3d.shader.pbr.DirLight@10396();
    if (cascade) {
    }
    this.shadows = new h3d.pass.DirShadowMap@17062(this);
    // __constructor__@9259
    __constructor__(this, this.pbr, parent);
    if (dir != null) {
      // setDirection@3950
      this.setDirection(dir, null);
    }
  }
}

class h3d.scene.pbr.DirLight extends h3d.scene.pbr.Light {
  var pbr: h3d.shader.pbr.DirLight;

  static function __constructor__(dir: h3d.scene.pbr.DirLight, parent: h3d.VectorImpl, cascade: h3d.scene.Object, _: other) {
    this.pbr = new h3d.shader.pbr.DirLight@10396();
    if (cascade) {
    }
    this.shadows = new h3d.pass.DirShadowMap@17062(this);
    // __constructor__@9259
    __constructor__(this, this.pbr, parent);
    if (dir != null) {
      // setDirection@3950
      this.setDirection(dir, null);
    }
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var dl = if (o == null) {
      new h3d.scene.pbr.DirLight@10395(null, null, null);
    } else {
      o;
    };
    // clone@3908
    return dl;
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
    this.pbr.lightColor__.x = this._color.x;
    this.pbr.lightColor__.y = this._color.y;
    this.pbr.lightColor__.z = this._color.z;
    this.pbr.lightColor__.x = this.pbr.lightColor__.x * this.power * this.power;
    this.pbr.lightColor__.y = this.pbr.lightColor__.y * this.power * this.power;
    this.pbr.lightColor__.z = this.pbr.lightColor__.z * this.power * this.power;
    // math_sqrt@15808
    this.pbr.lightDir__.x = this.absPos._11 * 1 / math_sqrt(0);
    this.pbr.lightDir__.y = this.absPos._12 * 1 / math_sqrt(0);
    this.pbr.lightDir__.z = this.absPos._13 * 1 / math_sqrt(0);
    this.pbr.lightDir__.x = this.pbr.lightDir__.x * -1;
    this.pbr.lightDir__.y = this.pbr.lightDir__.y * -1;
    this.pbr.lightDir__.z = this.pbr.lightDir__.z * -1;
    // math_sqrt@15808
    this.pbr.lightDir__.x = this.pbr.lightDir__.x * 1 / math_sqrt(0);
    this.pbr.lightDir__.y = this.pbr.lightDir__.y * 1 / math_sqrt(0);
    this.pbr.lightDir__.z = this.pbr.lightDir__.z * 1 / math_sqrt(0);
    this.pbr.occlusionFactor__ = this.occlusionFactor;
    // emit@4091
    this.emit(ctx);
  }
}

