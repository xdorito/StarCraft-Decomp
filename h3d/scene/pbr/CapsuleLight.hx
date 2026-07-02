// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.$CapsuleLight extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.s = new h3d.col.Sphere@953(null, null, null, null);
    this.zNear = 0.02;
    this.length = 1;
    this.radius = 0.5;
    this.pbr = new h3d.shader.pbr.CapsuleLight@21208();
    this.shadows = new h3d.pass.CapsuleShadowMap@22965(this, true);
  }
}

class h3d.scene.pbr.CapsuleLight extends h3d.scene.pbr.Light {
  var pbr: h3d.shader.pbr.CapsuleLight;
  var radius: Float;
  var length: Float;
  var zNear: Float;
  var s: h3d.col.Sphere;

  static function __constructor__(parent: h3d.scene.pbr.CapsuleLight, _: h3d.scene.Object) {
    this.s = new h3d.col.Sphere@953(null, null, null, null);
    this.zNear = 0.02;
    this.length = 1;
    this.radius = 0.5;
    this.pbr = new h3d.shader.pbr.CapsuleLight@21208();
    this.shadows = new h3d.pass.CapsuleShadowMap@22965(this, true);
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var cl = if (o == null) {
      new h3d.scene.pbr.CapsuleLight@21207(null);
    } else {
      o;
    };
    // clone@3908
    cl.radius = this.radius;
    // set_length@28476
    // get_range@28473
    // set_range@28475
    return cl;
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

  function updatePrim() {
    if (this.primitive != null) {
      this.primitive.<field11>();
    }
    this.primitive = new h3d.prim.Capsule@6049(1, this.length / this.scaleX, 16, null);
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
    // updatePrim@28474
    this.updatePrim();
    return v;
  }

  function set_length(_: Float): Float {
    this.length = v;
    // updatePrim@28474
    this.updatePrim();
    return this.length;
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
    // get_range@28473
    var range = 0.0000000001;
    range = this.get_range();
    var power = this.power * 10;
    this.pbr.lightColor__.x = this.pbr.lightColor__.x * power * power;
    this.pbr.lightColor__.y = this.pbr.lightColor__.y * power * power;
    this.pbr.lightColor__.z = this.pbr.lightColor__.z * power * power;
    this.pbr.lightPos__.x = this.absPos._41;
    this.pbr.lightPos__.y = this.absPos._42;
    this.pbr.lightPos__.z = this.absPos._43;
    this.pbr.radius__ = this.radius;
    this.pbr.halfLength__ = this.length * 0.5;
    this.pbr.occlusionFactor__ = this.occlusionFactor;
    // math_sqrt@15808
    this.pbr.left__.x = this.absPos._11 * 1 / math_sqrt(0);
    this.pbr.left__.y = this.absPos._12 * 1 / math_sqrt(0);
    this.pbr.left__.z = this.absPos._13 * 1 / math_sqrt(0);
    var d = range - this.radius;
    this.pbr.invRange4__ = 1 / d * d * d * d;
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
    // get_range@28473
    this.s.r = this.get_range() + this.length;
    // inFrustum@28480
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

