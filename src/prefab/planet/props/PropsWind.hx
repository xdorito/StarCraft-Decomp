// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.props.$PropsWind extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.trunkTiling = 1000;
    this.trunkIntensity = 1;
    this.saturateHeight = 10000;
    this.usePos = false;
    this.useGreen = false;
    this.windTiling = 0.5;
    this.intensity = 1;
    this.scrollSpeed = 1;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.props.$PropsWind.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "tex", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scrollSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "windTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useGreen", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "usePos", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 10000, hasSetter: false, meta: new dynobj@10325(), name: "saturateHeight", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "trunkIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "trunkTiling", type: [unknown enum variant]};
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
      prefab.planet.props.$PropsWind.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.planet.props.$PropsWind.serializablePropsFields;
  }
}

class prefab.planet.props.PropsWind extends hrt.prefab.Shader {
  var tex: Dynamic;
  var scrollSpeed: Float;
  var intensity: Float;
  var windTiling: Float;
  var useGreen: Bool;
  var usePos: Bool;
  var saturateHeight: Float;
  var trunkIntensity: Float;
  var trunkTiling: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.planet.props.PropsWind, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.trunkTiling = 1000;
    this.trunkIntensity = 1;
    this.saturateHeight = 10000;
    this.usePos = false;
    this.useGreen = false;
    this.windTiling = 0.5;
    this.intensity = 1;
    this.scrollSpeed = 1;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.props.$PropsWind.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "tex", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scrollSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "windTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useGreen", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "usePos", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 10000, hasSetter: false, meta: new dynobj@10325(), name: "saturateHeight", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "trunkIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "trunkTiling", type: [unknown enum variant]};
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
      prefab.planet.props.$PropsWind.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.planet.props.$PropsWind.serializablePropsFields;
  }

  function makeShader(): hxsl.Shader {
    return new prefab.planet.props.PropsWindShader@34496();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    // getTextureFromValue@31532
    sh.tex__ = getTextureFromValue(this.tex, [unknown enum variant]);
    sh.scrollSpeed__ = this.scrollSpeed;
    sh.intensity__ = this.intensity;
    sh.windTiling__ = this.windTiling;
    sh.constModified = true;
    sh.useGreen__ = this.useGreen;
    sh.constModified = true;
    sh.usePos__ = this.usePos;
    sh.saturateHeight__ = this.saturateHeight;
    sh.trunkIntensity__ = this.trunkIntensity;
    sh.trunkTiling__ = this.trunkTiling;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4802
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Material");
    element = new hide.kit.Texture@24885(element, "tex");
    // set_label@24711
    element.fieldName = "tex";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@40038
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.tex = temp.0.get_value();
    };
    // closure : <none>@40039
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "scrollSpeed", 0, 1);
    element = new hide.kit.Range@16892("Scroll Speed");
    element.fieldName = "scrollSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40040
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scrollSpeed = temp.1.get_value();
    };
    // closure : <none>@40041
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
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
    // closure : <none>@40042
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.intensity = temp.1.get_value();
    };
    // closure : <none>@40043
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "windTiling", 1, 10);
    element = new hide.kit.Range@16892("Wind Tiling");
    element.fieldName = "windTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40044
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.windTiling = temp.1.get_value();
    };
    // closure : <none>@40045
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "trunkTiling", 1, 10);
    element = new hide.kit.Range@16892("Trunk Tiling");
    element.fieldName = "trunkTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40046
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.trunkTiling = temp.1.get_value();
    };
    // closure : <none>@40047
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "saturateHeight", 1, 100000);
    element = new hide.kit.Range@16892("Saturate Height");
    element.fieldName = "saturateHeight";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40048
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.saturateHeight = temp.1.get_value();
    };
    // closure : <none>@40049
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "trunkIntensity", 0, 10);
    element = new hide.kit.Range@16892("Trunk Intensity");
    element.fieldName = "trunkIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40050
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.trunkIntensity = temp.1.get_value();
    };
    // closure : <none>@40051
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "useGreen");
    // set_label@24711
    element.fieldName = "useGreen";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40052
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.useGreen = temp.1.get_value();
    };
    // closure : <none>@40053
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "usePos");
    // set_label@24711
    element.fieldName = "usePos";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40054
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.usePos = temp.1.get_value();
    };
    // closure : <none>@40055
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@25288
    this.copyFromDynamic(obj);
    this.tex = obj["tex"];
    if (obj["scrollSpeed"] != null) {
    }
    this.scrollSpeed = 1;
    if (obj["intensity"] != null) {
    }
    this.intensity = 1;
    if (obj["windTiling"] != null) {
    }
    this.windTiling = 0.5;
    if (obj["useGreen"] != null) {
    }
    if (obj["useGreen"]) {
    }
    this.useGreen = false;
    if (obj["usePos"] != null) {
    }
    if (obj["usePos"]) {
    }
    this.usePos = false;
    if (obj["saturateHeight"] != null) {
    }
    this.saturateHeight = 10000;
    if (obj["trunkIntensity"] != null) {
    }
    this.trunkIntensity = 1;
    if (obj["trunkTiling"] != null) {
    }
    this.trunkTiling = 1000;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.tex = obj.tex;
    this.scrollSpeed = obj.scrollSpeed;
    this.intensity = obj.intensity;
    this.windTiling = obj.windTiling;
    this.useGreen = obj.useGreen;
    this.usePos = obj.usePos;
    this.saturateHeight = obj.saturateHeight;
    this.trunkIntensity = obj.trunkIntensity;
    this.trunkTiling = obj.trunkTiling;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.tex != null) {
      obj["tex"] = this.tex;
    }
    if (this.scrollSpeed != 1) {
      obj["scrollSpeed"] = this.scrollSpeed;
    }
    if (this.intensity != 1) {
      obj["intensity"] = this.intensity;
    }
    if (this.windTiling != 0.5) {
      obj["windTiling"] = this.windTiling;
    }
    if (this.useGreen != false) {
      obj["useGreen"] = this.useGreen;
    }
    if (this.usePos != false) {
      obj["usePos"] = this.usePos;
    }
    if (this.saturateHeight != 10000) {
      obj["saturateHeight"] = this.saturateHeight;
    }
    if (this.trunkIntensity != 1) {
      obj["trunkIntensity"] = this.trunkIntensity;
    }
    if (this.trunkTiling != 1000) {
      obj["trunkTiling"] = this.trunkTiling;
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
  temp.1.tex = temp.0.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Dynamic {
  return reg0.tex;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scrollSpeed = temp.1.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Float {
  return reg0.scrollSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.windTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Float {
  return reg0.windTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.trunkTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Float {
  return reg0.trunkTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.saturateHeight = temp.1.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Float {
  return reg0.saturateHeight;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.trunkIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Float {
  return reg0.trunkIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useGreen = temp.1.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Bool {
  return reg0.useGreen;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.usePos = temp.1.get_value();
}

static function <none>(_: prefab.planet.props.PropsWind): Bool {
  return reg0.usePos;
}

