// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$DitherBlendShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.range__ = 0;
    this.start__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.DitherBlend extends hrt.prefab.Shader {
  var range: Float;
  var start: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$DitherBlend.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "range", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "start", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: null};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 11)[4] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 11)[5] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 11)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$DitherBlend.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return prefab.$DitherBlend.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.DitherBlend, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.start = 0;
    this.range = 0.5;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new prefab.DitherBlendShader@33131();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    sh.range__ = this.range;
    sh.start__ = this.start;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Blend");
    element = new hide.kit.Range@16892(element, "start", 0, 1);
    element = new hide.kit.Range@16892("Start");
    element.fieldName = "start";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38188
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.start = temp.0.get_value();
    };
    // closure : <none>@38189
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "range", 0, 1);
    element = new hide.kit.Range@16892("Range");
    element.fieldName = "range";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38190
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.range = temp.1.get_value();
    };
    // closure : <none>@38191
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
    if (obj["range"] != null) {
    }
    this.range = 0.5;
    if (obj["start"] != null) {
    }
    this.start = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.range = obj.range;
    this.start = obj.start;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.range != 0.5) {
      obj["range"] = this.range;
    }
    if (this.start != 0) {
      obj["start"] = this.start;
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
  temp.1.start = temp.0.get_value();
}

static function <none>(_: prefab.DitherBlend): Float {
  return reg0.start;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.range = temp.1.get_value();
}

static function <none>(_: prefab.DitherBlend): Float {
  return reg0.range;
}

