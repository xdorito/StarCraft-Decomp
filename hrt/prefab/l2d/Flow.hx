// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.Flow extends hrt.prefab.Object2D {
  var width: Int;
  var height: Int;
  var vAlign: Int;
  var hAlign: Int;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Flow.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "width", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "height", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "vAlign", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "hAlign", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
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
      hrt.prefab.l2d.$Flow.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l2d.$Flow.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l2d.Flow, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.hAlign = 0;
    this.vAlign = 0;
    this.height = 0;
    this.width = 0;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  function makeObject(_: h2d.Object): h2d.Object {
    return new h2d.Flow@1073(parent2d);
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    var flow = this.local2d;
    if (this.height > 0) {
      // set_maxHeight@8332
      // set_minHeight@8335
    } else {
      // set_maxHeight@8332
      // set_minHeight@8335
    }
    if (this.width > 0) {
      // set_maxWidth@8331
    } else {
      // set_maxWidth@8331
    }
    switch (this.vAlign) {
      case 1:
      case 2:
    }
    // set_verticalAlign@8292
    switch (this.vAlign) {
      case 1:
      case 2:
    }
    // set_horizontalAlign@8290
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6468
    this.edit2(ctx);
    var hLeftBtn = null;
    var hCenterBtn = null;
    var hRightBtn = null;
    var vTopBtn = null;
    var vCenterBtn = null;
    var vBottomBtn = null;
    var element = new hide.kit.Category@16470(ctx.root, null, "Parameters");
    element = new hide.kit.Line@16459(element, "Horizontal Align");
    element.label = "Horizontal Align";
    hLeftBtn = new hide.kit.Button@16460(element, "hLeftBtn", "Left");
    hCenterBtn = new hide.kit.Button@16460(element, "hCenterBtn", "Center");
    hRightBtn = new hide.kit.Button@16460(element, "hRightBtn", "Right");
    element = new hide.kit.Line@16459(element, "Vertical Align");
    element.label = "Vertical Align";
    vTopBtn = new hide.kit.Button@16460(element, "vTopBtn", "Top");
    vCenterBtn = new hide.kit.Button@16460(element, "vCenterBtn", "Center");
    vBottomBtn = new hide.kit.Button@16460(element, "vBottomBtn", "Bottom");
    element = new hide.kit.Range@16892(element, "height", 0, 500);
    element = new hide.kit.Range@16892("Height");
    element.int = true;
    element.fieldName = "height";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32583
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.height = temp.0.get_value();
    };
    // closure : <none>@32584
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "width", 0, 500);
    element = new hide.kit.Range@16892("Width");
    element.int = true;
    element.fieldName = "width";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32585
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.width = temp.1.get_value();
    };
    // closure : <none>@32586
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
    // closure capture
    <construct0>().0 = hLeftBtn;
    // closure capture
    <construct0>().1 = hCenterBtn;
    // closure capture
    <construct0>().2 = hRightBtn;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@32587
    var updateHorizontalBtn = (_: other) -> {
      // set_disabled@13418
      // set_disabled@13418
      // set_disabled@13418
      switch (reg0.3.hAlign) {
        default:
          // set_disabled@13418
        case 1:
          // set_disabled@13418
        case 2:
          // set_disabled@13418
      }
    };
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = updateHorizontalBtn;
    // closure : <none>@32588
    hLeftBtn.onClick = (_: other) -> {
      reg0.0.hAlign = 0;
      reg0.1();
      // updateInstance@32576
      reg0.0.updateInstance("hAlign");
    };
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = updateHorizontalBtn;
    // closure : <none>@32589
    hCenterBtn.onClick = (_: other) -> {
      reg0.0.hAlign = 1;
      reg0.1();
      // updateInstance@32576
      reg0.0.updateInstance("hAlign");
    };
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = updateHorizontalBtn;
    // closure : <none>@32590
    hRightBtn.onClick = (_: other) -> {
      reg0.0.hAlign = 2;
      reg0.1();
      // updateInstance@32576
      reg0.0.updateInstance("hAlign");
    };
    // closure capture
    <construct0>().0 = vTopBtn;
    // closure capture
    <construct0>().1 = vCenterBtn;
    // closure capture
    <construct0>().2 = vBottomBtn;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@32591
    vTopBtn.onClick = (_: other) -> {
      reg0.3.vAlign = 0;
      // set_disabled@13418
      // set_disabled@13418
      // set_disabled@13418
      switch (reg0.3.vAlign) {
        default:
          // set_disabled@13418
        case 1:
          // set_disabled@13418
        case 2:
          // set_disabled@13418
      }
      // updateInstance@32576
      reg0.3.updateInstance("vAlign");
    };
    // closure capture
    <construct0>().0 = vTopBtn;
    // closure capture
    <construct0>().1 = vCenterBtn;
    // closure capture
    <construct0>().2 = vBottomBtn;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@32592
    vCenterBtn.onClick = (_: other) -> {
      reg0.3.vAlign = 1;
      // set_disabled@13418
      // set_disabled@13418
      // set_disabled@13418
      switch (reg0.3.vAlign) {
        default:
          // set_disabled@13418
        case 1:
          // set_disabled@13418
        case 2:
          // set_disabled@13418
      }
      // updateInstance@32576
      reg0.3.updateInstance("vAlign");
    };
    // closure capture
    <construct0>().0 = vTopBtn;
    // closure capture
    <construct0>().1 = vCenterBtn;
    // closure capture
    <construct0>().2 = vBottomBtn;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@32593
    vBottomBtn.onClick = (_: other) -> {
      reg0.3.vAlign = 2;
      // set_disabled@13418
      // set_disabled@13418
      // set_disabled@13418
      switch (reg0.3.vAlign) {
        default:
          // set_disabled@13418
        case 1:
          // set_disabled@13418
        case 2:
          // set_disabled@13418
      }
      // updateInstance@32576
      reg0.3.updateInstance("vAlign");
    };
    updateHorizontalBtn();
    // set_disabled@13418
    // set_disabled@13418
    // set_disabled@13418
    switch (this.vAlign) {
      default:
        // set_disabled@13418
      case 1:
        // set_disabled@13418
      case 2:
        // set_disabled@13418
    }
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
    // __makeInternal@6459
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6471
    this.copyFromDynamic(obj);
    if (obj["width"] != null) {
    }
    this.width = 0;
    if (obj["height"] != null) {
    }
    this.height = 0;
    if (obj["vAlign"] != null) {
    }
    this.vAlign = 0;
    if (obj["hAlign"] != null) {
    }
    this.hAlign = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
    obj = obj;
    this.width = obj.width;
    this.height = obj.height;
    this.vAlign = obj.vAlign;
    this.hAlign = obj.hAlign;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    if (this.width != 0) {
      obj["width"] = this.width;
    }
    if (this.height != 0) {
      obj["height"] = this.height;
    }
    if (this.vAlign != 0) {
      obj["vAlign"] = this.vAlign;
    }
    if (this.hAlign != 0) {
      obj["hAlign"] = this.hAlign;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6474
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.height = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l2d.Flow): Int {
  return reg0.height;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.width = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Flow): Int {
  return reg0.width;
}

static function <none>(_: other) {
  // set_disabled@13418
  // set_disabled@13418
  // set_disabled@13418
  switch (reg0.3.hAlign) {
    default:
      // set_disabled@13418
    case 1:
      // set_disabled@13418
    case 2:
      // set_disabled@13418
  }
}

static function <none>(_: other) {
  reg0.0.hAlign = 0;
  reg0.1();
  // updateInstance@32576
  reg0.0.updateInstance("hAlign");
}

static function <none>(_: other) {
  reg0.0.hAlign = 1;
  reg0.1();
  // updateInstance@32576
  reg0.0.updateInstance("hAlign");
}

static function <none>(_: other) {
  reg0.0.hAlign = 2;
  reg0.1();
  // updateInstance@32576
  reg0.0.updateInstance("hAlign");
}

static function <none>(_: other) {
  reg0.3.vAlign = 0;
  // set_disabled@13418
  // set_disabled@13418
  // set_disabled@13418
  switch (reg0.3.vAlign) {
    default:
      // set_disabled@13418
    case 1:
      // set_disabled@13418
    case 2:
      // set_disabled@13418
  }
  // updateInstance@32576
  reg0.3.updateInstance("vAlign");
}

static function <none>(_: other) {
  reg0.3.vAlign = 1;
  // set_disabled@13418
  // set_disabled@13418
  // set_disabled@13418
  switch (reg0.3.vAlign) {
    default:
      // set_disabled@13418
    case 1:
      // set_disabled@13418
    case 2:
      // set_disabled@13418
  }
  // updateInstance@32576
  reg0.3.updateInstance("vAlign");
}

static function <none>(_: other) {
  reg0.3.vAlign = 2;
  // set_disabled@13418
  // set_disabled@13418
  // set_disabled@13418
  switch (reg0.3.vAlign) {
    default:
      // set_disabled@13418
    case 1:
      // set_disabled@13418
    case 2:
      // set_disabled@13418
  }
  // updateInstance@32576
  reg0.3.updateInstance("vAlign");
}

