// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.pbr.$SpecularColor extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.mode = "Albedo";
    this.specularTint = 0;
    this.specular = 0.5;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.pbr.$SpecularColor.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "specular", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "specularTint", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "specularColorPath", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "specularColorCustomValue", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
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
      hrt.prefab.pbr.$SpecularColor.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return hrt.prefab.pbr.$SpecularColor.serializablePropsFields;
  }
}

class hrt.prefab.pbr.SpecularColor extends hrt.prefab.Prefab {
  var specular: Float;
  var specularTint: Float;
  var specularColorPath: <none>;
  var specularColorCustomValue: Int;
  var mode: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.pbr.SpecularColor, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.mode = "Albedo";
    this.specularTint = 0;
    this.specular = 0.5;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.pbr.$SpecularColor.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "specular", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "specularTint", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "specularColorPath", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "specularColorCustomValue", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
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
      hrt.prefab.pbr.$SpecularColor.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return hrt.prefab.pbr.$SpecularColor.serializablePropsFields;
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
    // refreshShaders@33899
    this.refreshShaders();
    // updateInstance@33898
    this.updateInstance(null);
  }

  function updateInstance(_: <none>) {
    // getMaterials@33896
    while (this.getMaterials().length > 0) {
      if (this.getMaterials().length <= 0) {
        var m = null;
      }
      m = this.getMaterials().array[0];
      0++;
      // getShader@3478
      var sca = m.passes.getShader(hrt.shader.$SpecularColorAlbedo);
      if (sca != null) {
      }
      // getShader@3478
      var scf = m.passes.getShader(hrt.shader.$SpecularColorFlat);
      if (scf != null) {
        scf.specularColorValue__ = new h3d.VectorImpl@664(this.specularColorCustomValue >> 16 && 255 * 0.00392156862745098, this.specularColorCustomValue >> 8 && 255 * 0.00392156862745098, this.specularColorCustomValue && 255 * 0.00392156862745098);
      }
      // getShader@3478
      var sct = m.passes.getShader(hrt.shader.$SpecularColorTexture);
      if (sct != null) {
        sct.specularColorTexture__ = this.shared.root2d(this.specularColorPath, null);
      }
      // getShader@3478
      var sc = m.passes.getShader(hrt.shader.$SpecularColor);
      if (sc != null) {
        sc.specular__ = this.specular;
        sc.specularTint__ = this.specularTint;
      }
    }
  }

  function refreshShaders() {
    var sca = new hrt.shader.SpecularColorAlbedo@28074();
    var scf = new hrt.shader.SpecularColorFlat@28075();
    var sct = new hrt.shader.SpecularColorTexture@28076();
    var sc = new hrt.shader.SpecularColor@28077();
    var specularColorTexture = if (this.specularColorPath != null) {
      this.shared.root2d(this.specularColorPath, null);
    } else {
      null;
    };
    // getMaterials@33896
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
      if (this.mode != null) {
        if (this.mode.length == 6) {
          // string_compare@2484
        }
      }
      if (string_compare(this.mode.bytes, "Albedo", this.mode.length) != 0) {
        if (this.mode != null) {
          if (this.mode.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.mode.bytes, "Flat", this.mode.length) != 0) {
        if (this.mode != null) {
          if (this.mode.length == 7) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.mode.bytes, "Texture", this.mode.length) != 0) {
        // addShader@3472
        // addShader@3472
      }
      if (specularColorTexture == null) {
        // addShader@3472
      }
      // addShader@3472
      // addShader@3472
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4802
    this.edit2(ctx);
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33945
    var rebuild = (isTemp: other, _: Bool) -> {
      // rebuildInspector@13383
      isTemp.0.rebuildInspector();
      // refreshShaders@33899
      isTemp.1.refreshShaders();
    };
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Specular Color");
    element = new hide.kit.Range@16892(element, "specular", 0, 1);
    element = new hide.kit.Range@16892("Reflection Amount");
    element.fieldName = "specular";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33946
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specular = temp.1.get_value();
    };
    // closure : <none>@33947
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "specularTint", 0, 1);
    element = new hide.kit.Range@16892("Tint Amount");
    element.fieldName = "specularTint";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33948
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specularTint = temp.1.get_value();
    };
    // closure : <none>@33949
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    [missing expr][0] = "Albedo";
    [missing expr][1] = "Flat";
    [missing expr][2] = "Texture";
    element = new hide.kit.Select@16446(element, "mode", [missing expr]);
    element.onValueChange = rebuild;
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = {label: "Albedo", value: "Albedo"};
      alloc_array([missing expr], 3)[1] = {label: "Flat", value: "Flat"};
      alloc_array([missing expr], 3)[2] = {label: "Texture", value: "Texture"};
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
    // closure : <none>@33950
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.mode = temp.1.get_value();
    };
    // closure : <none>@33951
    element.getFieldValue = this.<none>;
    if (this.mode == "Flat") {
      element = new hide.kit.Color@16489(element, "specularColorCustomValue");
      // set_label@24711
      element.fieldName = "specularColorCustomValue";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33952
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.specularColorCustomValue = temp.1.get_value();
      };
      // closure : <none>@33953
      if (this.<none> == null) {
      } else {
        // closure : <none>@24796
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.mode == "Texture") {
      element = new hide.kit.File@16481(element, "specularColorPath");
      // set_label@24711
      element.type = "texture";
      element.onValueChange = rebuild;
      element.fieldName = "specularColorPath";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33954
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.specularColorPath = temp.1.get_value();
      };
      // closure : <none>@33955
      element.getFieldValue = this.<none>;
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
    if (obj["specular"] != null) {
    }
    this.specular = 0.5;
    if (obj["specularTint"] != null) {
    }
    this.specularTint = 0;
    this.specularColorPath = obj["specularColorPath"];
    if (obj["specularColorCustomValue"] != null) {
    }
    this.specularColorCustomValue = 0;
    if (obj["mode"] != null) {
    }
    this.mode = "Albedo";
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.specular = obj.specular;
    this.specularTint = obj.specularTint;
    this.specularColorPath = obj.specularColorPath;
    this.specularColorCustomValue = obj.specularColorCustomValue;
    this.mode = obj.mode;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.specular != 0.5) {
      obj["specular"] = this.specular;
    }
    if (this.specularTint != 0) {
      obj["specularTint"] = this.specularTint;
    }
    if (this.specularColorPath != null) {
      obj["specularColorPath"] = this.specularColorPath;
    }
    if (this.specularColorCustomValue != 0) {
      obj["specularColorCustomValue"] = this.specularColorCustomValue;
    }
    if (this.mode != "Albedo") {
      obj["mode"] = this.mode;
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
  // refreshShaders@33899
  isTemp.1.refreshShaders();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specular = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.SpecularColor): Float {
  return reg0.specular;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularTint = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.SpecularColor): Float {
  return reg0.specularTint;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.mode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.SpecularColor): <none> {
  return reg0.mode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularColorCustomValue = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.SpecularColor): Int {
  return reg0.specularColorCustomValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularColorPath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.pbr.SpecularColor): <none> {
  return reg0.specularColorPath;
}

