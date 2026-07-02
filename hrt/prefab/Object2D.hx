// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.Object2D extends hrt.prefab.Prefab {
  var local2d: h2d.Object;
  var x: Float;
  var y: Float;
  var scaleX: Float;
  var scaleY: Float;
  var rotation: Float;
  var visible: Bool;
  var blendMode: other;
  static var tmpPoint: h2d.col.PointImpl;
  static var tmpMat: h2d.col.Matrix;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Object2D.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 14)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 14)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 14)[7] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 14)[8] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 14)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Object2D.serializablePropsFields = <none>(alloc_array([missing expr], 14));
    }
    return hrt.prefab.$Object2D.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.Object2D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.blendMode = [unknown enum variant];
    this.visible = true;
    this.rotation = 0;
    this.scaleY = 1;
    this.scaleX = 1;
    this.y = 0;
    this.x = 0;
    this.local2d = null;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  static function getLocal2d(prefab: hrt.prefab.Prefab): h2d.Object {
    // check@14
    var obj2d = if (hrt.prefab.$Object2D.check(prefab)) {
      prefab;
    } else {
      null;
    };
    if (obj2d != null) {
      return obj2d.local2d;
    }
    return null;
  }

  function get_scaleArray(): hl.types.ArrayBytes_Float {
    // alloc_bytes@14396
    alloc_bytes(16)[0 << 3] = this.scaleX;
    0++;
    alloc_bytes(16)[0 << 3] = this.scaleY;
    0++;
    // allocF64@57
    return allocF64(alloc_bytes(16), 2);
  }

  function set_scaleArray(_: hl.types.ArrayBytes_Float): hl.types.ArrayBytes_Float {
    if (array.length <= 0) {
    }
    this.scaleX = array.bytes[0 << 3];
    if (array.length <= 1) {
    }
    this.scaleY = array.bytes[1 << 3];
    return array;
  }

  function makeObject(_: h2d.Object): h2d.Object {
    return new h2d.Object@425(parent2d);
  }

  function makeInstance() {
    this.local2d = this.makeObject(this.shared.current2d);
    if (this.local2d != null) {
      this.local2d.name = this.name;
    }
    this.updateInstance(null);
  }

  function __makeInternal(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    this.makeInstance();
    var old2d = this.shared.current2d;
    if (this.local2d != null) {
    }
    this.shared.current2d = this.shared.current2d;
    if (this._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // makeChild@4770
      this.makeChild(c);
    }
    this.shared.current2d = old2d;
    this.postMakeInstance();
    return this;
  }

  function loadTransform(_: other) {
    this.x = t.x;
    this.y = t.y;
    this.scaleX = t.scaleX;
    this.scaleY = t.scaleY;
    this.rotation = t.rotation;
  }

  function saveTransform(): other {
    return {rotation: this.rotation, scaleX: this.scaleX, scaleY: this.scaleY, x: this.x, y: this.y};
  }

  function setTransform(_: other) {
    this.x = t.x;
    this.y = t.y;
    this.scaleX = t.scaleX;
    this.scaleY = t.scaleY;
    this.rotation = t.rotation;
  }

  function applyTransform(_: h2d.Object) {
    o.posChanged = true;
    o.x = this.x;
    o.posChanged = true;
    o.y = this.y;
    o.posChanged = true;
    o.scaleX = this.scaleX;
    o.posChanged = true;
    o.scaleY = this.scaleY;
    o.posChanged = true;
    o.rotation = this.rotation * 3.141592653589793 / 180;
  }

  function updateInstance(_: <none>) {
    var o = this.local2d;
    o.posChanged = true;
    o.x = this.x;
    o.posChanged = true;
    o.y = this.y;
    if (propName != null) {
      // indexOf@5
    }
    if (propName.indexOf("scale", null) == 0) {
      o.posChanged = true;
      o.scaleX = this.scaleX;
      o.posChanged = true;
      o.scaleY = this.scaleY;
    }
    if (propName != null) {
      // indexOf@5
    }
    if (propName.indexOf("rotation", null) == 0) {
      o.posChanged = true;
      o.rotation = this.rotation * 3.141592653589793 / 180;
    }
    if (propName != null) {
    }
    if (propName == "visible") {
    }
    if (propName != null) {
    }
    if (propName == "blendMode") {
      if (this.blendMode != null) {
        o.blendMode = this.blendMode;
      }
    }
  }

  function getDefaultEditorName(): <none> {
    // get_type@4764
    if (this.get_type() == "object2D") {
      return "group2D";
    }
    // getDefaultEditorName@4798
    return this.getDefaultEditorName();
  }

  function getTransformMatrix(_: h2d.col.Matrix): h2d.col.Matrix {
    if (m == null) {
      m = new h2d.col.Matrix@1353();
    }
    m.a = this.scaleX;
    m.b = 0;
    m.c = 0;
    m.d = this.scaleY;
    m.x = 0;
    m.y = 0;
    // rotate@6498
    m.rotate(this.rotation * 3.141592653589793 / 180);
    m.x = m.x + this.x;
    m.y = m.y + this.y;
    return m;
  }

  function setTransformMatrix(_: h2d.col.Matrix) {
    if (hrt.prefab.$Object2D.tmpPoint == null) {
    }
    // math_sqrt@15808
    new h2d.col.PointImpl@447(0, 0).x = math_sqrt(m.a * m.a + m.b * m.b);
    // math_sqrt@15808
    new h2d.col.PointImpl@447(0, 0).y = math_sqrt(m.c * m.c + m.d * m.d);
    new h2d.col.PointImpl@447(0, 0).x = new h2d.col.PointImpl@447(0, 0).x * -1;
    new h2d.col.PointImpl@447(0, 0).y = new h2d.col.PointImpl@447(0, 0).y * -1;
    this.scaleX = hrt.prefab.$Object2D.tmpPoint.x;
    this.scaleY = hrt.prefab.$Object2D.tmpPoint.y;
    hrt.prefab.$Object2D.tmpMat.a = 1 / this.scaleX;
    hrt.prefab.$Object2D.tmpMat.b = 0;
    hrt.prefab.$Object2D.tmpMat.c = 0;
    hrt.prefab.$Object2D.tmpMat.d = 1 / this.scaleY;
    hrt.prefab.$Object2D.tmpMat.x = 0;
    hrt.prefab.$Object2D.tmpMat.y = 0;
    // multiply@6493
    hrt.prefab.$Object2D.tmpMat.multiply(hrt.prefab.$Object2D.tmpMat, m);
    // math_atan2@16707
    this.rotation = math_atan2(hrt.prefab.$Object2D.tmpMat.b, hrt.prefab.$Object2D.tmpMat.a) * 180 / 3.141592653589793;
    this.x = m.x;
    this.y = m.y;
    this.updateInstance(null);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // allEnums@16382
    var enumList = allEnums(h2d.$BlendMode);
    // alloc_array@333
    // <none>@334
    var selectBlendMode = <none>(alloc_array([missing expr], 0));
    while (enumList.length > 0) {
      if (enumList.length <= 0) {
        var e = null;
      }
      e = enumList.array[0];
      0++;
      new dynobj@10325()["value"] = e;
      // enumConstructor@16378
      new dynobj@10325()["label"] = enumConstructor(e);
      // push@64
    }
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Position");
    element = new hide.kit.Line@16459(element, "Position");
    element.label = "Position";
    element = new hide.kit.Slider@16839(element, "x");
    // set_label@24711
    element.fieldName = "x";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31765
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.x = temp.0.get_value();
    };
    // closure : <none>@31766
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "y");
    // set_label@24711
    element.fieldName = "y";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31767
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.y = temp.1.get_value();
    };
    // closure : <none>@31768
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.SliderGroup@16847(element, "Scale");
    element.label = "Scale";
    element = new hide.kit.Slider@16839(element, "scaleX");
    // set_label@24711
    element.defaultValue = 1;
    element.fieldName = "scaleX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31769
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scaleX = temp.1.get_value();
    };
    // closure : <none>@31770
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "scaleY");
    // set_label@24711
    element.defaultValue = 1;
    element.fieldName = "scaleY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31771
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scaleY = temp.1.get_value();
    };
    // closure : <none>@31772
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "rotation");
    element.min = -180;
    // syncValueUI@25244
    element.syncValueUI();
    element.max = 180;
    // syncValueUI@25244
    element.syncValueUI();
    element.wrap = true;
    // set_label@24711
    element.fieldName = "rotation";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31773
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.rotation = temp.1.get_value();
    };
    // closure : <none>@31774
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Display");
    element = new hide.kit.Checkbox@16484(element, "visible");
    // set_label@24711
    element.fieldName = "visible";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31775
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.visible = temp.1.get_value();
    };
    // closure : <none>@31776
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Select@16446(element, "blendMode", selectBlendMode);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {label: "None", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {label: "Alpha", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {label: "Add", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {label: "Alpha Add", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {label: "Soft Add", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[5] = {label: "Multiply", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[6] = {label: "Alpha Multiply", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[7] = {label: "Erase", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[8] = {label: "Screen", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[9] = {label: "Sub", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[10] = {label: "Max", value: [unknown enum variant]};
      alloc_array([missing expr], 12)[11] = {label: "Min", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 12)));
    }
    element.fieldName = "blendMode";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31777
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blendMode = temp.1.get_value();
    };
    // closure : <none>@31778
    element.getFieldValue = this.<none>;
    var _ = true;
  }

  function editorRemoveInstanceObjects() {
    if (this.local2d != null) {
      if (this.local2d != null) {
        if (this.local2d.parent != null) {
          this.local2d.parent.visible(this.local2d);
        }
      }
      this.local2d = null;
    }
    // editorRemoveInstanceObjects@4800
    this.editorRemoveInstanceObjects();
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
    if (this.shared.root2d == null) {
      this.shared.current2d = new h2d.Object@425(null);
      this.shared.root2d = new h2d.Object@425(null);
    }
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
    if (obj["x"] != null) {
    }
    this.x = 0;
    if (obj["y"] != null) {
    }
    this.y = 0;
    if (obj["scaleX"] != null) {
    }
    this.scaleX = 1;
    if (obj["scaleY"] != null) {
    }
    this.scaleY = 1;
    if (obj["rotation"] != null) {
    }
    this.rotation = 0;
    if (obj["visible"] != null) {
    }
    this.visible = true;
    // isOfType@387
    if (!isOfType(obj["blendMode"], $String)) {
    }
    if (obj["blendMode"] == null) {
      // enumOrNullByName@31754
    }
    this.blendMode = obj["blendMode"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.x = obj.x;
    this.y = obj.y;
    this.scaleX = obj.scaleX;
    this.scaleY = obj.scaleY;
    this.rotation = obj.rotation;
    this.visible = obj.visible;
    this.blendMode = obj.blendMode;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.x != 0) {
      obj["x"] = this.x;
    }
    if (this.y != 0) {
      obj["y"] = this.y;
    }
    if (this.scaleX != 1) {
      obj["scaleX"] = this.scaleX;
    }
    if (this.scaleY != 1) {
      obj["scaleY"] = this.scaleY;
    }
    if (this.rotation != 0) {
      obj["rotation"] = this.rotation;
    }
    if (this.visible != true) {
      obj["visible"] = this.visible;
    }
    if (this.blendMode != [unknown enum variant]) {
      // enumConstructor@16378
      obj["blendMode"] = enumConstructor(this.blendMode);
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
    this.local2d = null;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.x = temp.0.get_value();
}

static function <none>(_: hrt.prefab.Object2D): Float {
  return reg0.x;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.y = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object2D): Float {
  return reg0.y;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object2D): Float {
  return reg0.scaleX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object2D): Float {
  return reg0.scaleY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotation = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object2D): Float {
  return reg0.rotation;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.visible = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object2D): Bool {
  return reg0.visible;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blendMode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Object2D): other {
  return reg0.blendMode;
}

