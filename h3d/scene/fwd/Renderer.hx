// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.fwd.$Renderer extends hl.Class {

  dynamic function __constructor__() {
    this.shadow = new h3d.pass.DefaultShadowMap@17065(1024, null);
    this.normal = new h3d.scene.fwd.NormalPass@23659();
    this.depth = new h3d.scene.fwd.DepthPass@23655();
    // __constructor__@4338
    __constructor__(this);
    this.defaultPass = new h3d.pass.Output@905("default", null);
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = this.defaultPass;
    alloc_array([missing expr], 4)[1] = this.depth;
    alloc_array([missing expr], 4)[2] = this.normal;
    alloc_array([missing expr], 4)[3] = this.shadow;
    // <none>@334
    this.allPasses = <none>(alloc_array([missing expr], 4));
  }
}

class h3d.scene.fwd.$DepthPass extends hl.Class {

  dynamic function __constructor__() {
    this.enableSky = false;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PackFloat(Value("output.depth", null));
    // <none>@334
    // __constructor__@4337
    __constructor__(this, "depth", <none>(alloc_array([missing expr], 1)));
    // allocID@3732
    this.depthMapId = allocID("depthMap");
  }
}

class h3d.scene.fwd.$NormalPass extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PackNormal(Value("output.normal", null));
    // <none>@334
    // __constructor__@4337
    __constructor__(this, "normal", <none>(alloc_array([missing expr], 1)));
    // allocID@3732
    this.normalMapId = allocID("normalMap");
  }
}

class h3d.scene.fwd.Renderer extends h3d.scene.Renderer {
  var depth: h3d.pass.Output;
  var normal: h3d.pass.Output;
  var shadow: h3d.pass.DefaultShadowMap;

  static function __constructor__(_: h3d.scene.fwd.Renderer) {
    this.shadow = new h3d.pass.DefaultShadowMap@17065(1024, null);
    this.normal = new h3d.scene.fwd.NormalPass@23659();
    this.depth = new h3d.scene.fwd.DepthPass@23655();
    // __constructor__@4338
    __constructor__(this);
    this.defaultPass = new h3d.pass.Output@905("default", null);
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = this.defaultPass;
    alloc_array([missing expr], 4)[1] = this.depth;
    alloc_array([missing expr], 4)[2] = this.normal;
    alloc_array([missing expr], 4)[3] = this.shadow;
    // <none>@334
    this.allPasses = <none>(alloc_array([missing expr], 4));
  }

  function get_def(): h3d.pass.Output {
    return this.defaultPass;
  }

  function renderPass(passes: h3d.pass.Output, sort: h3d.pass.PassList, _: Function) {
    p.ctx(passes, sort);
  }

  function getPassByName(_: <none>): h3d.pass.Output {
    if (name != "alpha") {
    }
    if (name == "additive") {
      return this.defaultPass;
    }
    // getPassByName@4307
    return this.getPassByName(name);
  }

  function render() {
    // has@4319
    if (this.has("shadow")) {
      // get@4320
      // renderPass@25626
      this.renderPass(this.shadow, this.get("shadow"), null);
    }
    // has@4319
    if (this.has("depth")) {
      // get@4320
      // renderPass@25626
      this.renderPass(this.depth, this.get("depth"), null);
    }
    // has@4319
    if (this.has("normal")) {
      // get@4320
      // renderPass@25626
      this.renderPass(this.normal, this.get("normal"), null);
    }
    // get@4320
    // renderPass@25626
    this.renderPass(this.defaultPass, this.get("default"), null);
    // get@4320
    // renderPass@25626
    this.renderPass(this.defaultPass, this.get("alpha"), this.backToFront);
    // get@4320
    // renderPass@25626
    this.renderPass(this.defaultPass, this.get("additive"), null);
  }
}

class h3d.scene.fwd.DepthPass extends h3d.pass.Output {
  var depthMapId: Int;
  var enableSky: Bool;

  static function __constructor__(_: h3d.scene.fwd.DepthPass) {
    this.enableSky = false;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PackFloat(Value("output.depth", null));
    // <none>@334
    // __constructor__@4337
    __constructor__(this, "depth", <none>(alloc_array([missing expr], 1)));
    // allocID@3732
    this.depthMapId = allocID("depthMap");
  }

  function draw(sort: h3d.pass.PassList, _: Function) {
    // allocTarget@3741
    var texture = allocTarget(this.ctx.textures, "depthMap", this.ctx.engine.width, this.ctx.engine.height, true, null, null);
    // pushTarget@2552
    pushTarget(this.ctx.engine, texture, null, null, null);
    if (this.enableSky) {
    }
    // clear@2560
    this.ctx.engine.clear(16711680, 1, null);
    // draw@4336
    this.draw(passes, sort);
    // popTarget@2556
    this.ctx.engine.popTarget();
    // set@2579
    this.ctx.globals.map.set(this.depthMapId, {texture: texture});
  }
}

class h3d.scene.fwd.NormalPass extends h3d.pass.Output {
  var normalMapId: Int;

  static function __constructor__(_: h3d.scene.fwd.NormalPass) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PackNormal(Value("output.normal", null));
    // <none>@334
    // __constructor__@4337
    __constructor__(this, "normal", <none>(alloc_array([missing expr], 1)));
    // allocID@3732
    this.normalMapId = allocID("normalMap");
  }

  function draw(sort: h3d.pass.PassList, _: Function) {
    // allocTarget@3741
    var texture = allocTarget(this.ctx.textures, "normalMap", this.ctx.engine.width, this.ctx.engine.height, null, null, null);
    // pushTarget@2552
    pushTarget(this.ctx.engine, texture, null, null, null);
    // clear@2560
    this.ctx.engine.clear(8421504, 1, null);
    // draw@4336
    this.draw(passes, sort);
    // popTarget@2556
    this.ctx.engine.popTarget();
    // set@2579
    this.ctx.globals.map.set(this.normalMapId, texture);
  }
}

