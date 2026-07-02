// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.SpotLight extends h3d.scene.pbr.Light {
  var pbr: h3d.shader.pbr.SpotLight;
  var angle: Float;
  var fallOff: Float;
  var cookie: h3d.mat.Texture;
  var lightProj: h3d.Camera;
  var s: h3d.col.Sphere;
  var d: h3d.VectorImpl;

  static function spotLightPrim(): h3d.prim.Polygon {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var p = engine.resCache.get(h3d.scene.pbr.$SpotLight);
    if (p != null) {
      return p;
    }
    var points = new hl.types.ArrayObj@45();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    p = new h3d.prim.Polygon@1556(points, null);
    p.<field15>();
    // set@2567
    engine.resCache.set(h3d.scene.pbr.$SpotLight, p);
    return p;
  }

  static function __constructor__(parent: h3d.scene.pbr.SpotLight, _: h3d.scene.Object) {
    this.d = new h3d.VectorImpl@664(0, 0, 0);
    this.s = new h3d.col.Sphere@953(null, null, null, null);
    this.fallOff = 0;
    this.pbr = new h3d.shader.pbr.SpotLight@1224();
    this.shadows = new h3d.pass.SpotShadowMap@23137(this);
    this.primitive = spotLightPrim();
    this.lightProj = new h3d.Camera@693(null, null, null, null, null, null);
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var sl = if (o == null) {
      new h3d.scene.pbr.SpotLight@1221(null);
    } else {
      o;
    };
    // clone@3908
    // get_range@9261
    // set_range@9262
    // set_angle@9263
    sl.fallOff = this.fallOff;
    sl.cookie = this.cookie;
    // load@4138
    sl.lightProj.load(this.lightProj);
    return sl;
  }

  function get_range(): Float {
    return this.scaleX;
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
    this.lightProj.zFar = v;
    return v;
  }

  function set_angle(_: Float): Float {
    // math_tan@16703
    // get_range@9261
    if (this.scaleY != math_tan(v / 2 * 3.141592653589793 / 180) * this.get_range()) {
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
    this.scaleY = math_tan(v / 2 * 3.141592653589793 / 180) * this.get_range();
    if (this.scaleZ != this.scaleY) {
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
    this.scaleZ = this.scaleY;
    this.lightProj.fovY = v;
    this.angle = v;
    return v;
  }

  function generateLightProj() {
    this.lightProj.pos.x = this.absPos._41;
    this.lightProj.pos.y = this.absPos._42;
    this.lightProj.pos.z = this.absPos._43;
    var ldir.x = this.absPos._11;
    var ldir.y = this.absPos._12;
    var ldir.z = this.absPos._13;
    // math_sqrt@15808
    ldir.x = ldir.x * 1 / math_sqrt(0);
    ldir.y = ldir.y * 1 / math_sqrt(0);
    ldir.z = ldir.z * 1 / math_sqrt(0);
    this.lightProj.target.x = this.absPos._41 + ldir.x;
    this.lightProj.target.y = this.absPos._42 + ldir.y;
    this.lightProj.target.z = this.absPos._43 + ldir.z;
    // update@4123
    this.lightProj.update();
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

  function draw(_: h3d.scene.RenderContext) {
    this.primitive.<field10>(ctx.engine);
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@9255
    this.sync(ctx);
    this.pbr.lightColor__.x = this._color.x;
    this.pbr.lightColor__.y = this._color.y;
    this.pbr.lightColor__.z = this._color.z;
    var power = this.power;
    this.pbr.lightColor__.x = this.pbr.lightColor__.x * power * power;
    this.pbr.lightColor__.y = this.pbr.lightColor__.y * power * power;
    this.pbr.lightColor__.z = this.pbr.lightColor__.z * power * power;
    this.pbr.lightPos__.x = this.absPos._41;
    this.pbr.lightPos__.y = this.absPos._42;
    this.pbr.lightPos__.z = this.absPos._43;
    // math_sqrt@15808
    this.pbr.spotDir__.x = this.absPos._11 * 1 / math_sqrt(0);
    this.pbr.spotDir__.y = this.absPos._12 * 1 / math_sqrt(0);
    this.pbr.spotDir__.z = this.absPos._13 * 1 / math_sqrt(0);
    // math_cos@16700
    this.pbr.angle__ = math_cos(this.angle / 2 * 3.141592653589793 / 180);
    // math_cos@16700
    this.pbr.fallOff__ = math_cos(this.angle / 2 * 3.141592653589793 / 180);
    // get_range@9261
    this.pbr.range__ = this.get_range();
    // get_range@9261
    // get_range@9261
    // get_range@9261
    // get_range@9261
    this.pbr.invLightRange4__ = 1 / this.get_range() * this.get_range() * this.get_range() * this.get_range();
    this.pbr.occlusionFactor__ = this.occlusionFactor;
    if (this.cookie != null) {
      this.pbr.constModified = true;
      this.pbr.useCookie__ = true;
      this.pbr.cookieTex__ = this.cookie;
      // generateLightProj@9264
      this.generateLightProj();
      // load@4183
      this.pbr.lightProj__.load(this.lightProj.m);
    } else {
      this.pbr.constModified = true;
      this.pbr.useCookie__ = false;
    }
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
    // math_sqrt@15808
    this.d.x = this.absPos._11 * 1 / math_sqrt(0);
    this.d.y = this.absPos._12 * 1 / math_sqrt(0);
    this.d.z = this.absPos._13 * 1 / math_sqrt(0);
    // get_range@9261
    this.d.x = this.d.x * this.get_range() / 2;
    this.d.y = this.d.y * this.get_range() / 2;
    this.d.z = this.d.z * this.get_range() / 2;
    this.s.x = this.absPos._41 + this.d.x;
    this.s.y = this.absPos._42 + this.d.y;
    this.s.z = this.absPos._43 + this.d.z;
    // get_range@9261
    this.s.r = this.get_range() / 2;
    // inFrustum@9269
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

class h3d.scene.pbr.$SpotLight extends hl.Class {

  dynamic function spotLightPrim(): h3d.prim.Polygon {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var p = engine.resCache.get(h3d.scene.pbr.$SpotLight);
    if (p != null) {
      return p;
    }
    var points = new hl.types.ArrayObj@45();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    p = new h3d.prim.Polygon@1556(points, null);
    p.<field15>();
    // set@2567
    engine.resCache.set(h3d.scene.pbr.$SpotLight, p);
    return p;
  }

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.d = new h3d.VectorImpl@664(0, 0, 0);
    this.s = new h3d.col.Sphere@953(null, null, null, null);
    this.fallOff = 0;
    this.pbr = new h3d.shader.pbr.SpotLight@1224();
    this.shadows = new h3d.pass.SpotShadowMap@23137(this);
    this.primitive = spotLightPrim();
    this.lightProj = new h3d.Camera@693(null, null, null, null, null, null);
  }
}

