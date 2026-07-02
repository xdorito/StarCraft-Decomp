// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.BaseFXTools {
  static var useAutoPerInstance: Bool;
  static var emptyParams: hl.types.ArrayObj;

  static function makeShaderParams(basePrefab: hrt.prefab.Prefab, shaderDef: hxsl.SharedShader): hl.types.ArrayObj {
    if (shaderDef == null) {
      return null;
    }
    var ret = null;
    var paramCount = 0;
    while (shaderDef.data.vars.length > 0) {
      if (shaderDef.data.vars.length <= 0) {
        var v = null;
      }
      v = shaderDef.data.vars.array[0];
      0++;
      if (v.kind != [unknown enum variant]) {
        continue;
      }
      paramCount++;
      // field@15987
      var prop = field(basePrefab.props, v.name);
      if (prop == null) {
        // field@15987
        prop = field(basePrefab, v.name);
      }
      if (prop == null) {
        // getDefault@31606
        prop = getDefault(v.type);
      }
      // getCurves@6178
      var curves = getCurves(basePrefab, v.name);
      if (curves != null) {
      }
      if (curves.length == 0) {
        continue;
      }
      if (v.type.constructorIndex == 5) {
        if (v.type.1.constructorIndex == 1) {
          // toLowerCase@1
          // indexOf@5
          if (0 <= v.name.toLowerCase().indexOf("color", null)) {
            var isColor = true;
          }
          isColor = false;
          if (isColor) {
            // getColorValue@6182
            var val = getColorValue(curves);
          }
          // getVectorValue@6181
          val = getVectorValue(curves, null, null, null);
          if (ret == null) {
            // alloc_array@333
            // <none>@334
            ret = <none>(alloc_array([missing expr], 0));
          }
          // push@64
        }
        var base = 1;
        // isOfType@387
        if (!isOfType(prop, hl.BaseType)) {
          // isOfType@387
        }
        if (isOfType(prop, hl.BaseType)) {
          base = prop;
        }
        // getCurve@6177
        var curve = getCurve(basePrefab, v.name, null);
        val = VConst(base);
        if (curve != null) {
          // makeVal@6153
          val = VMult(curve.makeVal(null), VConst(base));
        }
        if (ret == null) {
          // alloc_array@333
          // <none>@334
          ret = <none>(alloc_array([missing expr], 0));
        }
        // push@64
      }
      base = 1;
      // isOfType@387
      if (!isOfType(prop, hl.BaseType)) {
        // isOfType@387
      }
      if (isOfType(prop, hl.BaseType)) {
        base = prop;
      }
      // getCurve@6177
      curve = getCurve(basePrefab, v.name, null);
      val = VConst(base);
      if (curve != null) {
        // makeVal@6153
        val = VMult(curve.makeVal(null), VConst(base));
      }
      if (ret == null) {
        // alloc_array@333
        // <none>@334
        ret = <none>(alloc_array([missing expr], 0));
      }
      // push@64
    }
    return ret;
  }

  static function makeRendererFXParams(rfxElt: hrt.prefab.rfx.RendererFX): hl.types.ArrayObj {
    // getClass@15771
    var classRfx = getClass(rfxElt);
    var originalProps = classRfx["getSerializablePropsStatic"]();
    // copy@573
    var serializedProps = originalProps.copy();
    var ret = null;
    while (serializedProps.get_length() > 0) {
      // get_length@552
      var f = serializedProps.array(0);
      0++;
      // field@15987
      // isOfType@387
      if (!isOfType(field(rfxElt, f["name"]), hl.BaseType)) {
        continue;
      }
      // getCurves@6178
      var curves = getCurves(rfxElt, f["name"]);
      if (curves != null) {
      }
      if (curves.length == 0) {
        continue;
      }
      var base = 1;
      // getCurve@6177
      var curve = getCurve(rfxElt, f["name"], null);
      var val = VConst(base);
      if (curve != null) {
        // makeVal@6153
        val = VMult(curve.makeVal(null), VConst(base));
      }
      if (ret == null) {
        // alloc_array@333
        // <none>@334
        ret = <none>(alloc_array([missing expr], 0));
      }
      // push@64
    }
    return ret;
  }

  static function getCustomAnimations(elt: hrt.prefab.Prefab, anims: hl.types.ArrayObj, batch: h3d.scene.MeshBatch) {
    // check@14
    if (hrt.prefab.fx.$Emitter.check(elt)) {
    }
    if (null == null) {
      if (elt._children != null) {
      }
      while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
        if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
          var c = null;
        }
        c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
        0++;
        // getCustomAnimations@31878
        getCustomAnimations(c, anims, batch);
      }
    }
    // to@4787
    var shader = elt.to(hrt.prefab.$Shader);
    if (shader != null) {
      if (shader.shader != null) {
        // isOfType@387
        if (!isOfType(shader.shader, hrt.prefab.fx.gpuemitter.$ComputeUtils)) {
          // makeShaderParams@31876
          var params = makeShaderParams(shader, shader.<field29>());
          shader = shader.shader;
          if (hrt.prefab.fx.$BaseFXTools.useAutoPerInstance) {
            if (batch != null) {
              var perInstance = batch.instancedParams;
              if (perInstance == null) {
                perInstance = new hxsl.BatchInstanceParams@2307(hrt.prefab.$Prefab.NULL_CHILDREN);
                batch.instancedParams = perInstance;
              }
              if (params == null) {
              } else {
                // alloc_array@333
                // <none>@334
                while (params.length > 0) {
                  if (params.length <= 0) {
                  }
                  0++;
                  // push@64
                }
              }
              // push@64
            }
          }
          if (reg33 != null) {
            // isOfType@387
            var anim = if (isOfType(shader, hxsl.$DynamicShader)) {
              new hrt.prefab.fx.ShaderDynAnimation@26023(null, null);
            } else {
              new hrt.prefab.fx.ShaderAnimation@26018(null, null);
            };
            anim.shader = shader;
            anim.params = reg33;
            // push@64
          }
          if (batch != null) {
            // check@14
            var shaderPrefab = if (hrt.prefab.$Shader.check(elt)) {
              elt;
            } else {
              null;
            };
            shaderPrefab.<field31>(batch, batch.material, shader);
          }
        }
      }
    }
    // to@4787
    var rendererFX = elt.to(hrt.prefab.rfx.$RendererFX);
    if (rendererFX != null) {
      if (rendererFX.enabled) {
        // to@4787
        var screenShaderGraph = elt.to(hrt.prefab.rfx.$ScreenShaderGraph);
        if (screenShaderGraph != null) {
          // getShaderDefinition@31858
          // makeShaderParams@31876
          params = makeShaderParams(screenShaderGraph, screenShaderGraph.getShaderDefinition());
          if (params != null) {
            anim = new hrt.prefab.fx.ScreenShaderGraphFXAnimation@26012(null, null);
            // alloc_array@333
            // <none>@334
            while (params.length > 0) {
              if (params.length <= 0) {
                var param = null;
              }
              param = params.array[0];
              0++;
              // push@64
            }
            anim.params = <none>(alloc_array([missing expr], 0));
            anim.rfx = screenShaderGraph.instance;
            // push@64
            anim.finishSync = true;
          }
        } else {
          // makeRendererFXParams@31877
          params = makeRendererFXParams(rendererFX);
          if (params != null) {
            anim = new hrt.prefab.fx.RendererFXAnimation@26007(null, null);
            anim.params = params;
            anim.rfx = rendererFX.instance;
            // push@64
            anim.finishSync = true;
          }
        }
      }
    }
  }

  static function getFXRoot(elt: hrt.prefab.Prefab): hrt.prefab.Prefab {
    if (elt.name == "FXRoot") {
      return elt;
    }
    if (elt._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // getFXRoot@31880
      elt = getFXRoot(c);
      if (elt != null) {
        return elt;
      }
    }
    return null;
  }
}

