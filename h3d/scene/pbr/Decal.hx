// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.$Decal extends hl.Class {

  dynamic function __constructor__(material: h3d.prim.Primitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    // __constructor__@4413
    __constructor__(this, primitive, material, parent);
  }
}

class h3d.scene.pbr.Decal extends h3d.scene.Mesh {

  static function __constructor__(primitive: h3d.scene.pbr.Decal, material: h3d.prim.Primitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    // __constructor__@4413
    __constructor__(this, primitive, material, parent);
  }

  function emit(_: h3d.scene.RenderContext) {
    // emit@4400
    this.emit(ctx);
    if (ctx.visibleFlag) {
      // getShader@3478
      var shader = this.material.passes.getShader(h3d.shader.pbr.$DecalPBR);
      if (shader != null) {
        // getAbsPos@3919
        var absPos = this.getAbsPos();
        shader.normal__.x = absPos._31;
        shader.normal__.y = absPos._32;
        shader.normal__.z = absPos._33;
        shader.tangent__.x = absPos._21;
        shader.tangent__.y = absPos._22;
        shader.tangent__.z = absPos._23;
      }
    }
  }
}

