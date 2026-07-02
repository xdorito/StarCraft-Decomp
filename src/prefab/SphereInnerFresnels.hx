// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$SphereInnerFresnels extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.scaleZ = 1;
    this.scaleY = 1;
    this.scaleX = 1;
    this.backwardFadeIntensity = 5;
    this.minRadius = 0.5;
    this.fresnelColor = 16777215;
    this.fresnelIntensity = 3;
    this.animationFrequency = 2;
    this.spheresCount = 4;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$SphereInnerFresnels.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "spheresCount", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "animationFrequency", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "fresnelIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "fresnelColor", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "minRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "backwardFadeIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$SphereInnerFresnels.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.$SphereInnerFresnels.serializablePropsFields;
  }
}

class prefab.SphereInnerFresnels extends hrt.prefab.Shader {
  var spheresCount: Int;
  var animationFrequency: Float;
  var fresnelIntensity: Float;
  var fresnelColor: Int;
  var minRadius: Float;
  var backwardFadeIntensity: Float;
  var scaleX: Float;
  var scaleY: Float;
  var scaleZ: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.SphereInnerFresnels, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.scaleZ = 1;
    this.scaleY = 1;
    this.scaleX = 1;
    this.backwardFadeIntensity = 5;
    this.minRadius = 0.5;
    this.fresnelColor = 16777215;
    this.fresnelIntensity = 3;
    this.animationFrequency = 2;
    this.spheresCount = 4;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$SphereInnerFresnels.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "spheresCount", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "animationFrequency", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "fresnelIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "fresnelColor", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "minRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "backwardFadeIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$SphereInnerFresnels.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.$SphereInnerFresnels.serializablePropsFields;
  }

  function makeShader(): hxsl.Shader {
    return new prefab.SphereInnerFresnelsShader@33697();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var s = this.shader;
    s.spheresCount__ = this.spheresCount;
    s.animationFrequency__ = this.animationFrequency;
    s.fresnelIntensity__ = this.fresnelIntensity;
    s.fresnelColor__.x = this.fresnelColor >> 16 && 255 / 255;
    s.fresnelColor__.y = this.fresnelColor >> 8 && 255 / 255;
    s.fresnelColor__.z = this.fresnelColor && 255 / 255;
    s.minRadius__ = this.minRadius;
    s.backwardFadeIntensity__ = this.backwardFadeIntensity;
    s.scale__.x = this.scaleX;
    s.scale__.y = this.scaleY;
    s.scale__.z = this.scaleZ;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Properties");
    element = new hide.kit.Range@16892(element, "spheresCount", 1, 10);
    element = new hide.kit.Range@16892([unknown enum variant]);
    // set_label@24711
    element.int = true;
    element.fieldName = "spheresCount";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38866
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.spheresCount = temp.0.get_value();
    };
    // closure : <none>@38867
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "animationFrequency", 0, 10);
    element = new hide.kit.Range@16892("Animation Frequency");
    element.fieldName = "animationFrequency";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38868
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.animationFrequency = temp.1.get_value();
    };
    // closure : <none>@38869
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fresnelIntensity", 0, 10);
    element = new hide.kit.Range@16892("Fresnel Intensity");
    element.fieldName = "fresnelIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38870
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fresnelIntensity = temp.1.get_value();
    };
    // closure : <none>@38871
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "fresnelColor");
    // set_label@24711
    element.fieldName = "fresnelColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38872
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fresnelColor = temp.1.get_value();
    };
    // closure : <none>@38873
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "minRadius", 0, 1);
    element = new hide.kit.Range@16892("Min Radius");
    element.fieldName = "minRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38874
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minRadius = temp.1.get_value();
    };
    // closure : <none>@38875
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "backwardFadeIntensity", 0, 10);
    element = new hide.kit.Range@16892("Backward Fade Intensity");
    element.fieldName = "backwardFadeIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38876
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.backwardFadeIntensity = temp.1.get_value();
    };
    // closure : <none>@38877
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "scaleX", 0, 10);
    element = new hide.kit.Range@16892("Scale X");
    element.fieldName = "scaleX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38878
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scaleX = temp.1.get_value();
    };
    // closure : <none>@38879
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "scaleY", 0, 10);
    element = new hide.kit.Range@16892("Scale Y");
    element.fieldName = "scaleY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38880
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scaleY = temp.1.get_value();
    };
    // closure : <none>@38881
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "scaleZ", 0, 10);
    element = new hide.kit.Range@16892("Scale Z");
    element.fieldName = "scaleZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38882
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scaleZ = temp.1.get_value();
    };
    // closure : <none>@38883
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
    if (obj["spheresCount"] != null) {
    }
    this.spheresCount = 4;
    if (obj["animationFrequency"] != null) {
    }
    this.animationFrequency = 2;
    if (obj["fresnelIntensity"] != null) {
    }
    this.fresnelIntensity = 3;
    if (obj["fresnelColor"] != null) {
    }
    this.fresnelColor = 16777215;
    if (obj["minRadius"] != null) {
    }
    this.minRadius = 0.5;
    if (obj["backwardFadeIntensity"] != null) {
    }
    this.backwardFadeIntensity = 5;
    if (obj["scaleX"] != null) {
    }
    this.scaleX = 1;
    if (obj["scaleY"] != null) {
    }
    this.scaleY = 1;
    if (obj["scaleZ"] != null) {
    }
    this.scaleZ = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.spheresCount = obj.spheresCount;
    this.animationFrequency = obj.animationFrequency;
    this.fresnelIntensity = obj.fresnelIntensity;
    this.fresnelColor = obj.fresnelColor;
    this.minRadius = obj.minRadius;
    this.backwardFadeIntensity = obj.backwardFadeIntensity;
    this.scaleX = obj.scaleX;
    this.scaleY = obj.scaleY;
    this.scaleZ = obj.scaleZ;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.spheresCount != 4) {
      obj["spheresCount"] = this.spheresCount;
    }
    if (this.animationFrequency != 2) {
      obj["animationFrequency"] = this.animationFrequency;
    }
    if (this.fresnelIntensity != 3) {
      obj["fresnelIntensity"] = this.fresnelIntensity;
    }
    if (this.fresnelColor != 16777215) {
      obj["fresnelColor"] = this.fresnelColor;
    }
    if (this.minRadius != 0.5) {
      obj["minRadius"] = this.minRadius;
    }
    if (this.backwardFadeIntensity != 5) {
      obj["backwardFadeIntensity"] = this.backwardFadeIntensity;
    }
    if (this.scaleX != 1) {
      obj["scaleX"] = this.scaleX;
    }
    if (this.scaleY != 1) {
      obj["scaleY"] = this.scaleY;
    }
    if (this.scaleZ != 1) {
      obj["scaleZ"] = this.scaleZ;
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
  temp.1.spheresCount = temp.0.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Int {
  return reg0.spheresCount;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.animationFrequency = temp.1.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Float {
  return reg0.animationFrequency;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fresnelIntensity = temp.1.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Float {
  return reg0.fresnelIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fresnelColor = temp.1.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Int {
  return reg0.fresnelColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minRadius = temp.1.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Float {
  return reg0.minRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.backwardFadeIntensity = temp.1.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Float {
  return reg0.backwardFadeIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleX = temp.1.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Float {
  return reg0.scaleX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleY = temp.1.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Float {
  return reg0.scaleY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleZ = temp.1.get_value();
}

static function <none>(_: prefab.SphereInnerFresnels): Float {
  return reg0.scaleZ;
}

