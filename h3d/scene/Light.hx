// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$Light extends hl.Class {

  dynamic function __constructor__(parent: hxsl.Shader, _: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
    this.shader = shader;
  }
}

class h3d.scene.Light extends h3d.scene.Object {
  var shader: hxsl.Shader;
  var next: h3d.scene.Light;

  static function __constructor__(shader: h3d.scene.Light, parent: hxsl.Shader, _: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
    this.shader = shader;
  }

  function get_color(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(0, 0, 0);
  }

  function set_color(_: h3d.VectorImpl): h3d.VectorImpl {
    return v;
  }

  function emit(_: h3d.scene.RenderContext) {
    // emitLight@4038
    ctx.emitLight(this);
  }

  function getShadowDirection(_: h3d.VectorImpl): h3d.VectorImpl {
    return null;
  }
}

