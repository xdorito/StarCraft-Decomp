// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$EyeSparkleShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.pointScale__ = new h3d.VectorImpl@664(0, 0, 0);
    this.pointOffset__ = new h3d.VectorImpl@664(0, 0, 0);
    this.power__ = 0;
    this.scale__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.EyeSparkle extends hrt.prefab.Shader {
  var scale: Float;
  var power: Float;
  var pointOffsetX: Float;
  var pointOffsetY: Float;
  var pointScaleX: Float;
  var pointScaleY: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$EyeSparkle.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 15)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "pointOffsetX", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "pointOffsetY", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "pointScaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "pointScaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 15)[8] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 15)[9] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 15)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$EyeSparkle.serializablePropsFields = <none>(alloc_array([missing expr], 15));
    }
    return prefab.$EyeSparkle.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.EyeSparkle, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.pointScaleY = 1;
    this.pointScaleX = 1;
    this.pointOffsetY = 0;
    this.pointOffsetX = 0;
    this.power = 1;
    this.scale = 1;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new prefab.EyeSparkleShader@33234();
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
    s.scale__ = this.scale;
    s.power__ = this.power;
    s.pointOffset__.x = this.pointOffsetX;
    s.pointOffset__.y = this.pointOffsetY;
    s.pointScale__.x = this.pointScaleX;
    s.pointScale__.y = this.pointScaleY;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Properties");
    element = new hide.kit.Range@16892(element, "scale", 0, 1);
    element = new hide.kit.Range@16892("Scale");
    element.fieldName = "scale";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38298
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.scale = temp.0.get_value();
    };
    // closure : <none>@38299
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
    // closure : <none>@38300
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.power = temp.1.get_value();
    };
    // closure : <none>@38301
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "pointOffsetX", -0.1, 0.1);
    element = new hide.kit.Range@16892("Point Offset X");
    element.fieldName = "pointOffsetX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38302
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.pointOffsetX = temp.1.get_value();
    };
    // closure : <none>@38303
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "pointOffsetY", -0.1, 0.1);
    element = new hide.kit.Range@16892("Point Offset Y");
    element.fieldName = "pointOffsetY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38304
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.pointOffsetY = temp.1.get_value();
    };
    // closure : <none>@38305
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "pointScaleX", 0.1, 1);
    element = new hide.kit.Range@16892("Point Scale X");
    element.fieldName = "pointScaleX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38306
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.pointScaleX = temp.1.get_value();
    };
    // closure : <none>@38307
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "pointScaleY", 0.1, 1);
    element = new hide.kit.Range@16892("Point Scale Y");
    element.fieldName = "pointScaleY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38308
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.pointScaleY = temp.1.get_value();
    };
    // closure : <none>@38309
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
    if (obj["scale"] != null) {
    }
    this.scale = 1;
    if (obj["power"] != null) {
    }
    this.power = 1;
    if (obj["pointOffsetX"] != null) {
    }
    this.pointOffsetX = 0;
    if (obj["pointOffsetY"] != null) {
    }
    this.pointOffsetY = 0;
    if (obj["pointScaleX"] != null) {
    }
    this.pointScaleX = 1;
    if (obj["pointScaleY"] != null) {
    }
    this.pointScaleY = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.scale = obj.scale;
    this.power = obj.power;
    this.pointOffsetX = obj.pointOffsetX;
    this.pointOffsetY = obj.pointOffsetY;
    this.pointScaleX = obj.pointScaleX;
    this.pointScaleY = obj.pointScaleY;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.scale != 1) {
      obj["scale"] = this.scale;
    }
    if (this.power != 1) {
      obj["power"] = this.power;
    }
    if (this.pointOffsetX != 0) {
      obj["pointOffsetX"] = this.pointOffsetX;
    }
    if (this.pointOffsetY != 0) {
      obj["pointOffsetY"] = this.pointOffsetY;
    }
    if (this.pointScaleX != 1) {
      obj["pointScaleX"] = this.pointScaleX;
    }
    if (this.pointScaleY != 1) {
      obj["pointScaleY"] = this.pointScaleY;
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
  temp.1.scale = temp.0.get_value();
}

static function <none>(_: prefab.EyeSparkle): Float {
  return reg0.scale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.power = temp.1.get_value();
}

static function <none>(_: prefab.EyeSparkle): Float {
  return reg0.power;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.pointOffsetX = temp.1.get_value();
}

static function <none>(_: prefab.EyeSparkle): Float {
  return reg0.pointOffsetX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.pointOffsetY = temp.1.get_value();
}

static function <none>(_: prefab.EyeSparkle): Float {
  return reg0.pointOffsetY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.pointScaleX = temp.1.get_value();
}

static function <none>(_: prefab.EyeSparkle): Float {
  return reg0.pointScaleX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.pointScaleY = temp.1.get_value();
}

static function <none>(_: prefab.EyeSparkle): Float {
  return reg0.pointScaleY;
}

