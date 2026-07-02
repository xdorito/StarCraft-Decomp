// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.pbr.Anisotropy extends hrt.prefab.Prefab {
  var mode: <none>;
  var intensity: Float;
  var direction: Float;
  var noiseFrequency: Float;
  var noiseIntensity: Float;
  var intensityFactor: Float;
  var noiseIntensityPath: <none>;
  var noiseDirectionPath: <none>;
  var rotationOffset: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.pbr.$Anisotropy.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 16)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "direction", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "noiseFrequency", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensityFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "noiseIntensityPath", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "noiseDirectionPath", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationOffset", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 16)[9] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 16)[10] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 16)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.pbr.$Anisotropy.serializablePropsFields = <none>(alloc_array([missing expr], 16));
    }
    return hrt.prefab.pbr.$Anisotropy.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.pbr.Anisotropy, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.rotationOffset = 0;
    this.noiseDirectionPath = null;
    this.noiseIntensityPath = null;
    this.intensityFactor = 1;
    this.noiseIntensity = 1;
    this.noiseFrequency = 0;
    this.direction = 0;
    this.intensity = 0;
    this.mode = "Flat";
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function getMaterials(): hl.types.ArrayObj {
    // isOfType@387
    if (isOfType(this._parent, hrt.prefab.$Material)) {
      var material = this._parent;
      // getMaterials@24662
      return material.getMaterials(null, null, null);
    }
    // findFirstLocal3d@4781
    return this.findFirstLocal3d(null).children(null, null);
  }

  function makeInstance() {
    // refreshShaders@33743
    this.refreshShaders();
    // updateInstance@33744
    this.updateInstance(null);
  }

  function refreshShaders() {
    var fv = new hrt.shader.FlatValue@27986();
    var as = new hrt.shader.AnisotropicForward@27987();
    var nt = new hrt.shader.NoiseTexture@27988();
    var ff = new hrt.shader.FrequencyValue@27989();
    var noiseIntensityTexture = if (this.noiseIntensityPath != null) {
      this.shared.root2d(this.noiseIntensityPath, null);
    } else {
      null;
    };
    var noiseDirectionTexture = if (this.noiseDirectionPath != null) {
      this.shared.root2d(this.noiseDirectionPath, null);
    } else {
      null;
    };
    // getMaterials@33741
    var mat = this.getMaterials();
    while (mat.length > 0) {
      if (mat.length <= 0) {
        var m = null;
      }
      m = mat.array[0];
      0++;
      // getShader@3478
      // removeShader@3476
      // getShader@3478
      // removeShader@3476
      // getShader@3478
      // removeShader@3476
      // getShader@3478
      // removeShader@3476
    }
    while (mat.length > 0) {
      if (mat.length <= 0) {
        m = null;
      }
      m = mat.array[0];
      0++;
      if (m.passes.name != "forward") {
        continue;
      }
      if (this.mode == "Texture") {
        if (noiseIntensityTexture != null) {
          if (noiseDirectionTexture != null) {
            // addShader@3472
          }
        }
      }
      if (this.mode != null) {
        if (this.mode.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(this.mode.bytes, "Flat", this.mode.length) != 0) {
        if (this.mode != null) {
          if (this.mode.length == 7) {
            // string_compare@2484
          }
        }
        if (string_compare(this.mode.bytes, "Texture", this.mode.length) != 0) {
          if (this.mode != null) {
            if (this.mode.length == 9) {
              // string_compare@2484
            }
          }
        }
      }
      if (string_compare(this.mode.bytes, "Frequency", this.mode.length) != 0) {
        // addShader@3472
      }
      // addShader@3472
      // addShader@3472
    }
  }

  function updateInstance(_: <none>) {
    // getMaterials@33741
    while (this.getMaterials().length > 0) {
      if (this.getMaterials().length <= 0) {
        var m = null;
      }
      m = this.getMaterials().array[0];
      0++;
      // getShader@3478
      var fv = m.passes.getShader(hrt.shader.$FlatValue);
      if (fv != null) {
        fv.intensity__ = this.intensity;
        var angle = this.direction * 3.141592653589793 / 180;
        // math_cos@16700
        // math_sin@16701
        fv.dirVector__.x = math_cos(angle);
        fv.dirVector__.y = math_sin(angle);
        fv.dirVector__.z = 0;
      }
      // getShader@3478
      var ff = m.passes.getShader(hrt.shader.$FrequencyValue);
      if (ff != null) {
        ff.intensity__ = this.intensity;
        ff.noiseFrequency__ = this.noiseFrequency;
        ff.noiseIntensity__ = this.noiseIntensity;
        angle = this.direction * 3.141592653589793 / 180;
        // math_cos@16700
        // math_sin@16701
        ff.dirVector__.x = math_cos(angle);
        ff.dirVector__.y = math_sin(angle);
        ff.dirVector__.z = 0;
      }
      // getShader@3478
      var nt = m.passes.getShader(hrt.shader.$NoiseTexture);
      if (nt != null) {
        if (this.noiseIntensityPath != null) {
        }
        nt.noiseIntensityTexture__ = null;
        if (this.noiseDirectionPath != null) {
        }
        nt.noiseDirectionTexture__ = null;
        nt.intensityFactor__ = this.intensityFactor;
        nt.rotationOffset__ = this.rotationOffset * 3.141592653589793 / 180;
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4802
    this.edit2(ctx);
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33801
    var rebuild = (isTemp: other, _: Bool) -> {
      // rebuildInspector@13383
      isTemp.0.rebuildInspector();
      // refreshShaders@33743
      isTemp.1.refreshShaders();
    };
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Anisotropy");
    element = new hide.kit.Select@16446(element, "mode", null);
    element.onValueChange = rebuild;
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = {label: "Flat", value: "Flat"};
      alloc_array([missing expr], 3)[1] = {label: "Texture", value: "Texture"};
      alloc_array([missing expr], 3)[2] = {label: "Frequency", value: "Frequency"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 3)));
    }
    element.fieldName = "mode";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33802
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.mode = temp.1.get_value();
    };
    // closure : <none>@33803
    element.getFieldValue = this.<none>;
    if (this.mode != "Flat") {
    }
    if (this.mode == "Frequency") {
      element = new hide.kit.Range@16892(element, "intensity", 0, 1);
      element = new hide.kit.Range@16892("Intensity");
      element.fieldName = "intensity";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33804
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.intensity = temp.1.get_value();
      };
      // closure : <none>@33805
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.mode != "Flat") {
    }
    if (this.mode == "Frequency") {
      element = new hide.kit.Range@16892(element, "direction", 0, 360);
      element = new hide.kit.Range@16892("Direction");
      element.fieldName = "direction";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33806
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.direction = temp.1.get_value();
      };
      // closure : <none>@33807
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.mode == "Texture") {
      element = new hide.kit.Range@16892(element, "intensityFactor", 0, 1);
      element = new hide.kit.Range@16892("Factor");
      element.fieldName = "intensityFactor";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33808
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.intensityFactor = temp.1.get_value();
      };
      // closure : <none>@33809
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.mode == "Texture") {
      element = new hide.kit.Range@16892(element, "rotationOffset", 0, 360);
      element = new hide.kit.Range@16892("Rotation Offset");
      element.fieldName = "rotationOffset";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33810
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.rotationOffset = temp.1.get_value();
      };
      // closure : <none>@33811
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.mode == "Texture") {
      element = new hide.kit.File@16481(element, "noiseIntensityPath");
      // set_label@24711
      element.type = "texture";
      element.fieldName = "noiseIntensityPath";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33812
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.noiseIntensityPath = temp.1.get_value();
      };
      // closure : <none>@33813
      element.getFieldValue = this.<none>;
    }
    if (this.mode == "Texture") {
      element = new hide.kit.File@16481(element, "noiseDirectionPath");
      // set_label@24711
      element.type = "texture";
      element.fieldName = "noiseDirectionPath";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33814
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.noiseDirectionPath = temp.1.get_value();
      };
      // closure : <none>@33815
      element.getFieldValue = this.<none>;
    }
    if (this.mode == "Frequency") {
      element = new hide.kit.Range@16892(element, "noiseIntensity", 0, 1);
      element = new hide.kit.Range@16892("Noise Intensity");
      element.fieldName = "noiseIntensity";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33816
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.noiseIntensity = temp.1.get_value();
      };
      // closure : <none>@33817
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.mode == "Frequency") {
      element = new hide.kit.Range@16892(element, "noiseFrequency", 0, 100);
      element = new hide.kit.Range@16892("Noise Frequency");
      element.fieldName = "noiseFrequency";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33818
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.noiseFrequency = temp.1.get_value();
      };
      // closure : <none>@33819
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
    if (obj["mode"] != null) {
    }
    this.mode = "Flat";
    if (obj["intensity"] != null) {
    }
    this.intensity = 0;
    if (obj["direction"] != null) {
    }
    this.direction = 0;
    if (obj["noiseFrequency"] != null) {
    }
    this.noiseFrequency = 0;
    if (obj["noiseIntensity"] != null) {
    }
    this.noiseIntensity = 1;
    if (obj["intensityFactor"] != null) {
    }
    this.intensityFactor = 1;
    this.noiseIntensityPath = obj["noiseIntensityPath"];
    this.noiseDirectionPath = obj["noiseDirectionPath"];
    if (obj["rotationOffset"] != null) {
    }
    this.rotationOffset = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.mode = obj.mode;
    this.intensity = obj.intensity;
    this.direction = obj.direction;
    this.noiseFrequency = obj.noiseFrequency;
    this.noiseIntensity = obj.noiseIntensity;
    this.intensityFactor = obj.intensityFactor;
    this.noiseIntensityPath = obj.noiseIntensityPath;
    this.noiseDirectionPath = obj.noiseDirectionPath;
    this.rotationOffset = obj.rotationOffset;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.mode != "Flat") {
      obj["mode"] = this.mode;
    }
    if (this.intensity != 0) {
      obj["intensity"] = this.intensity;
    }
    if (this.direction != 0) {
      obj["direction"] = this.direction;
    }
    if (this.noiseFrequency != 0) {
      obj["noiseFrequency"] = this.noiseFrequency;
    }
    if (this.noiseIntensity != 1) {
      obj["noiseIntensity"] = this.noiseIntensity;
    }
    if (this.intensityFactor != 1) {
      obj["intensityFactor"] = this.intensityFactor;
    }
    if (this.noiseIntensityPath != null) {
      obj["noiseIntensityPath"] = this.noiseIntensityPath;
    }
    if (this.noiseDirectionPath != null) {
      obj["noiseDirectionPath"] = this.noiseDirectionPath;
    }
    if (this.rotationOffset != 0) {
      obj["rotationOffset"] = this.rotationOffset;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
  }
}

static function <none>(isTemp: other, _: Bool) {
  // rebuildInspector@13383
  isTemp.0.rebuildInspector();
  // refreshShaders@33743
  isTemp.1.refreshShaders();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.mode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): <none> {
  return reg0.mode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.direction = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): Float {
  return reg0.direction;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensityFactor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): Float {
  return reg0.intensityFactor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotationOffset = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): Float {
  return reg0.rotationOffset;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseIntensityPath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): <none> {
  return reg0.noiseIntensityPath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseDirectionPath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): <none> {
  return reg0.noiseDirectionPath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): Float {
  return reg0.noiseIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseFrequency = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.Anisotropy): Float {
  return reg0.noiseFrequency;
}

