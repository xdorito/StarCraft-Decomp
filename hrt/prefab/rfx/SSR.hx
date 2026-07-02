// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$SSR extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.vignettingSmoothness = 0.35;
    this.vignettingRadius = 1;
    this.support4K = false;
    this.rayMarchingResolution = 0.5;
    this.minAngle = 5;
    this.maxRoughness = 0.75;
    this.useRoughness = true;
    this.useMask = false;
    this.textureSize = 0.5;
    this.blurRadius = 1;
    this.thicknessValue = 0.0001;
    this.colorMul = 1;
    this.intensity = 1;
    this.debugSSRMask = false;
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$SSR.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugSSRMask", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "colorMul", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: 0.0001, hasSetter: false, meta: new dynobj@10325(), name: "thicknessValue", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[5] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "textureSize", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useMask", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "useRoughness", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[8] = {defaultValue: 0.75, hasSetter: false, meta: new dynobj@10325(), name: "maxRoughness", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[9] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "minAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[10] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "rayMarchingResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "support4K", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "vignettingRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[13] = {defaultValue: 0.35, hasSetter: false, meta: new dynobj@10325(), name: "vignettingSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 22)[15] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 22)[16] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 22)[21] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$SSR.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.rfx.$SSR.serializablePropsFields;
  }
}

class hrt.prefab.rfx.SSR extends hrt.prefab.rfx.RendererFX {
  var ssrPass: h3d.pass.ScreenFx;
  var blurPass: h3d.pass.Blur;
  var ssr: h3d.mat.Texture;
  var normalMaskOutput: h3d.pass.Output;
  var debugSSRMask: Bool;
  var intensity: Float;
  var colorMul: Float;
  var thicknessValue: Float;
  var blurRadius: Float;
  var textureSize: Float;
  var useMask: Bool;
  var useRoughness: Bool;
  var maxRoughness: Float;
  var minAngle: Float;
  var rayMarchingResolution: Float;
  var support4K: Bool;
  var vignettingRadius: Float;
  var vignettingSmoothness: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.SSR, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.vignettingSmoothness = 0.35;
    this.vignettingRadius = 1;
    this.support4K = false;
    this.rayMarchingResolution = 0.5;
    this.minAngle = 5;
    this.maxRoughness = 0.75;
    this.useRoughness = true;
    this.useMask = false;
    this.textureSize = 0.5;
    this.blurRadius = 1;
    this.thicknessValue = 0.0001;
    this.colorMul = 1;
    this.intensity = 1;
    this.debugSSRMask = false;
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$SSR.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugSSRMask", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "colorMul", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: 0.0001, hasSetter: false, meta: new dynobj@10325(), name: "thicknessValue", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[5] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "textureSize", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useMask", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "useRoughness", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[8] = {defaultValue: 0.75, hasSetter: false, meta: new dynobj@10325(), name: "maxRoughness", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[9] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "minAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[10] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "rayMarchingResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "support4K", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "vignettingRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[13] = {defaultValue: 0.35, hasSetter: false, meta: new dynobj@10325(), name: "vignettingSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 22)[15] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 22)[16] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 22)[21] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$SSR.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.rfx.$SSR.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.ssrPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.SSRShader@28570(), null);
    [missing expr][0] = Value("output.normal", 3);
    [missing expr][0] = [unknown enum variant];
    [missing expr][1] = Swiz(Value("output.color", null), null);
    [missing expr][0] = Vec4(null);
    this.normalMaskOutput = new h3d.pass.Output@905("ssrNormalMask", null);
  }

  function execute(step: h3d.scene.Renderer, _: other) {
    if (this.enabled) {
      if (!this.debugSSRMask) {
      }
    }
    if (!this.useRoughness) {
      if (!this.useMask) {
        return;
      }
    }
    r.passObjects("SSR");
    var ssrShader = this.ssrPass.shader;
    // get@3727
    var hdrMap = r.ctx.globals.get("hdrMap");
    ssrShader.hdrMap__ = hdrMap;
    var pbrRenderer = r;
    ssrShader.roughnessMap__ = pbrRenderer.textures.pbr;
    // get@3727
    var normalMap = r.ctx.globals.get("normalMap")["texture"];
    ssrShader.normalMap__ = normalMap;
    // getCurrentTarget@2551
    var t = r.ctx.engine.getCurrentTarget();
    if (t == null) {
    }
    if (t == null) {
    }
    ssrShader.texSize__ = new h3d.VectorImpl@664(t.width, t.height, 0);
    ssrShader.colorMul__ = this.colorMul;
    ssrShader.intensity__ = this.intensity;
    ssrShader.thickness__ = this.thicknessValue;
    ssrShader.maxRoughness__ = this.maxRoughness;
    ssrShader.constModified = true;
    ssrShader.USE_ROUGHNESS__ = this.useRoughness;
    if (this.minAngle == 0) {
      ssrShader.constModified = true;
      ssrShader.CHECK_ANGLE__ = false;
    }
    // math_cos@16700
    ssrShader.minCosAngle__ = math_cos(this.minAngle * 3.141592653589793 / 180);
    var resRescale = 1;
    if (!this.support4K) {
    }
    resRescale = 1;
    ssrShader.rayMarchingResolution__ = this.rayMarchingResolution / resRescale;
    ssrShader.cameraView__ = r.ctx.camera.mcam;
    // getInverseView@4115
    ssrShader.cameraInverseView__ = r.ctx.camera.getInverseView();
    ssrShader.cameraProj__ = r.ctx.camera.mproj;
    // getInverseProj@4114
    ssrShader.cameraInverseProj__ = r.ctx.camera.getInverseProj();
    ssrShader.cameraPos__ = r.ctx.camera.pos;
    ssrShader.vignettingRadius__ = this.vignettingRadius;
    ssrShader.vignettingSoftness__ = this.vignettingSmoothness;
    ssrShader.depthBuffer__ = pbrRenderer.textures.albedo.depthBuffer;
    switch (ssrShader.depthBuffer__.format.constructorIndex) {
      default:
        // thrown@23
        throw thrown("not a depthBuffer")
        var depthBufferBits = 16;
      case 24:
        depthBufferBits = 24;
      case 26:
        depthBufferBits = 32;
    }
    ssrShader.depthBufferPrecision__ = 1 << depthBufferBits;
    // getCameraFrustumBuffer@4039
    ssrShader.frustum__ = r.ctx.getCameraFrustumBuffer();
    ssrShader.constModified = true;
    ssrShader.USE_MASK__ = this.useMask;
    // math_round@16697
    // math_round@16697
    // allocTarget@3741
    this.ssr = allocTarget(r.ctx.textures, "ssr", math_round(r.ctx.renderResolutionWidth * this.textureSize / resRescale), math_round(r.ctx.renderResolutionHeight * this.textureSize / resRescale), false, hdrMap.format, null);
    // clear@2612
    this.ssr.clear(0, 0, null);
    // pushTarget@2552
    pushTarget(r.ctx.engine, this.ssr, null, null, null);
    // render@6564
    this.ssrPass.render();
    // popTarget@2556
    r.ctx.engine.popTarget();
    // set_radius@9328
    // apply@9335
    this.blurPass.apply(r.ctx, this.ssr, null);
    // getCurrentTarget@2551
    // run@18504
    run(this.ssr, r.ctx.engine.getCurrentTarget(), [unknown enum variant], null, null, null, null);
  }

  function drawMask(step: h3d.scene.Renderer, _: other) {
    if (!this.useMask) {
      return;
    }
    // math_round@16697
    // math_round@16697
    // allocTarget@3741
    var ssrNormalMask = allocTarget(r.ctx.textures, "ssrNormalMask", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), true, [unknown enum variant], null);
    // clear@2612
    ssrNormalMask.clear(0, 0, null);
    // pushTarget@2552
    pushTarget(r.ctx.engine, ssrNormalMask, null, null, null);
    // check@14
    var pbrRenderer = if (h3d.scene.pbr.$Renderer.check(r)) {
      r;
    } else {
      null;
    };
    // setContext@4330
    this.normalMaskOutput.setContext(r.ctx);
    if (pbrRenderer != null) {
      // get@4320
      this.normalMaskOutput.ctx(r.get("ssrNormalMask"), null);
    }
    // popTarget@2556
    r.ctx.engine.popTarget();
    this.ssrPass.shader.ssrNormalMask__ = ssrNormalMask;
    if (this.debugSSRMask) {
      // getCurrentTarget@2551
      var hdr = r.ctx.engine.getCurrentTarget();
      // clear@2612
      hdr.clear(0, null, null);
      // run@18504
      run(ssrNormalMask, hdr, [unknown enum variant], null, null, null, null);
      return;
    }
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      // drawMask@34639
      this.drawMask(r, step);
      // execute@34638
      this.execute(r, step);
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "SSR");
    element = new hide.kit.Checkbox@16484(element, "useMask");
    // set_label@24711
    element.fieldName = "useMask";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34647
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.useMask = temp.0.get_value();
    };
    // closure : <none>@34648
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "useRoughness");
    // set_label@24711
    element.fieldName = "useRoughness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34649
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.useRoughness = temp.1.get_value();
    };
    // closure : <none>@34650
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "intensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "intensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34651
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.intensity = temp.1.get_value();
    };
    // closure : <none>@34652
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "colorMul", 0, 1);
    element = new hide.kit.Range@16892("Color Mul");
    element.fieldName = "colorMul";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34653
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.colorMul = temp.1.get_value();
    };
    // closure : <none>@34654
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxRoughness", 0, 1);
    element = new hide.kit.Range@16892("Max Roughness");
    element.fieldName = "maxRoughness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34655
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxRoughness = temp.1.get_value();
    };
    // closure : <none>@34656
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "minAngle", 0, 90);
    element = new hide.kit.Range@16892("Min Angle");
    element.fieldName = "minAngle";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34657
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minAngle = temp.1.get_value();
    };
    // closure : <none>@34658
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "thicknessValue", 0, 1);
    element = new hide.kit.Range@16892("Thickness");
    element.fieldName = "thicknessValue";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34659
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.thicknessValue = temp.1.get_value();
    };
    // closure : <none>@34660
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "rayMarchingResolution", 0, 1);
    element = new hide.kit.Range@16892("Ray marching resolution");
    element.fieldName = "rayMarchingResolution";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34661
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.rayMarchingResolution = temp.1.get_value();
    };
    // closure : <none>@34662
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blurRadius", 0, 5);
    element = new hide.kit.Range@16892("Blur radius");
    element.fieldName = "blurRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34663
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blurRadius = temp.1.get_value();
    };
    // closure : <none>@34664
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "textureSize", 0, 1);
    element = new hide.kit.Range@16892("Texture size");
    element.fieldName = "textureSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34665
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.textureSize = temp.1.get_value();
    };
    // closure : <none>@34666
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "support4K");
    // set_label@24711
    element.fieldName = "support4K";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34667
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.support4K = temp.1.get_value();
    };
    // closure : <none>@34668
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "vignettingRadius", 0, 1);
    element = new hide.kit.Range@16892("Vignetting radius");
    element.fieldName = "vignettingRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34669
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.vignettingRadius = temp.1.get_value();
    };
    // closure : <none>@34670
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "vignettingSmoothness", 0, 1);
    element = new hide.kit.Range@16892("Vignetting smoothness");
    element.fieldName = "vignettingSmoothness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34671
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.vignettingSmoothness = temp.1.get_value();
    };
    // closure : <none>@34672
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Debug");
    element = new hide.kit.Checkbox@16484(element, "debugSSRMask");
    // set_label@24711
    element.fieldName = "debugSSRMask";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34673
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugSSRMask = temp.1.get_value();
    };
    // closure : <none>@34674
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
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
    if (obj["debugSSRMask"] != null) {
    }
    if (obj["debugSSRMask"]) {
    }
    this.debugSSRMask = false;
    if (obj["intensity"] != null) {
    }
    this.intensity = 1;
    if (obj["colorMul"] != null) {
    }
    this.colorMul = 1;
    if (obj["thicknessValue"] != null) {
    }
    this.thicknessValue = 0.0001;
    if (obj["blurRadius"] != null) {
    }
    this.blurRadius = 1;
    if (obj["textureSize"] != null) {
    }
    this.textureSize = 0.5;
    if (obj["useMask"] != null) {
    }
    if (obj["useMask"]) {
    }
    this.useMask = false;
    if (obj["useRoughness"] != null) {
    }
    this.useRoughness = true;
    if (obj["maxRoughness"] != null) {
    }
    this.maxRoughness = 0.75;
    if (obj["minAngle"] != null) {
    }
    this.minAngle = 5;
    if (obj["rayMarchingResolution"] != null) {
    }
    this.rayMarchingResolution = 0.5;
    if (obj["support4K"] != null) {
    }
    if (obj["support4K"]) {
    }
    this.support4K = false;
    if (obj["vignettingRadius"] != null) {
    }
    this.vignettingRadius = 1;
    if (obj["vignettingSmoothness"] != null) {
    }
    this.vignettingSmoothness = 0.35;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.debugSSRMask = obj.debugSSRMask;
    this.intensity = obj.intensity;
    this.colorMul = obj.colorMul;
    this.thicknessValue = obj.thicknessValue;
    this.blurRadius = obj.blurRadius;
    this.textureSize = obj.textureSize;
    this.useMask = obj.useMask;
    this.useRoughness = obj.useRoughness;
    this.maxRoughness = obj.maxRoughness;
    this.minAngle = obj.minAngle;
    this.rayMarchingResolution = obj.rayMarchingResolution;
    this.support4K = obj.support4K;
    this.vignettingRadius = obj.vignettingRadius;
    this.vignettingSmoothness = obj.vignettingSmoothness;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.debugSSRMask != false) {
      obj["debugSSRMask"] = this.debugSSRMask;
    }
    if (this.intensity != 1) {
      obj["intensity"] = this.intensity;
    }
    if (this.colorMul != 1) {
      obj["colorMul"] = this.colorMul;
    }
    if (this.thicknessValue != 0.0001) {
      obj["thicknessValue"] = this.thicknessValue;
    }
    if (this.blurRadius != 1) {
      obj["blurRadius"] = this.blurRadius;
    }
    if (this.textureSize != 0.5) {
      obj["textureSize"] = this.textureSize;
    }
    if (this.useMask != false) {
      obj["useMask"] = this.useMask;
    }
    if (this.useRoughness != true) {
      obj["useRoughness"] = this.useRoughness;
    }
    if (this.maxRoughness != 0.75) {
      obj["maxRoughness"] = this.maxRoughness;
    }
    if (this.minAngle != 5) {
      obj["minAngle"] = this.minAngle;
    }
    if (this.rayMarchingResolution != 0.5) {
      obj["rayMarchingResolution"] = this.rayMarchingResolution;
    }
    if (this.support4K != false) {
      obj["support4K"] = this.support4K;
    }
    if (this.vignettingRadius != 1) {
      obj["vignettingRadius"] = this.vignettingRadius;
    }
    if (this.vignettingSmoothness != 0.35) {
      obj["vignettingSmoothness"] = this.vignettingSmoothness;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.useMask = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Bool {
  return reg0.useMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useRoughness = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Bool {
  return reg0.useRoughness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorMul = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.colorMul;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxRoughness = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.maxRoughness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minAngle = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.minAngle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.thicknessValue = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.thicknessValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rayMarchingResolution = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.rayMarchingResolution;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.blurRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.textureSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.textureSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.support4K = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Bool {
  return reg0.support4K;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.vignettingRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.vignettingRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.vignettingSmoothness = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Float {
  return reg0.vignettingSmoothness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugSSRMask = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.SSR): Bool {
  return reg0.debugSSRMask;
}

