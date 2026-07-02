// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$BillboardShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.scale__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.l3d.$BillboardObj extends hl.Class {

  dynamic function __constructor__(parent: h3d.mat.Texture, _: h3d.scene.Object) {
    this.billboardScale = 1;
    var shape = Quad(0);
    var cache = getPrimCache();
    // get@13570
    this.prim = cache.get(shape);
    if (this.prim == null) {
      // createPrimitive@20961
      this.prim = createPrimitive(shape);
    }
    // __constructor__@4413
    __constructor__(this, this.prim, null, parent);
    this.shader = new hrt.prefab.l3d.BillboardShader@25554();
    // addShader@3472
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // setPassName@3465
    this.material.passes.setPassName("afterTonemapping");
    // set_texture@31410
  }
}

class hrt.prefab.l3d.BillboardObj extends h3d.scene.Mesh {
  var prim: h3d.prim.Polygon;
  var shader: hrt.prefab.l3d.BillboardShader;
  var billboardScale: Float;

  static function __constructor__(tile: hrt.prefab.l3d.BillboardObj, parent: h3d.mat.Texture, _: h3d.scene.Object) {
    this.billboardScale = 1;
    var shape = Quad(0);
    var cache = getPrimCache();
    // get@13570
    this.prim = cache.get(shape);
    if (this.prim == null) {
      // createPrimitive@20961
      this.prim = createPrimitive(shape);
    }
    // __constructor__@4413
    __constructor__(this, this.prim, null, parent);
    this.shader = new hrt.prefab.l3d.BillboardShader@25554();
    // addShader@3472
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // setPassName@3465
    this.material.passes.setPassName("afterTonemapping");
    // set_texture@31410
  }

  function set_texture(_: h3d.mat.Texture): h3d.mat.Texture {
    // set_texture@4578
    return this.material.set_texture(tex);
  }

  function get_texture(): h3d.mat.Texture {
    // get_texture@4577
    return this.material.get_texture();
  }

  function set_color(_: h3d.Vector4Impl): h3d.Vector4Impl {
    this.material.mshader.color__ = col;
    return col;
  }

  function get_color(): h3d.Vector4Impl {
    return this.material.mshader.color__;
  }

  function sync(_: h3d.scene.RenderContext) {
    this.shader.scale__ = this.billboardScale;
    // sync@3931
    this.sync(ctx);
  }

  function getMaterials(recursive: hl.types.ArrayObj, _: other): hl.types.ArrayObj {
    recursive = if (recursive == null) {
      true;
    } else {
      recursive;
    };
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }
}

