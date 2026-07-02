// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.$Atmo extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.desaturate__ = 0;
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@23984
    __constructor__(this);
  }
}

class prefab.planet.$PlanetVolumetricLighting extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.fadeOutRange = 1000;
    this.desaturate = 0.5;
    // __constructor__@23910
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.$PlanetVolumetricLighting.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 45)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "desaturate", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[1] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "fadeOutRange", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "AFTER_FX", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[5] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[6] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: PEnum("hrt.prefab.rfx.VolumetricLightingMode")};
      alloc_array([missing expr], 45)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[9] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "blurDepthThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[11] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "endDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxCamDist", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "distanceOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ditheringIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[16] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "noiseLacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[18] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "noisePersistence", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseTurmoil", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseOctave", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogDensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogUseNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogHeightFalloff", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogEnvPower", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fogBottom", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[26] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "fogTop", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fogEnvColorMult", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[28] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "secondFogColor", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[29] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "secondFogUseNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[30] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "secondFogDensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[31] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "secondFogHeightFalloff", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[32] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "secondFogBottom", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[33] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "secondFogTop", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[34] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "emissiveColor", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[35] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "emissiveIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[36] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "offsetCamHeight", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[37] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 45)[38] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 45)[39] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 45)[40] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 45)[41] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 45)[42] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 45)[43] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 45)[44] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.$PlanetVolumetricLighting.serializablePropsFields = <none>(alloc_array([missing expr], 45));
    }
    return prefab.planet.$PlanetVolumetricLighting.serializablePropsFields;
  }
}

class prefab.planet.PlanetVolumetricLighting extends hrt.prefab.rfx.VolumetricLighting {
  var desaturate: Float;
  var fadeOutRange: Float;
  var planet: prefab.planet.Planet;
  var atmoShader: prefab.planet.Atmo;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.planet.PlanetVolumetricLighting, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.fadeOutRange = 1000;
    this.desaturate = 0.5;
    // __constructor__@23910
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.$PlanetVolumetricLighting.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 45)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "desaturate", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[1] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "fadeOutRange", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "AFTER_FX", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[5] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[6] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: PEnum("hrt.prefab.rfx.VolumetricLightingMode")};
      alloc_array([missing expr], 45)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[9] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "blurDepthThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[11] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "endDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxCamDist", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "distanceOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ditheringIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[16] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "noiseLacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[18] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "noisePersistence", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseTurmoil", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseOctave", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogDensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogUseNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogHeightFalloff", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogEnvPower", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fogBottom", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[26] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "fogTop", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fogEnvColorMult", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[28] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "secondFogColor", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[29] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "secondFogUseNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[30] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "secondFogDensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[31] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "secondFogHeightFalloff", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[32] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "secondFogBottom", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[33] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "secondFogTop", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[34] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "emissiveColor", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[35] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "emissiveIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[36] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "offsetCamHeight", type: [unknown enum variant]};
      alloc_array([missing expr], 45)[37] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 45)[38] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 45)[39] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 45)[40] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 45)[41] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 45)[42] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 45)[43] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 45)[44] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.$PlanetVolumetricLighting.serializablePropsFields = <none>(alloc_array([missing expr], 45));
    }
    return prefab.planet.$PlanetVolumetricLighting.serializablePropsFields;
  }

  function __newInit(c: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(p, c);
    this.vshader = new prefab.planet.PlanetVolumetricLightingShader@34156();
    this.atmoShader = new prefab.planet.Atmo@15741();
  }

  function updateInstance(_: <none>) {
    // updateInstance@6431
    this.updateInstance(propName);
    if (this.planet == null) {
      var p = this._parent;
      while (p != null) {
        // check@14
        if (prefab.planet.$Planet.check(p)) {
        }
        this.planet = null;
        if (this.planet != null) {
          break;
        }
        p = p._parent;
      }
    }
  }

  function execute(step: h3d.scene.Renderer, _: other) {
    var renderer = r;
    renderer.ctx.engine.driver.<field47>("PlanetVolumetricLighting");
    var p = null;
    if (this.planet != null) {
      p = this.planet.local3d;
    }
    if (p == null) {
      return;
    }
    var vshader = this.vshader;
    vshader.maxCamDist__ = 64000;
    // closure : <none>@39455
    // find@3897
    var atmoObject = p.find((o: h3d.scene.Object) -> {
      // check@14
      if (prefab.planet.atmosphere.$AtmosphereObject.check(o)) {
      }
      return null;
    });
    var planetAtmoShader = atmoObject.atmosphereShader;
    // getShader@3478
    if (this.pass.pass.getShader(prefab.planet.$Atmo) == null) {
      // addShader@3472
    }
    this.atmoShader.atmoHeight__ = planetAtmoShader.atmoHeight__;
    this.atmoShader.planetRadius__ = planetAtmoShader.planetRadius__;
    this.atmoShader.liquidRadius__ = planetAtmoShader.liquidRadius__;
    this.atmoShader.planetPos__ = planetAtmoShader.planetPos__;
    this.atmoShader.betaRayleigh__ = planetAtmoShader.betaRayleigh__;
    this.atmoShader.betaMie__ = planetAtmoShader.betaMie__;
    this.atmoShader.sunIntensity__ = planetAtmoShader.sunIntensity__;
    this.atmoShader.densityFalloff__ = planetAtmoShader.densityFalloff__;
    this.atmoShader.g__ = planetAtmoShader.g__;
    this.atmoShader.opacityFalloff__ = planetAtmoShader.opacityFalloff__;
    this.atmoShader.LIGHT_STEPS__ = planetAtmoShader.LIGHT_STEPS__;
    this.atmoShader.STEPS__ = planetAtmoShader.STEPS__;
    this.atmoShader.ditheringNoise__ = planetAtmoShader.ditheringNoise__;
    this.atmoShader.targetSize__ = vshader.targetSize__;
    this.atmoShader.ditheringSize__ = planetAtmoShader.ditheringSize__;
    this.atmoShader.ditheringStrength__ = planetAtmoShader.ditheringStrength__;
    this.atmoShader.color__.x = this.color >> 16 && 255 / 255;
    this.atmoShader.color__.y = this.color >> 8 && 255 / 255;
    this.atmoShader.color__.z = this.color && 255 / 255;
    this.atmoShader.depthMap__ = renderer.textures.albedo.depthBuffer;
    this.atmoShader.constModified = true;
    this.atmoShader.HAS_LUT__ = planetAtmoShader.HAS_LUT__;
    this.atmoShader.lut__ = planetAtmoShader.lut__;
    this.atmoShader.desaturate__ = this.desaturate;
    vshader.planetCenter__ = planetAtmoShader.planetPos__;
    vshader.planetRadius__ = planetAtmoShader.planetRadius__;
    vshader.constModified = true;
    vshader.reverseDepth__ = renderer.ctx.camera.reverseDepth;
    vshader.fadeOutRange__ = this.fadeOutRange;
    this.maxCamDist = 0;
    // execute@23896
    this.execute(r, step);
    renderer.ctx.engine.driver.<field48>();
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Fog");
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
    // closure : <none>@39456
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.blend = temp.0.get_value();
    };
    // closure : <none>@39457
    element.getFieldValue = this.<none>;
    element = new hide.kit.Checkbox@16484(element, "AFTER_FX");
    // set_label@24711
    element.fieldName = "AFTER_FX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39458
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.AFTER_FX = temp.1.get_value();
    };
    // closure : <none>@39459
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "startDistance", 0, 10000);
    element = new hide.kit.Range@16892("Start Distance");
    element.fieldName = "startDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39460
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.startDistance = temp.1.get_value();
    };
    // closure : <none>@39461
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "endDistance", 0, 10000);
    element = new hide.kit.Range@16892("End Distance");
    element.fieldName = "endDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39462
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.endDistance = temp.1.get_value();
    };
    // closure : <none>@39463
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "distanceOpacity", 0, 1);
    element = new hide.kit.Range@16892("Distance Opacity");
    element.fieldName = "distanceOpacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39464
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.distanceOpacity = temp.1.get_value();
    };
    // closure : <none>@39465
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "desaturate", 0, 1);
    element = new hide.kit.Range@16892("Desaturate");
    element.fieldName = "desaturate";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39466
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.desaturate = temp.1.get_value();
    };
    // closure : <none>@39467
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fogDensity", 0, 2);
    element = new hide.kit.Range@16892("Density");
    element.fieldName = "fogDensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39468
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fogDensity = temp.1.get_value();
    };
    // closure : <none>@39469
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fogUseNoise", 0, 1);
    element = new hide.kit.Range@16892("Use noise");
    element.fieldName = "fogUseNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39470
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fogUseNoise = temp.1.get_value();
    };
    // closure : <none>@39471
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fogBottom", 0, 1000);
    element = new hide.kit.Range@16892("Bottom [m]");
    element.fieldName = "fogBottom";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39472
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fogBottom = temp.1.get_value();
    };
    // closure : <none>@39473
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fogTop", 0, 1000);
    element = new hide.kit.Range@16892("Top [m]");
    element.fieldName = "fogTop";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39474
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fogTop = temp.1.get_value();
    };
    // closure : <none>@39475
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fogHeightFalloff", 0, 3);
    element = new hide.kit.Range@16892("Height falloff");
    element.fieldName = "fogHeightFalloff";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39476
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fogHeightFalloff = temp.1.get_value();
    };
    // closure : <none>@39477
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "fadeOutRange");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "fadeOutRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39478
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fadeOutRange = temp.1.get_value();
    };
    // closure : <none>@39479
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Noise");
    element = new hide.kit.Range@16892(element, "noiseOctave", 0, 4);
    element = new hide.kit.Range@16892("Octaves");
    element.int = true;
    element.fieldName = "noiseOctave";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39480
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noiseOctave = temp.1.get_value();
    };
    // closure : <none>@39481
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "noiseScale", 0, 100);
    element = new hide.kit.Range@16892("Scale");
    element.fieldName = "noiseScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39482
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noiseScale = temp.1.get_value();
    };
    // closure : <none>@39483
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "noiseTurmoil", 0, 100);
    element = new hide.kit.Range@16892("Turmoil");
    element.fieldName = "noiseTurmoil";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39484
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noiseTurmoil = temp.1.get_value();
    };
    // closure : <none>@39485
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "noisePersistence", 0, 1);
    element = new hide.kit.Range@16892("Persistence");
    element.fieldName = "noisePersistence";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39486
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noisePersistence = temp.1.get_value();
    };
    // closure : <none>@39487
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "noiseLacunarity", 0, 2);
    element = new hide.kit.Range@16892("Lacunarity");
    element.fieldName = "noiseLacunarity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39488
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noiseLacunarity = temp.1.get_value();
    };
    // closure : <none>@39489
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "noiseSharpness", 0, 2);
    element = new hide.kit.Range@16892("Sharpness");
    element.fieldName = "noiseSharpness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39490
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noiseSharpness = temp.1.get_value();
    };
    // closure : <none>@39491
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Rendering");
    element = new hide.kit.Range@16892(element, "steps", 0, 255);
    element = new hide.kit.Range@16892("Steps");
    element.int = true;
    element.fieldName = "steps";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39492
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.steps = temp.1.get_value();
    };
    // closure : <none>@39493
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blur", 0, 100);
    element = new hide.kit.Range@16892("Blur");
    element.fieldName = "blur";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39494
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blur = temp.1.get_value();
    };
    // closure : <none>@39495
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blurDepthThreshold", 0, 10);
    element = new hide.kit.Range@16892("Blur Depth Threshold");
    element.fieldName = "blurDepthThreshold";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39496
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blurDepthThreshold = temp.1.get_value();
    };
    // closure : <none>@39497
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "ditheringIntensity", 0, 1);
    element = new hide.kit.Range@16892("Dithering Intensity");
    element.fieldName = "ditheringIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39498
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ditheringIntensity = temp.1.get_value();
    };
    // closure : <none>@39499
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
    // copyFromDynamic@23905
    this.copyFromDynamic(obj);
    if (obj["desaturate"] != null) {
    }
    this.desaturate = 0.5;
    if (obj["fadeOutRange"] != null) {
    }
    this.fadeOutRange = 1000;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@23906
    this.copyFromOther(obj);
    obj = obj;
    this.desaturate = obj.desaturate;
    this.fadeOutRange = obj.fadeOutRange;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@23907
    obj = this.copyToDynamic(obj);
    if (this.desaturate != 0.5) {
      obj["desaturate"] = this.desaturate;
    }
    if (this.fadeOutRange != 1000) {
      obj["fadeOutRange"] = this.fadeOutRange;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@23908
    this.postCloneInit();
  }
}

static function <none>(o: h3d.scene.Object): prefab.planet.atmosphere.AtmosphereObject {
  // check@14
  if (prefab.planet.atmosphere.$AtmosphereObject.check(o)) {
  }
  return null;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.blend = temp.0.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): <none> {
  return reg0.blend;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.AFTER_FX = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Bool {
  return reg0.AFTER_FX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.startDistance = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.startDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.endDistance = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.endDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.distanceOpacity = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.distanceOpacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.desaturate = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.desaturate;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogDensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.fogDensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogUseNoise = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.fogUseNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogBottom = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.fogBottom;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogTop = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.fogTop;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogHeightFalloff = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.fogHeightFalloff;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fadeOutRange = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.fadeOutRange;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseOctave = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Int {
  return reg0.noiseOctave;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseScale = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.noiseScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseTurmoil = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.noiseTurmoil;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noisePersistence = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.noisePersistence;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseLacunarity = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.noiseLacunarity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseSharpness = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.noiseSharpness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.steps = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Int {
  return reg0.steps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.blur;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurDepthThreshold = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.blurDepthThreshold;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ditheringIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.PlanetVolumetricLighting): Float {
  return reg0.ditheringIntensity;
}

