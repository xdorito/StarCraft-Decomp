// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.Light extends h3d.scene.Light {
  var _color: h3d.VectorImpl;
  var primitive: h3d.prim.Primitive;
  var power: Float;
  var shadows: h3d.pass.Shadows;
  var isMainLight: Bool;
  var occlusionFactor: Float;
  var enableForward: Bool;

  static function __constructor__(shader: h3d.scene.pbr.Light, parent: hxsl.Shader, _: h3d.scene.Object) {
    this.enableForward = true;
    this.occlusionFactor = 0;
    this.isMainLight = false;
    this.power = 1;
    // __constructor__@4093
    __constructor__(this, shader, parent);
    this._color = new h3d.VectorImpl@664(1, 1, 1);
    if (this.shadows == null) {
      this.shadows = new h3d.pass.Shadows@1217(this);
    }
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    if (this.shadows != null) {
      this.shadows.name();
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (this.isMainLight) {
      // set@3726
      ctx.globals.set("mainLightColor", this._color);
      // set@3726
      ctx.globals.set("mainLightPower", this.power);
      // set@3726
      ctx.globals.set("mainLightPos", new h3d.VectorImpl@664(this.absPos._41, this.absPos._42, this.absPos._43));
    } else {
      // math_sqrt@15808
    }
    new h3d.VectorImpl@664(this.absPos._11, this.absPos._12, this.absPos._13).x = new h3d.VectorImpl@664(this.absPos._11, this.absPos._12, this.absPos._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(this.absPos._11, this.absPos._12, this.absPos._13).y = new h3d.VectorImpl@664(this.absPos._11, this.absPos._12, this.absPos._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(this.absPos._11, this.absPos._12, this.absPos._13).z = new h3d.VectorImpl@664(this.absPos._11, this.absPos._12, this.absPos._13).z * 1 / math_sqrt(0);
    // set@3726
    ctx.globals.set("mainLightDir", new h3d.VectorImpl@664(this.absPos._11, this.absPos._12, this.absPos._13));
    // set@3726
    ctx.globals.set("mainLightShadowMap", this.shadows.staticTexture());
    // set@3726
    ctx.globals.set("mainLightViewProj", this.shadows.format());
  }

  function get_color(): h3d.VectorImpl {
    return this._color;
  }

  function set_color(_: h3d.VectorImpl): h3d.VectorImpl {
    this._color = v;
    return v;
  }

  function inFrustum(_: h3d.col.Frustum): Bool {
    return true;
  }
}

class h3d.scene.pbr.$Light extends hl.Class {

  dynamic function __constructor__(parent: hxsl.Shader, _: h3d.scene.Object) {
    this.enableForward = true;
    this.occlusionFactor = 0;
    this.isMainLight = false;
    this.power = 1;
    // __constructor__@4093
    __constructor__(this, shader, parent);
    this._color = new h3d.VectorImpl@664(1, 1, 1);
    if (this.shadows == null) {
      this.shadows = new h3d.pass.Shadows@1217(this);
    }
  }
}

