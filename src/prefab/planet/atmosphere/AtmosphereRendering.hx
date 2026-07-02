// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.atmosphere.AtmosphereRendering extends hrt.prefab.rfx.RendererFX {
  var blend: <none>;
  var textureSize: Float;
  var blur: Float;
  var bakeSteps: Int;
  var bakeLightSteps: Int;
  var blurBake: Float;
  var indirectPower: Float;
  var groundIntensity: Float;
  var debugIndirect: <none>;
  var pass: h3d.pass.ScreenFx;
  var shader: prefab.planet.atmosphere.AtmosphereShader;
  var bakePass: h3d.pass.ScreenFx;
  var upsamplingPass: h3d.pass.ScreenFx;
  var checkerboardDepthPass: h3d.pass.ScreenFx;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.atmosphere.$AtmosphereRendering.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[1] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "textureSize", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "bakeSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "bakeLightSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blurBake", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "indirectPower", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "groundIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "debugIndirect", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.atmosphere.$AtmosphereRendering.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return prefab.planet.atmosphere.$AtmosphereRendering.serializablePropsFields;
  }

  static function bake(bakePass: h3d.pass.ScreenFx, ctx: h3d.scene.RenderContext, atmoObject: prefab.planet.atmosphere.AtmosphereObject, tex: h3d.mat.Texture) {
    var customCamera = new h3d.Camera@693(null, null, null, null, null, null);
    var pass = atmoObject.material.passes;
    var sh = [missing expr];
    customCamera = new h3d.Camera@693(0, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 1, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(1, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 2, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(2, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 3, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(3, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 4, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(4, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 5, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(5, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    bakePass.shader.camMatrix__ = null;
  }

  static function __constructor__(parent: prefab.planet.atmosphere.AtmosphereRendering, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debugIndirect = "None";
    this.groundIntensity = 1;
    this.indirectPower = 1;
    this.blurBake = 0;
    this.bakeLightSteps = 3;
    this.bakeSteps = 3;
    this.blur = 0;
    this.textureSize = 0.5;
    this.blend = "Alpha";
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function makeInstance() {
    // makeInstance@4771
    this.makeInstance();
    this.pass = new h3d.pass.ScreenFx@972(new h3d.shader.ScreenShader@973(), null);
    this.shader = new prefab.planet.atmosphere.AtmosphereShader@7279();
    // addShader@3472
    this.bakePass = new h3d.pass.ScreenFx@972(new prefab.planet.atmosphere.AtmosphereBakerShader@34219(), null);
    this.upsamplingPass = new h3d.pass.ScreenFx@972(new h3d.shader.DepthAwareUpsampling@23951(), null);
    this.checkerboardDepthPass = new h3d.pass.ScreenFx@972(new h3d.shader.CheckerboardDepth@23888(), null);
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      // check@14
      var renderer = if (gfx.$Renderer.check(r)) {
        r;
      } else {
        null;
      };
      if (renderer == null) {
        return;
      }
      var sun = renderer.sun;
      if (sun == null) {
        return;
      }
      var ctx = r.ctx;
      // get@4320
      var passes = r.get("atmosphere");
      // closure : <none>@39605
      while (passes.current != null) {
        if (passes.current.obj.cullingCollider == null) {
        }
        if (passes.current.obj.cullingCollider != null) {
        }
        if (r.<none>(reg14)) {
          if (null == null) {
          }
          passes.current.next = reg15;
        }
        if (passes.discarded == null) {
        }
        reg16.next = reg17;
      }
      if (reg15 != null) {
        reg15.next = null;
      }
      if (reg17 != null) {
        reg17.next = null;
      }
      passes.current = reg16;
      passes.discarded = reg18;
      passes.lastDisc = reg17;
      if (passes.current == null) {
        return;
      }
      r.passObjects("AtmosphereBaking");
      if ($Game._inst != null) {
        if ($Game._inst.ctrl != null) {
        }
        if ($Game._inst.ctrl.currentInput()) {
        }
      }
      if (!true) {
      }
      if (!$Main.PREFS.envBaking) {
        return;
      }
      var planet = renderer.closestPlanet;
      var atmosphereObject = null;
      if (planet != null) {
        // closure : <none>@39606
        // find@3897
        atmosphereObject = planet.find((o: h3d.scene.Object) -> {
          // check@14
          if (prefab.planet.atmosphere.$AtmosphereObject.check(o)) {
          }
          return null;
        });
      }
      if (atmosphereObject != null) {
        var bakedTex = renderer.bakedAtmosphere;
        // setBlendMode@3467
        this.bakePass.pass.setBlendMode([unknown enum variant]);
        this.bakePass.shader.LIGHT_STEPS__ = this.bakeLightSteps;
        this.bakePass.shader.STEPS__ = this.bakeSteps;
        renderer.bakedAtmospherePower = this.indirectPower;
        this.bakePass.shader.hsvTransformTex__ = planet.planetShader.hsvTransformTex__;
        this.bakePass.shader.groundIntensity__ = this.groundIntensity;
        // bake@39538
        bake(this.bakePass, ctx, atmosphereObject, bakedTex);
        var blurPass = new h3d.pass.Blur@1219(this.blurBake * bakedTex.width * 0.01, null, null, null);
        blurPass = new h3d.pass.Blur@1219(ctx, bakedTex, null);
        if ($Game._inst != null) {
          if ($Game._inst.me != null) {
            if ($Game._inst.me.currentShip != null) {
              if ($Game._inst.me.currentShip.obj != null) {
                var sphereName = "atmoDebug";
                // closure : <none>@39607
                // find@3897
                var sphere = $Game._inst.me.currentShip.obj.find(sphereName.<none>);
                if (this.debugIndirect != "None") {
                  var shader = null;
                  if (sphere == null) {
                    var prim = new h3d.prim.Sphere@4977(10, 64, 64, null);
                    prim = new h3d.prim.Sphere@4977();
                    // addNormals@23884
                    prim.addNormals();
                    sphere = new h3d.scene.Mesh@794(prim, null, null);
                    shader = new shaders.DebugCubeTexture@34224();
                    // addShader@3472
                    // setBlendMode@3467
                    sphere.material.passes.setBlendMode([unknown enum variant]);
                    sphere.name = sphereName;
                    // setPassName@3465
                    sphere.material.passes.setPassName("overlay");
                    // set_castShadows@4571
                    // set_depthWrite@3495
                    // addChild@3909
                    $Game._inst.me.currentShip.obj.addChild(sphere);
                  } else {
                    // getShader@3478
                    shader = sphere.material.passes.getShader(shaders.$DebugCubeTexture);
                  }
                  if (this.debugIndirect != null) {
                    if (this.debugIndirect.length == 10) {
                      // string_compare@2484
                    }
                  }
                  if (string_compare(this.debugIndirect.bytes, "Atmosphere", this.debugIndirect.length) != 0) {
                    if (this.debugIndirect != null) {
                      if (this.debugIndirect.length == 7) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(this.debugIndirect.bytes, "Diffuse", this.debugIndirect.length) != 0) {
                    if (this.debugIndirect != null) {
                      if (this.debugIndirect.length == 3) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(this.debugIndirect.bytes, "Env", this.debugIndirect.length) != 0) {
                    if (this.debugIndirect != null) {
                      if (this.debugIndirect.length == 8) {
                        // string_compare@2484
                      }
                    }
                  }
                  if (string_compare(this.debugIndirect.bytes, "Specular", this.debugIndirect.length) != 0) {
                  } else {
                    shader.tex__ = renderer.bakedAtmosphere;
                    shader.tex__ = renderer.env.diffuse;
                    // get_env@14687
                    shader.tex__ = renderer.env.get_env();
                    shader.tex__ = renderer.env.specular;
                  }
                } else {
                  if (sphere != null) {
                    if (sphere != null) {
                      if (sphere.parent != null) {
                        // removeChild@3915
                        sphere.parent.removeChild(sphere);
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    } else {
      if (step == [unknown enum variant]) {
        r.passObjects("Atmosphere");
        // check@14
        renderer = if (gfx.$Renderer.check(r)) {
          r;
        } else {
          null;
        };
        if (renderer == null) {
          return;
        }
        // get@4320
        passes = r.get("atmosphere");
        if (passes.current == null) {
          return;
        }
        var prevFilter = renderer.textures.albedo.depthBuffer.filter;
        // set_filter@2623
        // math_round@16697
        // math_round@16697
        // allocTarget@3741
        var atmosphereDepth = allocTarget(r.ctx.textures, "atmosphereDepth", math_round(r.ctx.renderResolutionWidth * this.textureSize), math_round(r.ctx.renderResolutionHeight * this.textureSize), false, [unknown enum variant], null);
        // set_filter@2623
        // pushTarget@2552
        pushTarget(r.ctx.engine, atmosphereDepth, null, null, null);
        this.checkerboardDepthPass.shader.source__ = renderer.textures.albedo.depthBuffer;
        this.checkerboardDepthPass.shader.texRatio__ = 1 / this.textureSize;
        // render@6564
        this.checkerboardDepthPass.render();
        // popTarget@2556
        r.ctx.engine.popTarget();
        var it = passes.current;
        while (it != null) {
          // getShader@3478
          var atmosShader = it.pass.getShader(prefab.planet.atmosphere.$AtmosphereShader);
          if (atmosShader != null) {
            atmosShader.targetSize__.x = atmosphereDepth.width;
            atmosShader.targetSize__.y = atmosphereDepth.height;
            atmosShader.targetSize__.z = 0;
            atmosShader.depthMap__ = atmosphereDepth;
          }
          it = it.next;
        }
        ctx = r.ctx;
        // math_round@16697
        // math_round@16697
        // allocTarget@3741
        var atmosphere = allocTarget(r.ctx.textures, "atmosphere", math_round(r.ctx.renderResolutionWidth * this.textureSize), math_round(r.ctx.renderResolutionHeight * this.textureSize), false, [unknown enum variant], null);
        // clear@2612
        atmosphere.clear(0, 0, null);
        // pushTarget@2552
        pushTarget(ctx.engine, atmosphere, null, null, null);
        r.defaultPass.ctx(passes, renderer.backToFront);
        // popTarget@2556
        ctx.engine.popTarget();
        // getInverseProj@4114
        var inverseProj = r.ctx.camera.getInverseProj();
        blurPass = new h3d.pass.Blur@1219(this.blur, null, null, null);
        blurPass = new h3d.pass.Blur@1219(ctx, atmosphere, null);
        this.upsamplingPass.shader.source__ = atmosphere;
        this.upsamplingPass.shader.sourceDepth__ = atmosphereDepth;
        this.upsamplingPass.shader.destDepth__ = renderer.textures.albedo.depthBuffer;
        this.upsamplingPass.shader.inverseProj__ = inverseProj;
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
        } else {
          var b = [unknown enum variant];
          b = [unknown enum variant];
          b = [unknown enum variant];
          b = [unknown enum variant];
          b = [unknown enum variant];
          b = [unknown enum variant];
        }
        // setBlendMode@3467
        this.upsamplingPass.pass.setBlendMode(b);
        // pushTarget@2552
        pushTarget(ctx.engine, renderer.textures.hdr, 0, 0, [unknown enum variant]);
        // render@6564
        this.upsamplingPass.render();
        // popTarget@2556
        ctx.engine.popTarget();
        // set_filter@2623
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Main");
    element = new hide.kit.Select@16446(element, "blend", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 6)[0] = {label: "None", value: "None"};
      alloc_array([missing expr], 6)[1] = {label: "Alpha", value: "Alpha"};
      alloc_array([missing expr], 6)[2] = {label: "Add", value: "Add"};
      alloc_array([missing expr], 6)[3] = {label: "Alpha Add", value: "AlphaAdd"};
      alloc_array([missing expr], 6)[4] = {label: "Multiply", value: "Multiply"};
      alloc_array([missing expr], 6)[5] = {label: "Alpha Multiply", value: "AlphaMultiply"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 6)));
    }
    element.fieldName = "blend";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@39618
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.blend = temp.0.get_value();
    };
    // closure : <none>@39619
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "textureSize", 0, 1);
    element = new hide.kit.Range@16892("Texture Size");
    element.fieldName = "textureSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39620
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.textureSize = temp.1.get_value();
    };
    // closure : <none>@39621
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blur", 0, 1);
    element = new hide.kit.Range@16892("Blur");
    element.fieldName = "blur";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39622
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blur = temp.1.get_value();
    };
    // closure : <none>@39623
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Indirect Baking");
    element = new hide.kit.Select@16446(element, "debugIndirect", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = {label: "None", value: "None"};
      alloc_array([missing expr], 5)[1] = {label: "Env", value: "Env"};
      alloc_array([missing expr], 5)[2] = {label: "Diffuse", value: "Diffuse"};
      alloc_array([missing expr], 5)[3] = {label: "Specular", value: "Specular"};
      alloc_array([missing expr], 5)[4] = {label: "Atmosphere", value: "Atmosphere"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 5)));
    }
    element.fieldName = "debugIndirect";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39624
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugIndirect = temp.1.get_value();
    };
    // closure : <none>@39625
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "indirectPower", 0, 5);
    element = new hide.kit.Range@16892("Power");
    element.fieldName = "indirectPower";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39626
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.indirectPower = temp.1.get_value();
    };
    // closure : <none>@39627
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "groundIntensity", 0, 5);
    element = new hide.kit.Range@16892("Ground Power");
    element.fieldName = "groundIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39628
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.groundIntensity = temp.1.get_value();
    };
    // closure : <none>@39629
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "bakeSteps", 0, 10);
    element = new hide.kit.Range@16892("Steps");
    element.int = true;
    element.fieldName = "bakeSteps";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39630
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.bakeSteps = temp.1.get_value();
    };
    // closure : <none>@39631
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "bakeLightSteps", 0, 10);
    element = new hide.kit.Range@16892("Light Steps");
    element.int = true;
    element.fieldName = "bakeLightSteps";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39632
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.bakeLightSteps = temp.1.get_value();
    };
    // closure : <none>@39633
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blurBake", 0, 100);
    element = new hide.kit.Range@16892("Blur [%]");
    element.fieldName = "blurBake";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39634
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blurBake = temp.1.get_value();
    };
    // closure : <none>@39635
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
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
    if (obj["blend"] != null) {
    }
    this.blend = "Alpha";
    if (obj["textureSize"] != null) {
    }
    this.textureSize = 0.5;
    if (obj["blur"] != null) {
    }
    this.blur = 0;
    if (obj["bakeSteps"] != null) {
    }
    this.bakeSteps = 3;
    if (obj["bakeLightSteps"] != null) {
    }
    this.bakeLightSteps = 3;
    if (obj["blurBake"] != null) {
    }
    this.blurBake = 0;
    if (obj["indirectPower"] != null) {
    }
    this.indirectPower = 1;
    if (obj["groundIntensity"] != null) {
    }
    this.groundIntensity = 1;
    if (obj["debugIndirect"] != null) {
    }
    this.debugIndirect = "None";
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.blend = obj.blend;
    this.textureSize = obj.textureSize;
    this.blur = obj.blur;
    this.bakeSteps = obj.bakeSteps;
    this.bakeLightSteps = obj.bakeLightSteps;
    this.blurBake = obj.blurBake;
    this.indirectPower = obj.indirectPower;
    this.groundIntensity = obj.groundIntensity;
    this.debugIndirect = obj.debugIndirect;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.blend != "Alpha") {
      obj["blend"] = this.blend;
    }
    if (this.textureSize != 0.5) {
      obj["textureSize"] = this.textureSize;
    }
    if (this.blur != 0) {
      obj["blur"] = this.blur;
    }
    if (this.bakeSteps != 3) {
      obj["bakeSteps"] = this.bakeSteps;
    }
    if (this.bakeLightSteps != 3) {
      obj["bakeLightSteps"] = this.bakeLightSteps;
    }
    if (this.blurBake != 0) {
      obj["blurBake"] = this.blurBake;
    }
    if (this.indirectPower != 1) {
      obj["indirectPower"] = this.indirectPower;
    }
    if (this.groundIntensity != 1) {
      obj["groundIntensity"] = this.groundIntensity;
    }
    if (this.debugIndirect != "None") {
      obj["debugIndirect"] = this.debugIndirect;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
  }
}

static function <none>(col: h3d.scene.Renderer, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.ctx.camera.frustum, null);
}

static function <none>(o: h3d.scene.Object): prefab.planet.atmosphere.AtmosphereObject {
  // check@14
  if (prefab.planet.atmosphere.$AtmosphereObject.check(o)) {
  }
  return null;
}

static function <none>(o: <none>, _: h3d.scene.Object): h3d.scene.Object {
  if (reg1.name == o) {
    return reg1;
  }
  return null;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.blend = temp.0.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): <none> {
  return reg0.blend;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.textureSize = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): Float {
  return reg0.textureSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): Float {
  return reg0.blur;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugIndirect = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): <none> {
  return reg0.debugIndirect;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.indirectPower = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): Float {
  return reg0.indirectPower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.groundIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): Float {
  return reg0.groundIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.bakeSteps = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): Int {
  return reg0.bakeSteps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.bakeLightSteps = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): Int {
  return reg0.bakeLightSteps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurBake = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.AtmosphereRendering): Float {
  return reg0.blurBake;
}

