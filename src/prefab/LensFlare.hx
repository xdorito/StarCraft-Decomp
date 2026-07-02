// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$ChromaticAberrationShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.threshold__ = 0;
    this.intensity__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

class prefab.LensFlare extends hrt.prefab.rfx.RendererFX {
  var pass: h3d.pass.ScreenFx;
  var blurPass: h3d.pass.Blur;
  var threshold: Float;
  var ghostSpacing: Float;
  var ghostCount: Int;
  var ghostIntensity: Float;
  var chromaticAberrationIntensity: Float;
  var haloIntensity: Float;
  var haloRadius: Float;
  var haloThickness: Float;
  var aspectRatio: Float;
  var blurRadiusBefore: Float;
  var blurRadiusAfter: Float;
  var textureScale: Float;
  var staticTexture: <none>;
  var staticTextureScale: Float;
  var staticTextureIntensity: Float;
  var radialTexture: <none>;
  var radialTextureScale: Float;
  var radialTextureIntensity: Float;
  var radialDisturb: Float;
  var downscaled: h3d.mat.Texture;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$LensFlare.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 27)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "threshold", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ghostSpacing", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ghostCount", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ghostIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[4] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "chromaticAberrationIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "haloIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "haloRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "haloThickness", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "aspectRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurRadiusBefore", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurRadiusAfter", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[11] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "textureScale", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "staticTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "staticTextureScale", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "staticTextureIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "radialTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radialTextureScale", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radialTextureIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[18] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "radialDisturb", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[19] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 27)[20] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 27)[21] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[22] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 27)[26] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$LensFlare.serializablePropsFields = <none>(alloc_array([missing expr], 27));
    }
    return prefab.$LensFlare.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.LensFlare, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.radialDisturb = 0.1;
    this.radialTextureIntensity = 1;
    this.radialTextureScale = 1;
    this.staticTextureIntensity = 1;
    this.staticTextureScale = 1;
    this.textureScale = 0.5;
    this.blurRadiusAfter = 1;
    this.blurRadiusBefore = 1;
    this.aspectRatio = 1;
    this.haloThickness = 1;
    this.haloRadius = 1;
    this.haloIntensity = 1;
    this.chromaticAberrationIntensity = 10;
    this.ghostIntensity = 1;
    this.ghostCount = 1;
    this.ghostSpacing = 1;
    this.threshold = 1;
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }

  function makeInstance() {
    // makeInstance@4771
    this.makeInstance();
    this.pass = new h3d.pass.ScreenFx@972(new prefab.LensFlareRFXShader@33370(), null);
    // setBlendMode@3467
    this.pass.pass.setBlendMode([unknown enum variant]);
    // set_depthTest@3497
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    // isOfType@387
    if (isOfType(r, gfx.$Renderer)) {
    }
    if (r.underWater) {
      return;
    }
    if (step == [unknown enum variant]) {
      r.passObjects("Lensflare");
      var renderer = r;
      // get@4320
      var passes = r.get("lensflare");
      // closure : <none>@38450
      while (passes.current != null) {
        if (passes.current.obj.cullingCollider == null) {
        }
        if (passes.current.obj.cullingCollider != null) {
        }
        if (r.<none>(reg12)) {
          if (null == null) {
          }
          passes.current.next = reg13;
        }
        if (passes.discarded == null) {
        }
        reg14.next = reg15;
      }
      if (reg13 != null) {
        reg13.next = null;
      }
      if (reg15 != null) {
        reg15.next = null;
      }
      passes.current = reg14;
      passes.discarded = reg16;
      passes.lastDisc = reg15;
      if (passes.current == null) {
        return;
      }
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var lensflareTarget = allocTarget(r.ctx.textures, "downscaled", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), true, [unknown enum variant], null);
      // clear@2612
      lensflareTarget.clear(0, 0, null);
      // pushTarget@2552
      pushTarget(r.ctx.engine, lensflareTarget, null, null, null);
      renderer.defaultPass.ctx(passes, null);
      // popTarget@2556
      r.ctx.engine.popTarget();
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      this.downscaled = allocTarget(r.ctx.textures, "downscaled", math_round(r.ctx.renderResolutionWidth * this.textureScale), math_round(r.ctx.renderResolutionHeight * this.textureScale), false, [unknown enum variant], null);
      var chromaticAberration = new h3d.pass.ScreenFx@972(new prefab.ChromaticAberrationShader@33385(), null);
      chromaticAberration.shader.intensity__ = this.chromaticAberrationIntensity * 0.001;
      chromaticAberration.shader.texture__ = lensflareTarget;
      chromaticAberration.shader.threshold__ = this.threshold;
      // pushTarget@2552
      pushTarget(r.ctx.engine, this.downscaled, null, null, null);
      // render@6564
      chromaticAberration.render();
      // set_radius@9328
      // apply@9335
      this.blurPass.apply(r.ctx, this.downscaled, null);
      // popTarget@2556
      r.ctx.engine.popTarget();
    }
    if (step == [unknown enum variant]) {
      if (this.downscaled == null) {
        return;
      }
      r.passObjects("LensflareApply");
      var shader = this.pass.shader;
      shader.texture__ = this.downscaled;
      shader.ghostSpacing__ = this.ghostSpacing;
      shader.ghostCount__ = this.ghostCount;
      shader.ghostIntensity__ = this.ghostIntensity;
      shader.haloIntensity__ = this.haloIntensity;
      shader.haloRadius__ = this.haloRadius;
      shader.haloThickness__ = this.haloThickness;
      shader.aspectRatio__ = this.aspectRatio * this.downscaled.height / this.downscaled.width;
      shader.viewProj__ = r.ctx.camera.m;
      if (this.staticTexture != null) {
        // load@11797
        // toTexture@11785
      } else {
        // fromColor@2883
      }
      shader.staticTexture__ = fromColor(-1, null);
      // set_wrap@2624
      shader.staticTextureIntensity__ = 1 - this.staticTextureIntensity;
      shader.staticTextureScale__ = this.staticTextureScale;
      if (this.radialTexture != null) {
        // load@11797
        // toTexture@11785
      } else {
        // fromColor@2883
      }
      shader.radialTexture__ = fromColor(-1, null);
      // set_wrap@2624
      shader.radialTextureScale__ = this.radialTextureScale;
      shader.radialTextureIntensity__ = 1 - this.radialTextureIntensity;
      shader.radialDisturb__ = this.radialDisturb * 0.003;
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var upscaled = allocTarget(r.ctx.textures, "upscaled", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, [unknown enum variant], null);
      // clear@2612
      upscaled.clear(0, 0, null);
      // pushTarget@2552
      pushTarget(r.ctx.engine, upscaled, null, null, null);
      // render@6564
      this.pass.render();
      // popTarget@2556
      r.ctx.engine.popTarget();
      // getCurrentTarget@2551
      // run@18504
      run(upscaled, r.ctx.engine.getCurrentTarget(), [unknown enum variant], null, null, null, null);
      this.downscaled = null;
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "General");
    element = new hide.kit.Range@16892(element, "aspectRatio", 0, 1);
    element = new hide.kit.Range@16892("Aspect Ratio");
    element.fieldName = "aspectRatio";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38451
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.aspectRatio = temp.0.get_value();
    };
    // closure : <none>@38452
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Ghost");
    element = new hide.kit.Range@16892(element, "ghostCount", 0, 10);
    element = new hide.kit.Range@16892("Ghost Count");
    element.int = true;
    element.fieldName = "ghostCount";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38453
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ghostCount = temp.1.get_value();
    };
    // closure : <none>@38454
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "ghostSpacing", 0, 1);
    element = new hide.kit.Range@16892("Ghost Spacing");
    element.fieldName = "ghostSpacing";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38455
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ghostSpacing = temp.1.get_value();
    };
    // closure : <none>@38456
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "ghostIntensity", 0, 1);
    element = new hide.kit.Range@16892("Ghost Intensity");
    element.fieldName = "ghostIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38457
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ghostIntensity = temp.1.get_value();
    };
    // closure : <none>@38458
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "threshold", 0, 1);
    element = new hide.kit.Range@16892("Ghost Threshold");
    element.fieldName = "threshold";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38459
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.threshold = temp.1.get_value();
    };
    // closure : <none>@38460
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Chromatic abberation");
    element = new hide.kit.Range@16892(element, "chromaticAberrationIntensity", 0, 100);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "chromaticAberrationIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38461
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.chromaticAberrationIntensity = temp.1.get_value();
    };
    // closure : <none>@38462
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Halo");
    element = new hide.kit.Range@16892(element, "haloIntensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "haloIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38463
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.haloIntensity = temp.1.get_value();
    };
    // closure : <none>@38464
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "haloRadius", 0, 1);
    element = new hide.kit.Range@16892("Radius");
    element.fieldName = "haloRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38465
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.haloRadius = temp.1.get_value();
    };
    // closure : <none>@38466
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "haloThickness", 0, 1);
    element = new hide.kit.Range@16892("Thickness");
    element.fieldName = "haloThickness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38467
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.haloThickness = temp.1.get_value();
    };
    // closure : <none>@38468
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Blur");
    element = new hide.kit.Range@16892(element, "blurRadiusBefore", 0, 3);
    element = new hide.kit.Range@16892("Blur");
    element.fieldName = "blurRadiusBefore";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38469
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blurRadiusBefore = temp.1.get_value();
    };
    // closure : <none>@38470
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "textureScale", 0, 1);
    element = new hide.kit.Range@16892("Texture Scale");
    element.fieldName = "textureScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38471
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.textureScale = temp.1.get_value();
    };
    // closure : <none>@38472
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Lens");
    element = new hide.kit.File@16481(element, "staticTexture");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "staticTexture";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38473
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.staticTexture = temp.1.get_value();
    };
    // closure : <none>@38474
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "staticTextureScale", 0, 1);
    element = new hide.kit.Range@16892("Scale");
    element.fieldName = "staticTextureScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38475
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.staticTextureScale = temp.1.get_value();
    };
    // closure : <none>@38476
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "staticTextureIntensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "staticTextureIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38477
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.staticTextureIntensity = temp.1.get_value();
    };
    // closure : <none>@38478
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "radialTexture");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "radialTexture";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38479
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.radialTexture = temp.1.get_value();
    };
    // closure : <none>@38480
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "radialTextureScale", 0, 1);
    element = new hide.kit.Range@16892("Scale");
    element.fieldName = "radialTextureScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38481
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.radialTextureScale = temp.1.get_value();
    };
    // closure : <none>@38482
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "radialTextureIntensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "radialTextureIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38483
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.radialTextureIntensity = temp.1.get_value();
    };
    // closure : <none>@38484
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "radialDisturb", 0, 1);
    element = new hide.kit.Range@16892("Disturb");
    element.fieldName = "radialDisturb";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38485
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.radialDisturb = temp.1.get_value();
    };
    // closure : <none>@38486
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
    if (obj["threshold"] != null) {
    }
    this.threshold = 1;
    if (obj["ghostSpacing"] != null) {
    }
    this.ghostSpacing = 1;
    if (obj["ghostCount"] != null) {
    }
    this.ghostCount = 1;
    if (obj["ghostIntensity"] != null) {
    }
    this.ghostIntensity = 1;
    if (obj["chromaticAberrationIntensity"] != null) {
    }
    this.chromaticAberrationIntensity = 10;
    if (obj["haloIntensity"] != null) {
    }
    this.haloIntensity = 1;
    if (obj["haloRadius"] != null) {
    }
    this.haloRadius = 1;
    if (obj["haloThickness"] != null) {
    }
    this.haloThickness = 1;
    if (obj["aspectRatio"] != null) {
    }
    this.aspectRatio = 1;
    if (obj["blurRadiusBefore"] != null) {
    }
    this.blurRadiusBefore = 1;
    if (obj["blurRadiusAfter"] != null) {
    }
    this.blurRadiusAfter = 1;
    if (obj["textureScale"] != null) {
    }
    this.textureScale = 0.5;
    this.staticTexture = obj["staticTexture"];
    if (obj["staticTextureScale"] != null) {
    }
    this.staticTextureScale = 1;
    if (obj["staticTextureIntensity"] != null) {
    }
    this.staticTextureIntensity = 1;
    this.radialTexture = obj["radialTexture"];
    if (obj["radialTextureScale"] != null) {
    }
    this.radialTextureScale = 1;
    if (obj["radialTextureIntensity"] != null) {
    }
    this.radialTextureIntensity = 1;
    if (obj["radialDisturb"] != null) {
    }
    this.radialDisturb = 0.1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.threshold = obj.threshold;
    this.ghostSpacing = obj.ghostSpacing;
    this.ghostCount = obj.ghostCount;
    this.ghostIntensity = obj.ghostIntensity;
    this.chromaticAberrationIntensity = obj.chromaticAberrationIntensity;
    this.haloIntensity = obj.haloIntensity;
    this.haloRadius = obj.haloRadius;
    this.haloThickness = obj.haloThickness;
    this.aspectRatio = obj.aspectRatio;
    this.blurRadiusBefore = obj.blurRadiusBefore;
    this.blurRadiusAfter = obj.blurRadiusAfter;
    this.textureScale = obj.textureScale;
    this.staticTexture = obj.staticTexture;
    this.staticTextureScale = obj.staticTextureScale;
    this.staticTextureIntensity = obj.staticTextureIntensity;
    this.radialTexture = obj.radialTexture;
    this.radialTextureScale = obj.radialTextureScale;
    this.radialTextureIntensity = obj.radialTextureIntensity;
    this.radialDisturb = obj.radialDisturb;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.threshold != 1) {
      obj["threshold"] = this.threshold;
    }
    if (this.ghostSpacing != 1) {
      obj["ghostSpacing"] = this.ghostSpacing;
    }
    if (this.ghostCount != 1) {
      obj["ghostCount"] = this.ghostCount;
    }
    if (this.ghostIntensity != 1) {
      obj["ghostIntensity"] = this.ghostIntensity;
    }
    if (this.chromaticAberrationIntensity != 10) {
      obj["chromaticAberrationIntensity"] = this.chromaticAberrationIntensity;
    }
    if (this.haloIntensity != 1) {
      obj["haloIntensity"] = this.haloIntensity;
    }
    if (this.haloRadius != 1) {
      obj["haloRadius"] = this.haloRadius;
    }
    if (this.haloThickness != 1) {
      obj["haloThickness"] = this.haloThickness;
    }
    if (this.aspectRatio != 1) {
      obj["aspectRatio"] = this.aspectRatio;
    }
    if (this.blurRadiusBefore != 1) {
      obj["blurRadiusBefore"] = this.blurRadiusBefore;
    }
    if (this.blurRadiusAfter != 1) {
      obj["blurRadiusAfter"] = this.blurRadiusAfter;
    }
    if (this.textureScale != 0.5) {
      obj["textureScale"] = this.textureScale;
    }
    if (this.staticTexture != null) {
      obj["staticTexture"] = this.staticTexture;
    }
    if (this.staticTextureScale != 1) {
      obj["staticTextureScale"] = this.staticTextureScale;
    }
    if (this.staticTextureIntensity != 1) {
      obj["staticTextureIntensity"] = this.staticTextureIntensity;
    }
    if (this.radialTexture != null) {
      obj["radialTexture"] = this.radialTexture;
    }
    if (this.radialTextureScale != 1) {
      obj["radialTextureScale"] = this.radialTextureScale;
    }
    if (this.radialTextureIntensity != 1) {
      obj["radialTextureIntensity"] = this.radialTextureIntensity;
    }
    if (this.radialDisturb != 0.1) {
      obj["radialDisturb"] = this.radialDisturb;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }
}

static function <none>(col: h3d.scene.Renderer, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.ctx.camera.frustum, null);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.aspectRatio = temp.0.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.aspectRatio;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ghostCount = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Int {
  return reg0.ghostCount;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ghostSpacing = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.ghostSpacing;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ghostIntensity = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.ghostIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.threshold = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.threshold;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.chromaticAberrationIntensity = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.chromaticAberrationIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.haloIntensity = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.haloIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.haloRadius = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.haloRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.haloThickness = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.haloThickness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurRadiusBefore = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.blurRadiusBefore;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.textureScale = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.textureScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.staticTexture = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): <none> {
  return reg0.staticTexture;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.staticTextureScale = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.staticTextureScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.staticTextureIntensity = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.staticTextureIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radialTexture = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): <none> {
  return reg0.radialTexture;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radialTextureScale = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.radialTextureScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radialTextureIntensity = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.radialTextureIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radialDisturb = temp.1.get_value();
}

static function <none>(_: prefab.LensFlare): Float {
  return reg0.radialDisturb;
}

