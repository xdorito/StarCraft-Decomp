// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$ScreenShaderGraph extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.passBegin = false;
    this.usePrevTarget = false;
    this.blend = "None";
    this.shaderPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx._ScreenShaderGraph.GraphShader@28649(), null);
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$ScreenShaderGraph.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "renderMode", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "usePrevTarget", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "passBegin", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 12)[5] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 12)[6] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 12)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$ScreenShaderGraph.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return hrt.prefab.rfx.$ScreenShaderGraph.serializablePropsFields;
  }
}

class hrt.prefab.rfx._ScreenShaderGraph.$GraphShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.USE_PREV_TARGET__ = false;
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.rfx.ScreenShaderGraph extends hrt.prefab.rfx.RendererFX {
  var shaderPass: h3d.pass.ScreenFx;
  var shaderGraph: hrt.shgraph.ShaderGraph;
  var shaderDef: other;
  var shader: hxsl.DynamicShader;
  var renderMode: <none>;
  var blend: <none>;
  var usePrevTarget: Bool;
  var passBegin: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.ScreenShaderGraph, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.passBegin = false;
    this.usePrevTarget = false;
    this.blend = "None";
    this.shaderPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx._ScreenShaderGraph.GraphShader@28649(), null);
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$ScreenShaderGraph.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "renderMode", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "usePrevTarget", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "passBegin", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 12)[5] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 12)[6] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 12)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$ScreenShaderGraph.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return hrt.prefab.rfx.$ScreenShaderGraph.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.renderMode = "AfterTonemapping";
  }

  function execute(step: h3d.scene.Renderer, _: other) {
    if (!this.enabled) {
      return;
    }
    // syncShaderVars@31860
    this.syncShaderVars();
    if (this.blend != null) {
      if (this.blend.length == 3) {
        // string_compare@2484
      }
    }
    if (string_compare(this.blend.bytes, "Add", this.blend.length) != 0) {
      if (this.blend != null) {
        if (this.blend.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.blend.bytes, "Alpha", this.blend.length) != 0) {
      if (this.blend != null) {
        if (this.blend.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.blend.bytes, "AlphaAdd", this.blend.length) != 0) {
      if (this.blend != null) {
        if (this.blend.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.blend.bytes, "AlphaMultiply", this.blend.length) != 0) {
      if (this.blend != null) {
        if (this.blend.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.blend.bytes, "Multiply", this.blend.length) != 0) {
      if (this.blend != null) {
        if (this.blend.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.blend.bytes, "None", this.blend.length) != 0) {
    }
    // setBlendMode@3467
    this.shaderPass.pass.setBlendMode([unknown enum variant]);
    if (step == [unknown enum variant]) {
      if (this.renderMode == "AfterTonemapping") {
        r.passObjects("ScreenShaderGraph");
        if (this.shader != null) {
          this.shaderPass.shader.constModified = true;
          this.shaderPass.shader.USE_PREV_TARGET__ = this.usePrevTarget;
          if (this.usePrevTarget) {
            var ctx = r.ctx;
            // math_round@16697
            // math_round@16697
            // allocTarget@3741
            var target = allocTarget(r.ctx.textures, "ppTarget", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, null, null);
            // get@3727
            // set@3726
            r.ctx.globals.set("global.screenShaderInput", ctx.globals.get("ldrMap"));
            // pushTarget@2552
            pushTarget(ctx.engine, target, null, null, null);
            // render@6564
            this.shaderPass.render();
            // popTarget@2556
            ctx.engine.popTarget();
            // set@3726
            r.ctx.globals.set("global.screenShaderInput", null);
            // set@3726
            ctx.globals.set("ldrMap", target);
            // setTarget@4315
            r.setTarget(target, null);
          } else {
            // render@6564
            this.shaderPass.render();
          }
        }
      }
    }
    if (step == [unknown enum variant]) {
      if (this.renderMode == "BeforeTonemapping") {
        r.passObjects("ScreenShaderGraph");
        if (this.shader != null) {
          this.shaderPass.shader.constModified = true;
          this.shaderPass.shader.USE_PREV_TARGET__ = this.usePrevTarget;
          if (this.usePrevTarget) {
            ctx = r.ctx;
            // math_round@16697
            // math_round@16697
            // allocTarget@3741
            target = allocTarget(r.ctx.textures, "ppTarget", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, [unknown enum variant], null);
            // get@3727
            // set@3726
            r.ctx.globals.set("global.screenShaderInput", ctx.globals.get("hdrMap"));
            // pushTarget@2552
            pushTarget(ctx.engine, target, null, null, null);
            // render@6564
            this.shaderPass.render();
            // popTarget@2556
            ctx.engine.popTarget();
            // set@3726
            r.ctx.globals.set("global.screenShaderInput", null);
            // get@3727
            // copy@4314
            r.copy(target, ctx.globals.get("hdrMap"), null);
          } else {
            // render@6564
            this.shaderPass.render();
          }
        }
      }
    }
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (this.passBegin) {
      // execute@31853
      this.execute(r, step);
    }
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (!this.passBegin) {
      // execute@31853
      this.execute(r, step);
    }
  }

  function loadShaderDef() {
    if (this.shaderGraph == null) {
      // resolve@31863
    }
    if (this.shaderGraph != null) {
      // compile@25441
    }
    this.shaderDef = null;
    if (this.shaderDef == null) {
      return;
    }
  }

  function makeInstance() {
    // makeInstance@4771
    this.makeInstance();
    // updateInstance@31862
    this.updateInstance(null);
  }

  function getShaderDefinition(): hxsl.SharedShader {
    if (this.shaderDef == null) {
      // loadShaderDef@31856
      this.loadShaderDef();
    }
    if (this.shaderDef == null) {
      return null;
    }
    return this.shaderDef.shader;
  }

  function setShaderParam(v: hxsl.Shader, value: hxsl.TVar, _: Dynamic) {
    // setParamValue@21655
    shader.setParamValue(v, value);
  }

  function syncShaderVars() {
    if (this.shaderDef == null) {
      return;
    }
    while (this.shaderDef.shader.data.vars.length > 0) {
      if (this.shaderDef.shader.data.vars.length <= 0) {
        var v = null;
      }
      v = this.shaderDef.shader.data.vars.array[0];
      0++;
      if (v.kind != [unknown enum variant]) {
        continue;
      }
      // field@15987
      var val = field(this.props, v.name);
      switch (v.type.constructorIndex) {
        case 5:
          var n = v.type.0;
          if (n == 4) {
            if (v.type.1.constructorIndex == 1) {
              if (val != null) {
                // isOfType@387
                if (isOfType(val, hl.BaseType)) {
                  v = new h3d.Vector4Impl@323(0, 0, 0, 1);
                  val = v;
                }
                if (val.length > 0) {
                  if (val.length <= 0) {
                  }
                }
                if (val.length > 1) {
                  if (val.length <= 1) {
                  }
                }
                if (val.length > 2) {
                  if (val.length <= 2) {
                  }
                }
                if (val.length > 3) {
                  if (val.length <= 3) {
                  }
                }
                val = new h3d.Vector4Impl@323(0, 0, 0, 1);
              }
              val = new h3d.Vector4Impl@323(0, 0, 0, 1);
            }
          }
          if (v.type.1.constructorIndex == 1) {
            if (val != null) {
              if (isOfType(val, hl.BaseType)) {
                v = new h3d.VectorImpl@664(0, 0, 0);
                val = v;
              }
              if (val.length > 0) {
                if (val.length <= 0) {
                }
              }
              if (val.length > 1) {
                if (val.length <= 1) {
                }
              }
              if (val.length > 2) {
                if (val.length <= 2) {
                }
              }
              val = new h3d.VectorImpl@664(0, 0, 0);
            }
            val = new h3d.VectorImpl@664(0, 0, 0);
          }
        case 10:
          if (val != null) {
            val = [missing expr];
          }
          var childNoise = [missing expr];
          if (childNoise != null) {
            val = val;
          }
      }
      if (val == null) {
        continue;
      }
    }
  }

  function makeShader(): hxsl.DynamicShader {
    // getShaderDefinition@31858
    if (this.getShaderDefinition() == null) {
      return null;
    }
    var dshader = new hxsl.DynamicShader@5213(this.shaderDef.shader, null);
    while (this.shaderDef.inits.length > 0) {
      if (this.shaderDef.inits.length <= 0) {
        var v = null;
      }
      v = this.shaderDef.inits.array[0];
      0++;
      // hscriptSet@21661
    }
    this.shader = dshader;
    // syncShaderVars@31860
    this.syncShaderVars();
    // addShader@3472
    return this.shader;
  }

  function updateInstance(_: <none>) {
    // updateInstance@6431
    this.updateInstance(propName);
    if (this.instance != null) {
      // fields@15986
      while (fields(this.props).length > 0) {
        if (fields(this.props).length <= 0) {
          var f = null;
        }
        f = fields(this.props).array[0];
        0++;
        // field@15987
        // setField@15989
        setField(this.instance.props, f, field(this.props, f));
      }
    }
    // resolve@31863
    var p = this.resolve();
    if (p == null) {
      return;
    }
    if (this.shader == null) {
      // makeShader@31861
      this.shader = this.makeShader();
    } else {
      // syncShaderVars@31860
      this.syncShaderVars();
    }
  }

  function resolve(): hrt.shgraph.ShaderGraph {
    if (this.shaderGraph != null) {
      return this.shaderGraph;
    }
    if (this.source == null) {
      return null;
    }
    // load@11797
    // toPrefab@11790
    this.shaderGraph = hxd.res.$Loader.currentInstance.load(this.source).toPrefab().reloadedVersion();
    return this.shaderGraph;
  }

  function makeShaderParam(_: hxsl.TVar): other {
    var min = null;
    var max = null;
    if (v.qualifiers != null) {
      while (v.qualifiers.length > 0) {
        if (v.qualifiers.length <= 0) {
          var q = null;
        }
        q = v.qualifiers.array[0];
        0++;
        if (q.constructorIndex == 7) {
          var rmin = q.0;
          var rmax = q.1;
          min = rmin;
          max = rmax;
        }
      }
    }
    switch (v.type.constructorIndex) {
      default:
        // toString@26438
        return PUnsupported(toString(v.type));
        if (min == null) {
        }
        if (max == null) {
        }
        return PInt(min, max);
        return [unknown enum variant];
        if (min != null) {
        }
        if (max != null) {
        }
        return PFloat(0, 1);
        if (v.type.1.constructorIndex == 1) {
          var n = v.type.0;
          return PVec(n, null, null);
        }
        // toString@26438
        return PUnsupported(toString(v.type));
        return [unknown enum variant];
    }
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    // __makeInternal@6430
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6435
    this.copyFromDynamic(obj);
    this.renderMode = obj["renderMode"];
    if (obj["blend"] != null) {
    }
    this.blend = "None";
    if (obj["usePrevTarget"] != null) {
    }
    if (obj["usePrevTarget"]) {
    }
    this.usePrevTarget = false;
    if (obj["passBegin"] != null) {
    }
    if (obj["passBegin"]) {
    }
    this.passBegin = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.renderMode = obj.renderMode;
    this.blend = obj.blend;
    this.usePrevTarget = obj.usePrevTarget;
    this.passBegin = obj.passBegin;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.renderMode != null) {
      obj["renderMode"] = this.renderMode;
    }
    if (this.blend != "None") {
      obj["blend"] = this.blend;
    }
    if (this.usePrevTarget != false) {
      obj["usePrevTarget"] = this.usePrevTarget;
    }
    if (this.passBegin != false) {
      obj["passBegin"] = this.passBegin;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.shaderPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx._ScreenShaderGraph.GraphShader@28649(), null);
  }
}

