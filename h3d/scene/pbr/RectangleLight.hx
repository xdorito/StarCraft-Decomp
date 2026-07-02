// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.$RectangleLight extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.d = new h3d.VectorImpl@664(0, 0, 0);
    this.s = new h3d.col.Sphere@953(null, null, null, null);
    this.fallOff = 1;
    this.range = 1;
    this.horizontalAngle = 0.5;
    this.verticalAngle = 0.5;
    this.height = 0.5;
    this.width = 0.5;
    this.pbr = new h3d.shader.pbr.RectangleLight@23126();
    this.shadows = new h3d.pass.RectangleShadowMap@23120(this, true);
  }
}

class h3d.scene.pbr.RectangleLight extends h3d.scene.pbr.Light {
  var pbr: h3d.shader.pbr.RectangleLight;
  var width: Float;
  var height: Float;
  var verticalAngle: Float;
  var horizontalAngle: Float;
  var range: Float;
  var fallOff: Float;
  var s: h3d.col.Sphere;
  var d: h3d.VectorImpl;

  static function __constructor__(parent: h3d.scene.pbr.RectangleLight, _: h3d.scene.Object) {
    this.d = new h3d.VectorImpl@664(0, 0, 0);
    this.s = new h3d.col.Sphere@953(null, null, null, null);
    this.fallOff = 1;
    this.range = 1;
    this.horizontalAngle = 0.5;
    this.verticalAngle = 0.5;
    this.height = 0.5;
    this.width = 0.5;
    this.pbr = new h3d.shader.pbr.RectangleLight@23126();
    this.shadows = new h3d.pass.RectangleShadowMap@23120(this, true);
  }

  function set_width(_: Float): Float {
    this.width = v;
    // updatePrim@30275
    return this.width;
  }

  function set_height(_: Float): Float {
    this.height = v;
    // updatePrim@30275
    return this.height;
  }

  function set_verticalAngle(_: Float): Float {
    this.verticalAngle = v;
    // updatePrim@30275
    return this.verticalAngle;
  }

  function set_horizontalAngle(_: Float): Float {
    this.horizontalAngle = v;
    // updatePrim@30275
    return this.horizontalAngle;
  }

  function set_range(_: Float): Float {
    this.range = v;
    // updatePrim@30275
    return v;
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var rec = if (o == null) {
      new h3d.scene.pbr.RectangleLight@23125(null);
    } else {
      o;
    };
    // clone@3908
    // set_width@30266
    // set_height@30267
    // set_horizontalAngle@30269
    // set_verticalAngle@30268
    // set_range@30270
    rec.fallOff = this.fallOff;
    return rec;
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
    this.pbr.width__ = this.width;
    this.pbr.height__ = this.height;
    // getAbsPos@3919
    this.pbr.p0__.x = 0 * this.getAbsPos()._11 + this.width / 2 * -1 * this.getAbsPos()._21 + this.height / 2 * -1 * this.getAbsPos()._31 + this.getAbsPos()._41;
    this.pbr.p0__.y = 0 * this.getAbsPos()._12 + this.width / 2 * -1 * this.getAbsPos()._22 + this.height / 2 * -1 * this.getAbsPos()._32 + this.getAbsPos()._42;
    this.pbr.p0__.z = 0 * this.getAbsPos()._13 + this.width / 2 * -1 * this.getAbsPos()._23 + this.height / 2 * -1 * this.getAbsPos()._33 + this.getAbsPos()._43;
    // getAbsPos@3919
    this.pbr.p1__.x = 0 * this.getAbsPos()._11 + this.width / 2 * this.getAbsPos()._21 + this.height / 2 * -1 * this.getAbsPos()._31 + this.getAbsPos()._41;
    this.pbr.p1__.y = 0 * this.getAbsPos()._12 + this.width / 2 * this.getAbsPos()._22 + this.height / 2 * -1 * this.getAbsPos()._32 + this.getAbsPos()._42;
    this.pbr.p1__.z = 0 * this.getAbsPos()._13 + this.width / 2 * this.getAbsPos()._23 + this.height / 2 * -1 * this.getAbsPos()._33 + this.getAbsPos()._43;
    // getAbsPos@3919
    this.pbr.p2__.x = 0 * this.getAbsPos()._11 + this.width / 2 * -1 * this.getAbsPos()._21 + this.height / 2 * this.getAbsPos()._31 + this.getAbsPos()._41;
    this.pbr.p2__.y = 0 * this.getAbsPos()._12 + this.width / 2 * -1 * this.getAbsPos()._22 + this.height / 2 * this.getAbsPos()._32 + this.getAbsPos()._42;
    this.pbr.p2__.z = 0 * this.getAbsPos()._13 + this.width / 2 * -1 * this.getAbsPos()._23 + this.height / 2 * this.getAbsPos()._33 + this.getAbsPos()._43;
    // getAbsPos@3919
    this.pbr.p3__.x = 0 * this.getAbsPos()._11 + this.width / 2 * this.getAbsPos()._21 + this.height / 2 * this.getAbsPos()._31 + this.getAbsPos()._41;
    this.pbr.p3__.y = 0 * this.getAbsPos()._12 + this.width / 2 * this.getAbsPos()._22 + this.height / 2 * this.getAbsPos()._32 + this.getAbsPos()._42;
    this.pbr.p3__.z = 0 * this.getAbsPos()._13 + this.width / 2 * this.getAbsPos()._23 + this.height / 2 * this.getAbsPos()._33 + this.getAbsPos()._43;
    // math_sqrt@15808
    this.pbr.lightDir__.x = this.absPos._11 * 1 / math_sqrt(0);
    this.pbr.lightDir__.y = this.absPos._12 * 1 / math_sqrt(0);
    this.pbr.lightDir__.z = this.absPos._13 * 1 / math_sqrt(0);
    // math_cos@16700
    this.pbr.verticalAngle__ = math_cos(this.verticalAngle / 2 * 3.141592653589793 / 180);
    // math_cos@16700
    this.pbr.verticalFallOff__ = math_cos(this.verticalAngle / 2 * 3.141592653589793 / 180);
    // math_cos@16700
    this.pbr.horizontalAngle__ = math_cos(this.horizontalAngle / 2 * 3.141592653589793 / 180);
    // math_cos@16700
    this.pbr.horizontalFallOff__ = math_cos(this.horizontalAngle / 2 * 3.141592653589793 / 180);
    this.pbr.range__ = this.range;
    this.pbr.invLightRange4__ = 1 / this.range * this.range * this.range * this.range;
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
    // math_sqrt@15808
    this.d.x = this.absPos._11 * 1 / math_sqrt(0);
    this.d.y = this.absPos._12 * 1 / math_sqrt(0);
    this.d.z = this.absPos._13 * 1 / math_sqrt(0);
    this.d.x = this.d.x * this.range / 2;
    this.d.y = this.d.y * this.range / 2;
    this.d.z = this.d.z * this.range / 2;
    this.s.x = this.absPos._41 + this.d.x;
    this.s.y = this.absPos._42 + this.d.y;
    this.s.z = this.absPos._43 + this.d.z;
    this.s.r = this.range / 2;
    // inFrustum@30276
    if (!this.inFrustum(ctx.camera.frustum)) {
      return;
    }
    // emit@4091
    this.emit(ctx);
    // emitPass@4033
  }

  function updatePrim(): h3d.prim.Primitive {
    if (this.primitive != null) {
      this.primitive.<field11>();
    }
    var p1 = new h3d.VectorImpl@664(0, -this.width / 2, -this.height / 2);
    var p2 = new h3d.VectorImpl@664(0, this.width / 2, -this.height / 2);
    var p3 = new h3d.VectorImpl@664(0, -this.width / 2, this.height / 2);
    var p4 = new h3d.VectorImpl@664(0, this.width / 2, this.height / 2);
    // math_sin@16701
    // math_sin@16701
    var p5 = new h3d.VectorImpl@664(p1.x + this.range, p1.y + -math_sin(this.horizontalAngle / 2 * 3.141592653589793 / 180) * this.range, p1.z + -math_sin(this.verticalAngle / 2 * 3.141592653589793 / 180) * this.range);
    // math_sin@16701
    // math_sin@16701
    var p6 = new h3d.VectorImpl@664(p2.x + this.range, p2.y + math_sin(this.horizontalAngle / 2 * 3.141592653589793 / 180) * this.range, p2.z + -math_sin(this.verticalAngle / 2 * 3.141592653589793 / 180) * this.range);
    // math_sin@16701
    // math_sin@16701
    var p7 = new h3d.VectorImpl@664(p3.x + this.range, p3.y + -math_sin(this.horizontalAngle / 2 * 3.141592653589793 / 180) * this.range, p3.z + math_sin(this.verticalAngle / 2 * 3.141592653589793 / 180) * this.range);
    // math_sin@16701
    // math_sin@16701
    var p8 = new h3d.VectorImpl@664(p4.x + this.range, p4.y + math_sin(this.horizontalAngle / 2 * 3.141592653589793 / 180) * this.range, p4.z + math_sin(this.verticalAngle / 2 * 3.141592653589793 / 180) * this.range);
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
    this.primitive = new h3d.prim.Polygon@1556(points, null);
    return this.primitive;
  }

  function inFrustum(_: h3d.col.Frustum): Bool {
    // hasSphere@4208
    return frustum.hasSphere(this.s);
  }
}

