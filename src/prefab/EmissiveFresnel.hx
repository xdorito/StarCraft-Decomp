// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$EmissiveFresnelShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.power__ = 0;
    this.scale__ = 0;
    this.bias__ = 0;
    this.outerColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.innerColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.REVERSE__ = false;
    this.ALPHA__ = false;
    this.RGB__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.$EmissiveFresnel extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.power = 1;
    this.scale = 1;
    this.bias = 0;
    this.outerColor = 65280;
    this.innerColor = 16711680;
    this.REVERSE = false;
    this.ALPHA = true;
    this.RGB = true;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$EmissiveFresnel.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "RGB", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "ALPHA", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "REVERSE", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 16711680, hasSetter: false, meta: new dynobj@10325(), name: "innerColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 65280, hasSetter: false, meta: new dynobj@10325(), name: "outerColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "bias", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      prefab.$EmissiveFresnel.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return prefab.$EmissiveFresnel.serializablePropsFields;
  }
}

class prefab.EmissiveFresnel extends hrt.prefab.Shader {
  var RGB: Bool;
  var ALPHA: Bool;
  var REVERSE: Bool;
  var innerColor: Int;
  var outerColor: Int;
  var bias: Float;
  var scale: Float;
  var power: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.EmissiveFresnel, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.power = 1;
    this.scale = 1;
    this.bias = 0;
    this.outerColor = 65280;
    this.innerColor = 16711680;
    this.REVERSE = false;
    this.ALPHA = true;
    this.RGB = true;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$EmissiveFresnel.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "RGB", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "ALPHA", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "REVERSE", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 16711680, hasSetter: false, meta: new dynobj@10325(), name: "innerColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 65280, hasSetter: false, meta: new dynobj@10325(), name: "outerColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "bias", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      prefab.$EmissiveFresnel.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return prefab.$EmissiveFresnel.serializablePropsFields;
  }

  function makeShader(): hxsl.Shader {
    return new prefab.EmissiveFresnelShader@33167();
  }

  function applyShader(mat: h3d.scene.Object, shader: h3d.mat.Material, _: hxsl.Shader) {
    // allocPass@4560
    var p = mat.allocPass("beforeTonemapping", null);
    // set_depthTest@3497
    // setBlendMode@3467
    p.setBlendMode([unknown enum variant]);
    // addShader@3472
  }

  function removeShader(material: h3d.scene.Object, shader: h3d.mat.Material, _: hxsl.Shader) {
    if (material.passes.name != "beforeTonemapping") {
      // getPass@4559
      var p = material.getPass("beforeTonemapping");
      if (p != null) {
        // removePass@4556
      }
    }
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var s = this.shader;
    s.constModified = true;
    s.RGB__ = this.RGB;
    s.constModified = true;
    s.ALPHA__ = this.ALPHA;
    s.constModified = true;
    s.REVERSE__ = this.REVERSE;
    s.innerColor__ = new h3d.VectorImpl@664(this.innerColor >> 16 && 255 * 0.00392156862745098, this.innerColor >> 8 && 255 * 0.00392156862745098, this.innerColor && 255 * 0.00392156862745098);
    s.outerColor__ = new h3d.VectorImpl@664(this.outerColor >> 16 && 255 * 0.00392156862745098, this.outerColor >> 8 && 255 * 0.00392156862745098, this.outerColor && 255 * 0.00392156862745098);
    s.bias__ = this.bias;
    s.scale__ = this.scale;
    s.power__ = this.power;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Properties");
    element = new hide.kit.Checkbox@16484(element, "RGB");
    // set_label@24711
    element.fieldName = "RGB";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38239
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.RGB = temp.0.get_value();
    };
    // closure : <none>@38240
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "ALPHA");
    // set_label@24711
    element.fieldName = "ALPHA";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38241
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ALPHA = temp.1.get_value();
    };
    // closure : <none>@38242
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "REVERSE");
    // set_label@24711
    element.fieldName = "REVERSE";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38243
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.REVERSE = temp.1.get_value();
    };
    // closure : <none>@38244
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "innerColor");
    // set_label@24711
    element.fieldName = "innerColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38245
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.innerColor = temp.1.get_value();
    };
    // closure : <none>@38246
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "outerColor");
    // set_label@24711
    element.fieldName = "outerColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38247
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.outerColor = temp.1.get_value();
    };
    // closure : <none>@38248
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "bias", 0, 1);
    element = new hide.kit.Range@16892("Bias");
    element.fieldName = "bias";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38249
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.bias = temp.1.get_value();
    };
    // closure : <none>@38250
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "scale", 0, 1);
    element = new hide.kit.Range@16892("Scale");
    element.fieldName = "scale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38251
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scale = temp.1.get_value();
    };
    // closure : <none>@38252
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "power", 0, 10);
    element = new hide.kit.Range@16892("Power");
    element.fieldName = "power";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38253
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.power = temp.1.get_value();
    };
    // closure : <none>@38254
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
    if (obj["RGB"] != null) {
    }
    this.RGB = true;
    if (obj["ALPHA"] != null) {
    }
    this.ALPHA = true;
    if (obj["REVERSE"] != null) {
    }
    if (obj["REVERSE"]) {
    }
    this.REVERSE = false;
    if (obj["innerColor"] != null) {
    }
    this.innerColor = 16711680;
    if (obj["outerColor"] != null) {
    }
    this.outerColor = 65280;
    if (obj["bias"] != null) {
    }
    this.bias = 0;
    if (obj["scale"] != null) {
    }
    this.scale = 1;
    if (obj["power"] != null) {
    }
    this.power = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.RGB = obj.RGB;
    this.ALPHA = obj.ALPHA;
    this.REVERSE = obj.REVERSE;
    this.innerColor = obj.innerColor;
    this.outerColor = obj.outerColor;
    this.bias = obj.bias;
    this.scale = obj.scale;
    this.power = obj.power;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.RGB != true) {
      obj["RGB"] = this.RGB;
    }
    if (this.ALPHA != true) {
      obj["ALPHA"] = this.ALPHA;
    }
    if (this.REVERSE != false) {
      obj["REVERSE"] = this.REVERSE;
    }
    if (this.innerColor != 16711680) {
      obj["innerColor"] = this.innerColor;
    }
    if (this.outerColor != 65280) {
      obj["outerColor"] = this.outerColor;
    }
    if (this.bias != 0) {
      obj["bias"] = this.bias;
    }
    if (this.scale != 1) {
      obj["scale"] = this.scale;
    }
    if (this.power != 1) {
      obj["power"] = this.power;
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
  temp.1.RGB = temp.0.get_value();
}

static function <none>(_: prefab.EmissiveFresnel): Bool {
  return reg0.RGB;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ALPHA = temp.1.get_value();
}

static function <none>(_: prefab.EmissiveFresnel): Bool {
  return reg0.ALPHA;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.REVERSE = temp.1.get_value();
}

static function <none>(_: prefab.EmissiveFresnel): Bool {
  return reg0.REVERSE;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.innerColor = temp.1.get_value();
}

static function <none>(_: prefab.EmissiveFresnel): Int {
  return reg0.innerColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.outerColor = temp.1.get_value();
}

static function <none>(_: prefab.EmissiveFresnel): Int {
  return reg0.outerColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.bias = temp.1.get_value();
}

static function <none>(_: prefab.EmissiveFresnel): Float {
  return reg0.bias;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scale = temp.1.get_value();
}

static function <none>(_: prefab.EmissiveFresnel): Float {
  return reg0.scale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.power = temp.1.get_value();
}

static function <none>(_: prefab.EmissiveFresnel): Float {
  return reg0.power;
}

