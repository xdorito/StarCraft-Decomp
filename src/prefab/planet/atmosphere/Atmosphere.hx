// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.atmosphere.$Atmosphere extends hl.Class {
  var ATMO_CONFIG_FILE: <none>;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.opacityOutside = 1;
    this.opacityInside = 0.11;
    this.haze = 0;
    this.scattering = 1;
    this.g = 0.9;
    this.falloffOutside = 5.2;
    this.falloffInside = 10;
    this.intensityOutside = 8;
    this.intensityInside = 10;
    this.heightOutsideRatio = 20;
    this.heightInsideRatio = 70;
    this.ditheringStrength = 0.25;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.atmosphere.$Atmosphere.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 30)[0] = {defaultValue: 0.25, hasSetter: false, meta: new dynobj@10325(), name: "ditheringStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[1] = {defaultValue: 70, hasSetter: false, meta: new dynobj@10325(), name: "heightInsideRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[2] = {defaultValue: 20, hasSetter: false, meta: new dynobj@10325(), name: "heightOutsideRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[3] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "intensityInside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[4] = {defaultValue: 8, hasSetter: false, meta: new dynobj@10325(), name: "intensityOutside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[5] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "falloffInside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[6] = {defaultValue: 5.2, hasSetter: false, meta: new dynobj@10325(), name: "falloffOutside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[7] = {defaultValue: 0.9, hasSetter: false, meta: new dynobj@10325(), name: "g", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scattering", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "haze", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[10] = {defaultValue: 0.11, hasSetter: false, meta: new dynobj@10325(), name: "opacityInside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "opacityOutside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "lut", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 30)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 30)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 30)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[22] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 30)[23] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 30)[24] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 30)[25] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 30)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 30)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 30)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 30)[29] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.atmosphere.$Atmosphere.serializablePropsFields = <none>(alloc_array([missing expr], 30));
    }
    return prefab.planet.atmosphere.$Atmosphere.serializablePropsFields;
  }

  dynamic function wavelength(p: Float): Float {
    // math_pow@620
    return math_pow(v, p);
  }
}

class prefab.planet.atmosphere.Atmosphere extends hrt.prefab.Object3D {
  var commonParams: prefab.planet.atmosphere.AtmoCommonParams;
  var ditheringStrength: Float;
  var heightInsideRatio: Float;
  var heightOutsideRatio: Float;
  var intensityInside: Float;
  var intensityOutside: Float;
  var falloffInside: Float;
  var falloffOutside: Float;
  var g: Float;
  var scattering: Float;
  var haze: Float;
  var opacityInside: Float;
  var opacityOutside: Float;
  var lut: <none>;
  static var ATMO_CONFIG_FILE: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.planet.atmosphere.Atmosphere, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.opacityOutside = 1;
    this.opacityInside = 0.11;
    this.haze = 0;
    this.scattering = 1;
    this.g = 0.9;
    this.falloffOutside = 5.2;
    this.falloffInside = 10;
    this.intensityOutside = 8;
    this.intensityInside = 10;
    this.heightOutsideRatio = 20;
    this.heightInsideRatio = 70;
    this.ditheringStrength = 0.25;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.atmosphere.$Atmosphere.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 30)[0] = {defaultValue: 0.25, hasSetter: false, meta: new dynobj@10325(), name: "ditheringStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[1] = {defaultValue: 70, hasSetter: false, meta: new dynobj@10325(), name: "heightInsideRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[2] = {defaultValue: 20, hasSetter: false, meta: new dynobj@10325(), name: "heightOutsideRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[3] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "intensityInside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[4] = {defaultValue: 8, hasSetter: false, meta: new dynobj@10325(), name: "intensityOutside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[5] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "falloffInside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[6] = {defaultValue: 5.2, hasSetter: false, meta: new dynobj@10325(), name: "falloffOutside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[7] = {defaultValue: 0.9, hasSetter: false, meta: new dynobj@10325(), name: "g", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scattering", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "haze", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[10] = {defaultValue: 0.11, hasSetter: false, meta: new dynobj@10325(), name: "opacityInside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "opacityOutside", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "lut", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 30)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 30)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 30)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 30)[22] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 30)[23] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 30)[24] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 30)[25] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 30)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 30)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 30)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 30)[29] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.atmosphere.$Atmosphere.serializablePropsFields = <none>(alloc_array([missing expr], 30));
    }
    return prefab.planet.atmosphere.$Atmosphere.serializablePropsFields;
  }

  static function wavelength(v: Float, p: Float): Float {
    // math_pow@620
    return math_pow(v, p);
  }

  function get_ATMO_CONFIG_PATH(): <none> {
    // __add__@21
    return "res/" + prefab.planet.atmosphere.$Atmosphere.ATMO_CONFIG_FILE;
  }

  function save(): Dynamic {
    // get_ATMO_CONFIG_PATH@24089
    // save@4811
    // print@16673
    // saveContent@15991
    saveContent(this.get_ATMO_CONFIG_PATH(), print(this.commonParams.save(), null, "	"));
    // save@4811
    return this.save();
  }

  function loadCommonParams() {
    // get_ATMO_CONFIG_PATH@24089
    // exists@407
    if (exists(this.get_ATMO_CONFIG_PATH())) {
      // get_ATMO_CONFIG_PATH@24089
      // read@15996
      // readAll@14338
      // toString@365
      var content = read(this.get_ATMO_CONFIG_PATH(), null).readAll(null).toString();
      // doParse@16689
      // createFromDynamic@4844
      this.commonParams = createFromDynamic(new haxe.format.JsonParser@10669(content).doParse(), null, null);
    } else {
      this.commonParams = new prefab.planet.atmosphere.AtmoCommonParams@7282(null, null);
    }
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(data);
    // loadCommonParams@24091
    this.loadCommonParams();
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(data);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    if (this.commonParams == null) {
      // loadCommonParams@24091
      this.loadCommonParams();
    }
    // get_ATMO_CONFIG_PATH@24089
    // exists@407
    if (exists(this.get_ATMO_CONFIG_PATH())) {
      // load@11797
      // closure : <none>@39500
      // watch@4615
      hxd.res.$Loader.currentInstance.load(prefab.planet.atmosphere.$Atmosphere.ATMO_CONFIG_FILE).watch(this.<none>);
    }
    return new prefab.planet.atmosphere.AtmosphereObject@7277(parent3d, this);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    this.scaleX = 1;
    this.scaleY = 1;
    this.scaleZ = 1;
    if (null == null) {
    } else {
      // closure : <none>@32440
    }
    // findAll@4790
    var curves = findAll(this, hrt.prefab.$Curve, null.<none>, null, null);
    // check@14
    var ao = if (prefab.planet.atmosphere.$AtmosphereObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    while (curves.length > 0) {
      if (curves.length <= 0) {
        var c = null;
      }
      c = curves.array[0];
      0++;
      // indexOf@5
      if (0 <= c.name.indexOf("atmo", null)) {
        ao.curve = c;
        break;
      }
    }
    ao.data = {falloffInside: this.falloffInside, falloffOutside: this.falloffOutside, heightInside: this.heightInsideRatio * 0.01, heightOutside: this.heightOutsideRatio * 0.01, inside: this.commonParams.atmosphereInsideRatio * 0.01, intensityInside: this.intensityInside, intensityOutside: this.intensityOutside, opacityInside: this.opacityInside, opacityOutside: this.opacityOutside, outside: this.commonParams.atmosphereOutsideRatio * 0.01};
    var atmosphereShader = ao.atmosphereShader;
    atmosphereShader.g__ = this.g;
    var lutImage = if (this.lut != null) {
      // load@11797
      // toImage@11788
      hxd.res.$Loader.currentInstance.load(this.lut).toImage();
    } else {
      null;
    };
    if (lutImage != null) {
      // toTexture@7802
      var lutTex = lutImage.toTexture();
      // set_wrap@2624
      atmosphereShader.lut__ = lutTex;
      // getPixels@7797
      atmosphereShader.lutPixels = lutImage.getPixels(null, null);
    }
    atmosphereShader.constModified = true;
    if (lutImage != null) {
    }
    atmosphereShader.HAS_LUT__ = false;
    var rayleigh = new h3d.VectorImpl@664(0.0000055, 0.000013, 0.0000224);
    rayleigh.x = rayleigh.x * this.scattering;
    rayleigh.y = rayleigh.y * this.scattering;
    rayleigh.z = rayleigh.z * this.scattering;
    var mie = new h3d.VectorImpl@664(0.000021, 0.000021, 0.000021);
    mie.x = mie.x * this.haze;
    mie.y = mie.y * this.haze;
    mie.z = mie.z * this.haze;
    atmosphereShader.betaRayleigh__ = rayleigh;
    atmosphereShader.betaMie__ = mie;
    atmosphereShader.STEPS__ = this.commonParams.atmosphereSteps;
    atmosphereShader.LIGHT_STEPS__ = this.commonParams.atmosphereLightSteps;
    if (this.commonParams.ditheringNoise != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    atmosphereShader.ditheringNoise__ = fromColor(0, null);
    // set_wrap@2624
    atmosphereShader.ditheringSize__.x = atmosphereShader.ditheringNoise__.width;
    atmosphereShader.ditheringSize__.y = atmosphereShader.ditheringNoise__.height;
    atmosphereShader.ditheringSize__.z = 0;
    atmosphereShader.ditheringStrength__ = this.ditheringStrength;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Common Params");
    element = new hide.kit.File@16481(element, "commonParams.ditheringNoise");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "ditheringNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@39501
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.commonParams.ditheringNoise = temp.0.get_value();
    };
    // closure : <none>@39502
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "commonParams.atmosphereSteps", 1, 255);
    element = new hide.kit.Range@16892("Steps");
    element.int = true;
    element.fieldName = "atmosphereSteps";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39503
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.commonParams.atmosphereSteps = temp.1.get_value();
    };
    // closure : <none>@39504
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "commonParams.atmosphereLightSteps", 1, 255);
    element = new hide.kit.Range@16892("Light Steps");
    element.int = true;
    element.fieldName = "atmosphereLightSteps";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39505
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.commonParams.atmosphereLightSteps = temp.1.get_value();
    };
    // closure : <none>@39506
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "commonParams.atmosphereInsideRatio", 0, 50);
    element = new hide.kit.Range@16892("Curve start [%radius]");
    element.fieldName = "atmosphereInsideRatio";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39507
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.commonParams.atmosphereInsideRatio = temp.1.get_value();
    };
    // closure : <none>@39508
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "commonParams.atmosphereOutsideRatio", 0, 300);
    element = new hide.kit.Range@16892("Curve end [%radius]");
    element.fieldName = "atmosphereOutsideRatio";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39509
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.commonParams.atmosphereOutsideRatio = temp.1.get_value();
    };
    // closure : <none>@39510
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Atmosphere");
    element = new hide.kit.Range@16892(element, "scattering", 0, 10);
    element = new hide.kit.Range@16892("Scattering");
    element.fieldName = "scattering";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39511
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scattering = temp.1.get_value();
    };
    // closure : <none>@39512
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "haze", 0, 10);
    element = new hide.kit.Range@16892("Haze");
    element.fieldName = "haze";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39513
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.haze = temp.1.get_value();
    };
    // closure : <none>@39514
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "g", -0.99, 0.99);
    element = new hide.kit.Range@16892("G");
    element.fieldName = "g";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39515
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.g = temp.1.get_value();
    };
    // closure : <none>@39516
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "ditheringStrength", 0, 2);
    element = new hide.kit.Range@16892("Dithering Strength");
    element.fieldName = "ditheringStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39517
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ditheringStrength = temp.1.get_value();
    };
    // closure : <none>@39518
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "lut");
    element.type = "texturepath";
    // set_label@24711
    element.fieldName = "lut";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39519
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.lut = temp.1.get_value();
    };
    // closure : <none>@39520
    element.getFieldValue = this.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Atmosphere Inside");
    element = new hide.kit.Range@16892(element, "heightInsideRatio", 0, 50);
    element = new hide.kit.Range@16892("Atmo height [%radius]");
    element.fieldName = "heightInsideRatio";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39521
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightInsideRatio = temp.1.get_value();
    };
    // closure : <none>@39522
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "falloffInside", 0.1, 8);
    element = new hide.kit.Range@16892("Density falloff");
    element.fieldName = "falloffInside";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39523
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.falloffInside = temp.1.get_value();
    };
    // closure : <none>@39524
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "intensityInside", 0, 10);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "intensityInside";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39525
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.intensityInside = temp.1.get_value();
    };
    // closure : <none>@39526
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "opacityInside", 0, 1);
    element = new hide.kit.Range@16892("Opacity falloff");
    element.fieldName = "opacityInside";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39527
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.opacityInside = temp.1.get_value();
    };
    // closure : <none>@39528
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Atmosphere Outside");
    element = new hide.kit.Range@16892(element, "heightOutsideRatio", 0, 50);
    element = new hide.kit.Range@16892("Atmo height [%radius]");
    element.fieldName = "heightOutsideRatio";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39529
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightOutsideRatio = temp.1.get_value();
    };
    // closure : <none>@39530
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "falloffOutside", 0.1, 8);
    element = new hide.kit.Range@16892("Density falloff");
    element.fieldName = "falloffOutside";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39531
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.falloffOutside = temp.1.get_value();
    };
    // closure : <none>@39532
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "intensityOutside", 0, 10);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "intensityOutside";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39533
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.intensityOutside = temp.1.get_value();
    };
    // closure : <none>@39534
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "opacityOutside", 0, 1);
    element = new hide.kit.Range@16892("Opacity falloff");
    element.fieldName = "opacityOutside";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39535
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.opacityOutside = temp.1.get_value();
    };
    // closure : <none>@39536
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
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["ditheringStrength"] != null) {
    }
    this.ditheringStrength = 0.25;
    if (obj["heightInsideRatio"] != null) {
    }
    this.heightInsideRatio = 70;
    if (obj["heightOutsideRatio"] != null) {
    }
    this.heightOutsideRatio = 20;
    if (obj["intensityInside"] != null) {
    }
    this.intensityInside = 10;
    if (obj["intensityOutside"] != null) {
    }
    this.intensityOutside = 8;
    if (obj["falloffInside"] != null) {
    }
    this.falloffInside = 10;
    if (obj["falloffOutside"] != null) {
    }
    this.falloffOutside = 5.2;
    if (obj["g"] != null) {
    }
    this.g = 0.9;
    if (obj["scattering"] != null) {
    }
    this.scattering = 1;
    if (obj["haze"] != null) {
    }
    this.haze = 0;
    if (obj["opacityInside"] != null) {
    }
    this.opacityInside = 0.11;
    if (obj["opacityOutside"] != null) {
    }
    this.opacityOutside = 1;
    this.lut = obj["lut"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.commonParams = obj.commonParams;
    this.ditheringStrength = obj.ditheringStrength;
    this.heightInsideRatio = obj.heightInsideRatio;
    this.heightOutsideRatio = obj.heightOutsideRatio;
    this.intensityInside = obj.intensityInside;
    this.intensityOutside = obj.intensityOutside;
    this.falloffInside = obj.falloffInside;
    this.falloffOutside = obj.falloffOutside;
    this.g = obj.g;
    this.scattering = obj.scattering;
    this.haze = obj.haze;
    this.opacityInside = obj.opacityInside;
    this.opacityOutside = obj.opacityOutside;
    this.lut = obj.lut;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.ditheringStrength != 0.25) {
      obj["ditheringStrength"] = this.ditheringStrength;
    }
    if (this.heightInsideRatio != 70) {
      obj["heightInsideRatio"] = this.heightInsideRatio;
    }
    if (this.heightOutsideRatio != 20) {
      obj["heightOutsideRatio"] = this.heightOutsideRatio;
    }
    if (this.intensityInside != 10) {
      obj["intensityInside"] = this.intensityInside;
    }
    if (this.intensityOutside != 8) {
      obj["intensityOutside"] = this.intensityOutside;
    }
    if (this.falloffInside != 10) {
      obj["falloffInside"] = this.falloffInside;
    }
    if (this.falloffOutside != 5.2) {
      obj["falloffOutside"] = this.falloffOutside;
    }
    if (this.g != 0.9) {
      obj["g"] = this.g;
    }
    if (this.scattering != 1) {
      obj["scattering"] = this.scattering;
    }
    if (this.haze != 0) {
      obj["haze"] = this.haze;
    }
    if (this.opacityInside != 0.11) {
      obj["opacityInside"] = this.opacityInside;
    }
    if (this.opacityOutside != 1) {
      obj["opacityOutside"] = this.opacityOutside;
    }
    if (this.lut != null) {
      obj["lut"] = this.lut;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere) {
  // loadCommonParams@24091
  reg0.loadCommonParams();
  // updateInstance@24095
  reg0.updateInstance(null);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.commonParams.ditheringNoise = temp.0.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): <none> {
  return reg0.commonParams.ditheringNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.commonParams.atmosphereSteps = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Int {
  return reg0.commonParams.atmosphereSteps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.commonParams.atmosphereLightSteps = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Int {
  return reg0.commonParams.atmosphereLightSteps;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.commonParams.atmosphereInsideRatio = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.commonParams.atmosphereInsideRatio;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.commonParams.atmosphereOutsideRatio = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.commonParams.atmosphereOutsideRatio;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scattering = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.scattering;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.haze = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.haze;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.g = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.g;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ditheringStrength = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.ditheringStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.lut = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): <none> {
  return reg0.lut;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightInsideRatio = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.heightInsideRatio;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.falloffInside = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.falloffInside;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensityInside = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.intensityInside;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.opacityInside = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.opacityInside;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightOutsideRatio = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.heightOutsideRatio;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.falloffOutside = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.falloffOutside;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensityOutside = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.intensityOutside;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.opacityOutside = temp.1.get_value();
}

static function <none>(_: prefab.planet.atmosphere.Atmosphere): Float {
  return reg0.opacityOutside;
}

