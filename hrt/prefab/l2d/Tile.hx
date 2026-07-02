// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.Tile extends hrt.prefab.l2d.Bitmap {
  var size: Int;
  var posX: Int;
  var posY: Int;
  var sizeX: Int;
  var sizeY: Int;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Tile.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "posX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "posY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sizeX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sizeY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[5] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "src", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dx", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dy", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Tile.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.l2d.$Tile.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l2d.Tile, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.sizeY = 1;
    this.sizeX = 1;
    this.posY = 0;
    this.posX = 0;
    // __constructor__@23701
    __constructor__(this, parent, contextShared);
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.sizeY = 32;
    this.sizeX = 32;
  }

  function updateInstance(_: <none>) {
    // updateInstance@23690
    this.updateInstance(propName);
    var bmp = this.local2d;
    // fromTexture@8488
    // sub@8464
    // set_tile@10266
    // getCenterRatio@23699
    var cRatio = getCenterRatio(this.dx, this.dy);
    if (cRatio.length <= 0) {
    }
    if (cRatio.length <= 1) {
    }
    if (cRatio.bytes[1 << 3] == null) {
    }
    if (cRatio.bytes[0 << 3] == null) {
    }
    bmp.tile.dx = -0.5 * bmp.tile.width;
    bmp.tile.dy = -0.5 * bmp.tile.height;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@23692
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Tile");
    element = new hide.kit.Slider@16839(element, "size");
    // set_label@24711
    element.int = true;
    element.fieldName = "size";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32735
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.size = temp.0.get_value();
    };
    // closure : <none>@32736
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Position");
    element.label = "Position";
    element = new hide.kit.Slider@16839(element, "posX");
    // set_label@24711
    element.int = true;
    element.fieldName = "posX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32737
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.posX = temp.1.get_value();
    };
    // closure : <none>@32738
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "posY");
    // set_label@24711
    element.int = true;
    element.fieldName = "posY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32739
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.posY = temp.1.get_value();
    };
    // closure : <none>@32740
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.SliderGroup@16847(element, "Size");
    element.label = "Size";
    element = new hide.kit.Slider@16839(element, "sizeX");
    // set_label@24711
    element.int = true;
    element.fieldName = "sizeX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32741
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sizeX = temp.1.get_value();
    };
    // closure : <none>@32742
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "sizeY");
    // set_label@24711
    element.int = true;
    element.fieldName = "sizeY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32743
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sizeY = temp.1.get_value();
    };
    // closure : <none>@32744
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
    if (this.shared.root2d == null) {
      this.shared.current2d = new h2d.Object@425(null);
      this.shared.root2d = new h2d.Object@425(null);
    }
    // __makeInternal@6459
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@23695
    this.copyFromDynamic(obj);
    if (obj["size"] != null) {
    }
    this.size = 0;
    if (obj["posX"] != null) {
    }
    this.posX = 0;
    if (obj["posY"] != null) {
    }
    this.posY = 0;
    if (obj["sizeX"] != null) {
    }
    this.sizeX = 1;
    if (obj["sizeY"] != null) {
    }
    this.sizeY = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@23696
    this.copyFromOther(obj);
    obj = obj;
    this.size = obj.size;
    this.posX = obj.posX;
    this.posY = obj.posY;
    this.sizeX = obj.sizeX;
    this.sizeY = obj.sizeY;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@23697
    obj = this.copyToDynamic(obj);
    if (this.size != 0) {
      obj["size"] = this.size;
    }
    if (this.posX != 0) {
      obj["posX"] = this.posX;
    }
    if (this.posY != 0) {
      obj["posY"] = this.posY;
    }
    if (this.sizeX != 1) {
      obj["sizeX"] = this.sizeX;
    }
    if (this.sizeY != 1) {
      obj["sizeY"] = this.sizeY;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@23698
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.size = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l2d.Tile): Int {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.posX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Tile): Int {
  return reg0.posX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.posY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Tile): Int {
  return reg0.posY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sizeX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Tile): Int {
  return reg0.sizeX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sizeY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Tile): Int {
  return reg0.sizeY;
}

