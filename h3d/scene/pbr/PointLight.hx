// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.$PointLight extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.s = new h3d.col.Sphere@953(null, null, null, null);
    this.zNear = 0.02;
    this.size = 0;
    this.pbr = new h3d.shader.pbr.PointLight@20449();
    this.shadows = new h3d.pass.PointShadowMap@23110(this, true);
    this.primitive = defaultUnitSphere();
  }
}

class h3d.scene.pbr.PointLight extends h3d.scene.pbr.Light {
  var pbr: h3d.shader.pbr.PointLight;
  var size: Float;
  var zNear: Float;
  var s: h3d.col.Sphere;

  static function __constructor__(parent: h3d.scene.pbr.PointLight, _: h3d.scene.Object) {
    this.s = new h3d.col.Sphere@953(null, null, null, null);
    this.zNear = 0.02;
    this.size = 0;
    this.pbr = new h3d.shader.pbr.PointLight@20449();
    this.shadows = new h3d.pass.PointShadowMap@23110(this, true);
    this.primitive = defaultUnitSphere();
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var pl = if (o == null) {
      new h3d.scene.pbr.PointLight@23115(null);
    } else {
      o;
    };
    // clone@3908
    pl.size = this.size;
    // get_range@26523
    // set_range@26524
    return pl;
  }

  function get_range(): Float {
    var minScale = 1;
    var p = this.parent;
    while (p != null) {
      minScale = minScale * p.scaleX;
      p = p.parent;
    }
    return this.scaleX * minScale;
  }

  function set_range(_: Float): Float {
    if (this.scaleX != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleX = v;
    if (this.scaleY != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleY = v;
    if (this.scaleZ != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleZ = v;
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
    return v;
  }

  function draw(_: h3d.scene.RenderContext) {
    this.primitive.<field10>(ctx.engine);
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@9255
    this.sync(ctx);
    this.pbr.lightColor__.x = this._color.x;
    this.pbr.lightColor__.y = this._color.y;
    this.pbr.lightColor__.z = this._color.z;
    // get_range@26523
    var range = 0.0000000001;
    range = this.get_range();
    var size = range;
    size = this.size;
    var power = this.power * 10;
    this.pbr.lightColor__.x = this.pbr.lightColor__.x * power * power;
    this.pbr.lightColor__.y = this.pbr.lightColor__.y * power * power;
    this.pbr.lightColor__.z = this.pbr.lightColor__.z * power * power;
    this.pbr.lightPos__.x = this.absPos._41;
    this.pbr.lightPos__.y = this.absPos._42;
    this.pbr.lightPos__.z = this.absPos._43;
    this.pbr.invLightRange4__ = 1 / size * size * size * size;
    this.pbr.pointSize__ = size;
    this.pbr.occlusionFactor__ = this.occlusionFactor;
  }

  function emit(_: h3d.scene.RenderContext) {
    if (ctx.computingStatic) {
      // emit@4091
      this.emit(ctx);
      return;
    }
    if (ctx.pbrLightPass == null) {
      // thrown@23
      throw thrown("Rendering a pbr light require a PBR compatible scene renderer")
    }
    this.s.x = this.absPos._41;
    this.s.y = this.absPos._42;
    this.s.z = this.absPos._43;
    // get_range@26523
    this.s.r = this.get_range();
    // inFrustum@26528
    if (!this.inFrustum(ctx.camera.frustum)) {
      return;
    }
    // emit@4091
    this.emit(ctx);
    // emitPass@4033
  }

  function inFrustum(_: h3d.col.Frustum): Bool {
    // hasSphere@4208
    return frustum.hasSphere(this.s);
  }
}

