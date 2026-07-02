// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$Eye extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.color = 12216344;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Eye.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mask", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 12216344, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      prefab.$Eye.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return prefab.$Eye.serializablePropsFields;
  }
}

class prefab.$EyeShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.Eye extends hrt.prefab.Shader {
  var mask: <none>;
  var color: Int;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.Eye, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.color = 12216344;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Eye.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mask", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 12216344, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      prefab.$Eye.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return prefab.$Eye.serializablePropsFields;
  }

  function makeShader(): hxsl.Shader {
    return new prefab.EyeShader@33205();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var s = this.shader;
    if (this.mask != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    s.mask__ = fromColor(0, null);
    s.color__ = new h3d.VectorImpl@664(this.color >> 16 && 255 * 0.00392156862745098, this.color >> 8 && 255 * 0.00392156862745098, this.color && 255 * 0.00392156862745098);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Material");
    element = new hide.kit.File@16481(element, "mask");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "mask";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38266
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.mask = temp.0.get_value();
    };
    // closure : <none>@38267
    element.getFieldValue = this.<none>;
    element = new hide.kit.Color@16489(element, "color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38268
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.color = temp.1.get_value();
    };
    // closure : <none>@38269
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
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
    this.mask = obj["mask"];
    if (obj["color"] != null) {
    }
    this.color = 12216344;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.mask = obj.mask;
    this.color = obj.color;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.mask != null) {
      obj["mask"] = this.mask;
    }
    if (this.color != 12216344) {
      obj["color"] = this.color;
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
  temp.1.mask = temp.0.get_value();
}

static function <none>(_: prefab.Eye): <none> {
  return reg0.mask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: prefab.Eye): Int {
  return reg0.color;
}

