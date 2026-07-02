// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$ZDecalShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.range__ = 0;
    this.smoothness__ = 0;
    this.zColor__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.ZDecal extends hrt.prefab.l3d.Polygon {
  var zColor: Int;
  var range: Float;
  var smoothness: Float;
  var shader: prefab.ZDecalShader;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$ZDecal.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "zColor", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "range", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "smoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 21)[14] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 21)[15] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[16] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 21)[20] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$ZDecal.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return prefab.$ZDecal.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.ZDecal, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.smoothness = 1;
    this.range = 1;
    this.zColor = 16777215;
    // __constructor__@20963
    __constructor__(this, parent, contextShared);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    this.shader = new prefab.ZDecalShader@33859();
    // makeObject@20976
    var obj = this.makeObject(parent);
    // setPassName@3465
    obj.material.passes.setPassName("beforeTonemappingDecal");
    // setBlendMode@3467
    obj.material.passes.setBlendMode([unknown enum variant]);
    // set_depthWrite@3495
    // set_depthTest@3497
    // set_culling@3494
    // set_castShadows@4571
    // addShader@3472
    return obj;
  }

  function updateInstance(_: <none>) {
    // updateInstance@20972
    this.updateInstance(propName);
    var s = this.shader;
    s.range__ = this.range;
    s.smoothness__ = this.smoothness;
    s.zColor__ = new h3d.VectorImpl@664(this.zColor >> 16 && 255 * 0.00392156862745098, this.zColor >> 8 && 255 * 0.00392156862745098, this.zColor && 255 * 0.00392156862745098);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "ZDecal");
    element = new hide.kit.Color@16489(element, "zColor");
    // set_label@24711
    element.fieldName = "zColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@39054
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.zColor = temp.0.get_value();
    };
    // closure : <none>@39055
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "range");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "range";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39056
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.range = temp.1.get_value();
    };
    // closure : <none>@39057
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "smoothness");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "smoothness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39058
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.smoothness = temp.1.get_value();
    };
    // closure : <none>@39059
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
    // copyFromDynamic@20980
    this.copyFromDynamic(obj);
    if (obj["zColor"] != null) {
    }
    this.zColor = 16777215;
    if (obj["range"] != null) {
    }
    this.range = 1;
    if (obj["smoothness"] != null) {
    }
    this.smoothness = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@20981
    this.copyFromOther(obj);
    obj = obj;
    this.zColor = obj.zColor;
    this.range = obj.range;
    this.smoothness = obj.smoothness;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@20982
    obj = this.copyToDynamic(obj);
    if (this.zColor != 16777215) {
      obj["zColor"] = this.zColor;
    }
    if (this.range != 1) {
      obj["range"] = this.range;
    }
    if (this.smoothness != 1) {
      obj["smoothness"] = this.smoothness;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@20983
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.zColor = temp.0.get_value();
}

static function <none>(_: prefab.ZDecal): Int {
  return reg0.zColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.range = temp.1.get_value();
}

static function <none>(_: prefab.ZDecal): Float {
  return reg0.range;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.smoothness = temp.1.get_value();
}

static function <none>(_: prefab.ZDecal): Float {
  return reg0.smoothness;
}

