// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.ScreenFx {
  var shader: h3d.shader.ScreenShader;
  var pass: h3d.mat.Pass;
  var primitive: h3d.prim.Primitive;
  var output: h3d.pass.OutputShader;
  var _engine: h3d.Engine;

  static function run(shader: h3d.shader.ScreenShader, output: h3d.mat.Texture, layer: other) {
    var engine = h3d.$Engine.CURRENT;
    if (layer == null) {
    }
    // pushTarget@2552
    pushTarget(engine, output, layer, null, null);
    // render@6564
    new h3d.pass.ScreenFx@972(shader, null).render();
    // popTarget@2556
    engine.popTarget();
  }

  static function __constructor__(shader: h3d.pass.ScreenFx, output: h3d.shader.ScreenShader, _: hl.types.ArrayObj) {
    this.shader = shader;
    this.output = new h3d.pass.OutputShader@906(output);
    this.pass = new h3d.mat.Pass@687("screenfx", new hxsl.ShaderList@433(shader, null), null);
    // set_culling@3494
    // depth@3468
    this.pass.depth(false, [unknown enum variant], null);
  }

  function get_engine(): h3d.Engine {
    if (this._engine == null) {
      this._engine = h3d.$Engine.CURRENT;
    }
    return this._engine;
  }

  function copy(dst: h3d.mat.Texture, _: h3d.mat.Texture) {
    // run@18504
    run(src, dst, null, null, null, null, null);
  }

  function addShader(_: hxsl.Shader): hxsl.Shader {
    // addShader@3472
    return this.pass.addShader(s);
  }

  function removeShader(_: hxsl.Shader): Bool {
    // removeShader@3476
    return this.pass.removeShader(s);
  }

  function getShader(_: hl.Class): hxsl.Shader {
    // getShader@3478
    return this.pass.getShader(cl);
  }

  function render() {
    if (this.primitive == null) {
      this.primitive = get();
    }
    // get_engine@6559
    if (this.get_engine().driver.shaderCache([unknown enum variant])) {
      // get_engine@6559
      // getCurrentTarget@2551
    }
    if (this.get_engine().getCurrentTarget() != null) {
    }
    this.shader.flipY__ = 1;
    var shaders = this.pass.shaders;
    var ctx = get();
    var isNewCtx = false;
    if (ctx == null) {
      isNewCtx = true;
      ctx = new h3d.impl.RenderContext@453();
      ctx.engine();
    }
    // compileShaders@3571
    var rts = this.output.compileShaders(ctx.globals, shaders, null);
    // get_engine@6559
    // selectMaterial@2530
    this.get_engine().selectMaterial(this.pass);
    // get_engine@6559
    // selectShader@2529
    this.get_engine().selectShader(rts);
    var buffers = ctx.shaderBuffers;
    // grow@3722
    buffers.vertex.grow(rts.vertex);
    if (rts.fragment != null) {
      // grow@3722
      buffers.fragment.grow(rts.fragment);
    }
    // fillGlobals@3239
    ctx.fillGlobals(buffers, rts);
    // fillParams@3240
    fillParams(ctx, buffers, rts, shaders, null);
    // get_engine@6559
    // uploadShaderBuffers@2532
    this.get_engine().uploadShaderBuffers(buffers, 0);
    // get_engine@6559
    // uploadInstanceShaderBuffers@2531
    this.get_engine().uploadInstanceShaderBuffers(buffers);
    // get_engine@6559
    this.primitive.<field10>(this.get_engine());
    if (isNewCtx) {
      // clearCurrent@3234
      ctx.clearCurrent();
    }
  }

  function dispose() {}
}

class h3d.pass.$ScreenFx extends hl.Class {

  dynamic function run(output: h3d.mat.Texture, layer: other) {
    var engine = h3d.$Engine.CURRENT;
    if (layer == null) {
    }
    // pushTarget@2552
    pushTarget(engine, output, layer, null, null);
    // render@6564
    new h3d.pass.ScreenFx@972(shader, null).render();
    // popTarget@2556
    engine.popTarget();
  }

  dynamic function __constructor__(output: h3d.shader.ScreenShader, _: hl.types.ArrayObj) {
    this.shader = shader;
    this.output = new h3d.pass.OutputShader@906(output);
    this.pass = new h3d.mat.Pass@687("screenfx", new hxsl.ShaderList@433(shader, null), null);
    // set_culling@3494
    // depth@3468
    this.pass.depth(false, [unknown enum variant], null);
  }
}

