// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.Wear extends hrt.prefab.Shader {
  var contrast: Float;
  var wearAmount: Float;
  var occlusionMult: Float;
  var occlusionPow: Float;
  var occlusionStrength: Float;
  var cavityMult: Float;
  var cavityPow: Float;
  var cavityStrength: Float;
  var wearRoughness: Float;
  var wearMetallic: Float;
  var wearGradient: Dynamic;
  var noiseTiling: Float;
  var tex: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Wear.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "contrast", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "wearAmount", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "occlusionMult", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "occlusionPow", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "occlusionStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cavityMult", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cavityPow", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cavityStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "wearRoughness", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "wearMetallic", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "wearGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "tex", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      prefab.$Wear.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return prefab.$Wear.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.Wear, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.noiseTiling = 1;
    this.cavityStrength = 1;
    this.cavityPow = 1;
    this.cavityMult = 1;
    this.occlusionStrength = 1;
    this.occlusionPow = 1;
    this.occlusionMult = 1;
    this.wearAmount = 1;
    this.contrast = 1;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new prefab.WearShader@33806();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    sh.contrast__ = this.contrast;
    sh.wearAmount__ = this.wearAmount;
    sh.noiseTiling__ = this.noiseTiling;
    sh.occlusionStrength__ = this.occlusionStrength;
    sh.occlusionMult__ = this.occlusionMult;
    sh.occlusionPow__ = this.occlusionPow;
    sh.cavityPow__ = this.cavityPow;
    sh.cavityStrength__ = this.cavityStrength;
    sh.cavityMult__ = this.cavityMult;
    sh.wearRoughness__ = this.wearRoughness;
    sh.wearMetallic__ = this.wearMetallic;
    // getTextureFromValue@31532
    sh.wearGradient__ = getTextureFromValue(this.wearGradient, [unknown enum variant]);
    if (this.tex == null) {
      // fromColor@2883
    } else {
      // load@11797
      // toTexture@11785
    }
    sh.tex__ = hxd.res.$Loader.currentInstance.load(this.tex).toTexture();
    // set_wrap@2624
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ectx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Noise Mask");
    element = new hide.kit.Range@16892(element, "wearAmount", 0, 1);
    element = new hide.kit.Range@16892("Wear Amount");
    element.fieldName = "wearAmount";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@39004
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.wearAmount = temp.0.get_value();
    };
    // closure : <none>@39005
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "tex");
    element.type = "Texture";
    // set_label@24711
    element.fieldName = "tex";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39006
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.tex = temp.1.get_value();
    };
    // closure : <none>@39007
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "noiseTiling", 0, 10);
    element = new hide.kit.Range@16892("Noise Tiling");
    element.fieldName = "noiseTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39008
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noiseTiling = temp.1.get_value();
    };
    // closure : <none>@39009
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "contrast", 0, 1);
    element = new hide.kit.Range@16892("Contrast");
    element.fieldName = "contrast";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39010
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.contrast = temp.1.get_value();
    };
    // closure : <none>@39011
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Material");
    element = new hide.kit.Texture@24885(element, "wearGradient");
    // set_label@24711
    element.fieldName = "wearGradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39012
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.wearGradient = temp.1.get_value();
    };
    // closure : <none>@39013
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "wearRoughness", 0, 10);
    element = new hide.kit.Range@16892("Wear Roughness");
    element.fieldName = "wearRoughness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39014
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.wearRoughness = temp.1.get_value();
    };
    // closure : <none>@39015
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "wearMetallic", 0, 10);
    element = new hide.kit.Range@16892("Wear Metallic");
    element.fieldName = "wearMetallic";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39016
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.wearMetallic = temp.1.get_value();
    };
    // closure : <none>@39017
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Occlusion");
    element = new hide.kit.Range@16892(element, "occlusionStrength", 0, 1);
    element = new hide.kit.Range@16892("Occlusion Strength");
    element.fieldName = "occlusionStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39018
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.occlusionStrength = temp.1.get_value();
    };
    // closure : <none>@39019
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "occlusionMult", 0, 1);
    element = new hide.kit.Range@16892("Occlusion Mult");
    element.fieldName = "occlusionMult";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39020
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.occlusionMult = temp.1.get_value();
    };
    // closure : <none>@39021
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "occlusionPow", 0, 1);
    element = new hide.kit.Range@16892("Occlusion Pow");
    element.fieldName = "occlusionPow";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39022
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.occlusionPow = temp.1.get_value();
    };
    // closure : <none>@39023
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Cavity");
    element = new hide.kit.Range@16892(element, "cavityStrength", 0, 1);
    element = new hide.kit.Range@16892("Cavity Strength");
    element.fieldName = "cavityStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39024
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.cavityStrength = temp.1.get_value();
    };
    // closure : <none>@39025
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "cavityMult", 0, 1);
    element = new hide.kit.Range@16892("Cavity Mult");
    element.fieldName = "cavityMult";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39026
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.cavityMult = temp.1.get_value();
    };
    // closure : <none>@39027
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "cavityPow", 0, 1);
    element = new hide.kit.Range@16892("Cavity Pow");
    element.fieldName = "cavityPow";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39028
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.cavityPow = temp.1.get_value();
    };
    // closure : <none>@39029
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@25288
    this.copyFromDynamic(obj);
    if (obj["contrast"] != null) {
    }
    this.contrast = 1;
    if (obj["wearAmount"] != null) {
    }
    this.wearAmount = 1;
    if (obj["occlusionMult"] != null) {
    }
    this.occlusionMult = 1;
    if (obj["occlusionPow"] != null) {
    }
    this.occlusionPow = 1;
    if (obj["occlusionStrength"] != null) {
    }
    this.occlusionStrength = 1;
    if (obj["cavityMult"] != null) {
    }
    this.cavityMult = 1;
    if (obj["cavityPow"] != null) {
    }
    this.cavityPow = 1;
    if (obj["cavityStrength"] != null) {
    }
    this.cavityStrength = 1;
    if (obj["wearRoughness"] != null) {
    }
    this.wearRoughness = 0;
    if (obj["wearMetallic"] != null) {
    }
    this.wearMetallic = 0;
    this.wearGradient = obj["wearGradient"];
    if (obj["noiseTiling"] != null) {
    }
    this.noiseTiling = 1;
    this.tex = obj["tex"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.contrast = obj.contrast;
    this.wearAmount = obj.wearAmount;
    this.occlusionMult = obj.occlusionMult;
    this.occlusionPow = obj.occlusionPow;
    this.occlusionStrength = obj.occlusionStrength;
    this.cavityMult = obj.cavityMult;
    this.cavityPow = obj.cavityPow;
    this.cavityStrength = obj.cavityStrength;
    this.wearRoughness = obj.wearRoughness;
    this.wearMetallic = obj.wearMetallic;
    this.wearGradient = obj.wearGradient;
    this.noiseTiling = obj.noiseTiling;
    this.tex = obj.tex;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.contrast != 1) {
      obj["contrast"] = this.contrast;
    }
    if (this.wearAmount != 1) {
      obj["wearAmount"] = this.wearAmount;
    }
    if (this.occlusionMult != 1) {
      obj["occlusionMult"] = this.occlusionMult;
    }
    if (this.occlusionPow != 1) {
      obj["occlusionPow"] = this.occlusionPow;
    }
    if (this.occlusionStrength != 1) {
      obj["occlusionStrength"] = this.occlusionStrength;
    }
    if (this.cavityMult != 1) {
      obj["cavityMult"] = this.cavityMult;
    }
    if (this.cavityPow != 1) {
      obj["cavityPow"] = this.cavityPow;
    }
    if (this.cavityStrength != 1) {
      obj["cavityStrength"] = this.cavityStrength;
    }
    if (this.wearRoughness != 0) {
      obj["wearRoughness"] = this.wearRoughness;
    }
    if (this.wearMetallic != 0) {
      obj["wearMetallic"] = this.wearMetallic;
    }
    if (this.wearGradient != null) {
      obj["wearGradient"] = this.wearGradient;
    }
    if (this.noiseTiling != 1) {
      obj["noiseTiling"] = this.noiseTiling;
    }
    if (this.tex != null) {
      obj["tex"] = this.tex;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@25291
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.wearAmount = temp.0.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.wearAmount;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.tex = temp.1.get_value();
}

static function <none>(_: prefab.Wear): <none> {
  return reg0.tex;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseTiling = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.noiseTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.contrast = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.contrast;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.wearGradient = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Dynamic {
  return reg0.wearGradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.wearRoughness = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.wearRoughness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.wearMetallic = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.wearMetallic;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.occlusionStrength = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.occlusionStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.occlusionMult = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.occlusionMult;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.occlusionPow = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.occlusionPow;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cavityStrength = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.cavityStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cavityMult = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.cavityMult;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cavityPow = temp.1.get_value();
}

static function <none>(_: prefab.Wear): Float {
  return reg0.cavityPow;
}

