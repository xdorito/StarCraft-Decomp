// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.clouds.$FarCloudsObject extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    var prim = new h3d.prim.Sphere@4977(1, 30, 30, null);
    prim = new h3d.prim.Sphere@4977();
    // addUVs@23885
    prim.addUVs();
    // __constructor__@4413
    __constructor__(this, prim, null, parent);
    this.shader = new prefab.planet.clouds.FarCloudsShader@34309();
    // setPassName@3465
    this.material.passes.setPassName("farClouds");
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_depthTest@3497
    // set_culling@3494
    // set_depthWrite@3495
    // addShader@3472
    // set_castShadows@4571
  }
}

class prefab.planet.clouds.FarCloudsObject extends h3d.scene.Mesh {
  var shader: prefab.planet.clouds.FarCloudsShader;
  var planetObject: prefab.planet.PlanetObject;

  static function __constructor__(parent: prefab.planet.clouds.FarCloudsObject, _: h3d.scene.Object) {
    var prim = new h3d.prim.Sphere@4977(1, 30, 30, null);
    prim = new h3d.prim.Sphere@4977();
    // addUVs@23885
    prim.addUVs();
    // __constructor__@4413
    __constructor__(this, prim, null, parent);
    this.shader = new prefab.planet.clouds.FarCloudsShader@34309();
    // setPassName@3465
    this.material.passes.setPassName("farClouds");
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_depthTest@3497
    // set_culling@3494
    // set_depthWrite@3495
    // addShader@3472
    // set_castShadows@4571
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (this.planetObject != null) {
    }
    if (false) {
      this.flags = this.flags || 2;
    } else {
      this.flags = this.flags && 2 ^ -1;
    }
    if (this.planetObject != null) {
      this.shader.alpha__ = 1 - this.planetObject.planetShader.flattenHeight__;
      this.shader.planetRadius__ = this.planetObject.radius;
    }
  }

  function emit(_: h3d.scene.RenderContext) {
    if (getCloudsQuality() == 0) {
      return;
    }
    // emit@4400
    this.emit(ctx);
  }
}

