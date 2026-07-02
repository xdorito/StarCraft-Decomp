// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$Output extends hl.Class {
  var onShaderError: Function;

  dynamic function __constructor__(output: <none>, _: hl.types.ArrayObj) {
    // closure : sort@26694
    this.defaultSort = new h3d.pass.SortByMaterial@18585().sort;
    this.name = name;
    this.output = new h3d.pass.OutputShader@906(output);
  }
}

class h3d.pass.Output {
  var name: <none>;
  var ctx: h3d.scene.RenderContext;
  var output: h3d.pass.OutputShader;
  var defaultSort: Function;
  static var onShaderError: Function;

  static function __constructor__(name: h3d.pass.Output, output: <none>, _: hl.types.ArrayObj) {
    // closure : sort@26694
    this.defaultSort = new h3d.pass.SortByMaterial@18585().sort;
    this.name = name;
    this.output = new h3d.pass.OutputShader@906(output);
  }

  function get_globals(): hxsl.Globals {
    return this.ctx.globals;
  }

  function setContext(_: h3d.scene.RenderContext) {
    this.ctx = ctx;
  }

  function dispose() {}

  function processShaders(shaders: h3d.pass.PassObject, _: hxsl.ShaderList): hxsl.ShaderList {
    p = this.ctx.extraShaders;
    while (p != null) {
      // allocShaderList@4034
      shaders = this.ctx.allocShaderList(p.s, shaders);
      p = p.next;
    }
    return shaders;
  }

  function setupShaders(_: h3d.pass.PassList) {
    var lightInit = false;
    while (passes.current != null) {
      var p = passes.current;
      // getShadersRec@3486
      var shaders = p.pass.getShadersRec();
      // processShaders@4332
      shaders = this.processShaders(p, shaders);
      if (p.pass.enableLights) {
        if (this.ctx.lightSystem != null) {
          if (!lightInit) {
            this.ctx.lightSystem.drawPasses(this.ctx.globals);
            lightInit = true;
          }
          shaders = this.ctx.lightSystem.ctx(p.obj, shaders);
        }
      }
      if (p.pass.batchMode) {
      }
      // compileShaders@3571
      p.shader = this.output.compileShaders(this.ctx.globals, shaders, [unknown enum variant]);
      p.shaders = shaders;
      var t = p.shader.fragment.textures;
      if (t != null) {
      }
      if (t.type.constructorIndex == 15) {
        p.texture = 0;
      }
      if (t.perObjectGlobal != null) {
        // get@2580
        if (this.ctx.globals.map.get(t.perObjectGlobal.gid) == null) {
          // __add__@21
          // __add__@21
          // shaderInfo@3236
          // __add__@21
          // thrown@23
          throw thrown("Missing global value " + t.perObjectGlobal.path + " for shader " + this.ctx.shaderInfo(shaders, t.perObjectGlobal.path))
        }
        if (t.type.constructorIndex == 17) {
        }
        t = this.ctx.globals.map.get(t.perObjectGlobal.gid);
      }
      while (t.instance > 0) {
        t.instance--;
      }
      if (shaders.next.s.priority(t.index) == null) {
        if (false) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown("Missing param value " + string(shaders.next.s) + "." + t.name)
        }
      }
      t = shaders.next.s.priority(t.index);
      if (t == null) {
      }
      p.texture = t.id;
    }
  }

  function log(_: <none>) {}

  function drawObject(_: h3d.pass.PassObject) {
    this.ctx.drawPass = p;
    if (this.ctx.useReverseDepth) {
      // reverseDepthTest@3487
      p.pass.reverseDepthTest();
      // selectMaterial@2530
      this.ctx.engine.selectMaterial(p.pass);
      // reverseDepthTest@3487
      p.pass.reverseDepthTest();
    } else {
      // selectMaterial@2530
      this.ctx.engine.selectMaterial(p.pass);
    }
    p.obj.flags = p.obj.flags || 65536;
    p.obj.prevAbsPos(this.ctx);
  }

  function draw(sort: h3d.pass.PassList, _: Function) {
    if (passes.current == null) {
      return;
    }
    this.ctx.engine.driver.<field47>(passes.current.pass.name);
    // setupTarget@4026
    this.ctx.setupTarget();
    // setupShaders@4333
    this.setupShaders(passes);
    if (sort == null) {
      this.defaultSort(passes);
    } else {
      sort(passes);
    }
    var buf = this.ctx.shaderBuffers;
    var prevShader = null;
    while (passes.current != null) {
      var p = passes.current;
      if (p.obj.prevAbsPos != null) {
      }
      // set@2579
      this.ctx.globals.map.set(this.ctx.globalPreviousModelView_id, p.obj.absPos);
      // set@2579
      this.ctx.globals.map.set(this.ctx.globalModelView_id, p.obj.absPos);
      // exists@2581
      if (p.shader.globals.exists(this.ctx.globalModelViewInverse_id)) {
        // getInvPos@3902
        // set@2579
        this.ctx.globals.map.set(this.ctx.globalModelViewInverse_id, p.obj.getInvPos());
      }
      if (prevShader != p.shader) {
        prevShader = p.shader;
        if (h3d.pass.$Output.onShaderError != null) {
          try {
            // selectShader@2529
            this.ctx.engine.selectShader(p.shader);
          }
          // caught@2493
          var e = caught([missing expr]);
          if (true) {
            // get_message@2489
            h3d.pass.$Output.onShaderError(e.get_message(), p);
            continue;
          }
          throw [missing expr]
        }
        // selectShader@2529
        this.ctx.engine.selectShader(p.shader);
        // grow@3722
        buf.vertex.grow(p.shader.vertex);
        if (p.shader.fragment != null) {
          // grow@3722
          buf.fragment.grow(p.shader.fragment);
        }
        // fillGlobals@3239
        this.ctx.fillGlobals(buf, p.shader);
        // uploadShaderBuffers@2532
        this.ctx.engine.uploadShaderBuffers(buf, 0);
      }
      if (!p.pass.dynamicParameters) {
        // fillParams@3240
        fillParams(this.ctx, buf, p.shader, p.shaders, null);
        // uploadInstanceShaderBuffers@2531
        this.ctx.engine.uploadInstanceShaderBuffers(buf);
      }
      // drawObject@4335
      this.drawObject(p);
    }
    this.ctx.engine.driver.<field48>();
    this.ctx.cachedPos = 0;
    this.ctx.drawPass = null;
  }
}

