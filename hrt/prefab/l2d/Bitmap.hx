// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.$Bitmap extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.dy = 0;
    this.dx = 0;
    this.color = 16777215;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  dynamic function getCenterRatio(dy: Float): hl.types.ArrayBytes_Float {
    // alloc_bytes@14396
    alloc_bytes(16)[0 << 3] = 0.5 + dx;
    0++;
    alloc_bytes(16)[0 << 3] = 0.5 + dy;
    0++;
    // allocF64@57
    return allocF64(alloc_bytes(16), 2);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Bitmap.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "src", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dx", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dy", type: [unknown enum variant]};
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
      hrt.prefab.l2d.$Bitmap.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l2d.$Bitmap.serializablePropsFields;
  }
}

class hrt.prefab.l2d.Bitmap extends hrt.prefab.Object2D {
  var color: Int;
  var src: <none>;
  var dx: Float;
  var dy: Float;
  var tex: h3d.mat.Texture;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l2d.Bitmap, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.dy = 0;
    this.dx = 0;
    this.color = 16777215;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  static function getCenterRatio(dx: Float, dy: Float): hl.types.ArrayBytes_Float {
    // alloc_bytes@14396
    alloc_bytes(16)[0 << 3] = 0.5 + dx;
    0++;
    alloc_bytes(16)[0 << 3] = 0.5 + dy;
    0++;
    // allocF64@57
    return allocF64(alloc_bytes(16), 2);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Bitmap.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "src", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dx", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dy", type: [unknown enum variant]};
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
      hrt.prefab.l2d.$Bitmap.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l2d.$Bitmap.serializablePropsFields;
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    var bmp = this.local2d;
    // set_visible@3102
    if (propName != null) {
    }
    if (propName == "src") {
      if (this.tex != null) {
        this.tex = null;
      }
      if (this.src != null) {
        this.tex = this.shared.root2d(this.src, null);
        if (this.tex != null) {
          // fromTexture@8488
          // set_tile@10266
        }
      }
      if (bmp.tile == null) {
        // fromColor@8485
        // set_tile@10266
      }
    }
    if ([missing expr].length <= 0) {
    }
    if ([missing expr].length <= 1) {
    }
    if ([missing expr].bytes[1 << 3] == null) {
    }
    if ([missing expr].bytes[0 << 3] == null) {
    }
  }

  function makeObject(_: h2d.Object): h2d.Object {
    var bmp = new h2d.Bitmap@1107(null, parent2d);
    bmp.smooth = true;
    return bmp;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6468
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Parameters");
    element = new hide.kit.Color@16489(element, "color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32565
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.color = temp.0.get_value();
    };
    // closure : <none>@32566
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "src");
    // set_label@24711
    element.type = "texture";
    element.fieldName = "src";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32567
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.src = temp.1.get_value();
    };
    // closure : <none>@32568
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "dx", -0.5, 0.5);
    element = new hide.kit.Range@16892("Bg Pivot DX");
    element.fieldName = "dx";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32569
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dx = temp.1.get_value();
    };
    // closure : <none>@32570
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "dy", -0.5, 0.5);
    element = new hide.kit.Range@16892("Bg Pivot DY");
    element.fieldName = "dy";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32571
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dy = temp.1.get_value();
    };
    // closure : <none>@32572
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
  }

  function makeInteractive(): other {
    if (this.local2d == null) {
      if (null == null) {
      } else {
        if (null. == null) {
          null. = null;
        }
      }
      return null;
    }
    var bmp = this.local2d;
    var int = new h2d.Interactive@1075(bmp.tile.width, bmp.tile.height, null, null);
    if (int == null) {
    } else {
      if (int. == null) {
      }
    }
    return int;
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
    if (obj["color"] != null) {
    }
    this.color = 16777215;
    this.src = obj["src"];
    if (obj["dx"] != null) {
    }
    this.dx = 0;
    if (obj["dy"] != null) {
    }
    this.dy = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
    obj = obj;
    this.color = obj.color;
    this.src = obj.src;
    this.dx = obj.dx;
    this.dy = obj.dy;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    if (this.color != 16777215) {
      obj["color"] = this.color;
    }
    if (this.src != null) {
      obj["src"] = this.src;
    }
    if (this.dx != 0) {
      obj["dx"] = this.dx;
    }
    if (this.dy != 0) {
      obj["dy"] = this.dy;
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
  temp.1.color = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l2d.Bitmap): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.src = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Bitmap): <none> {
  return reg0.src;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dx = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Bitmap): Float {
  return reg0.dx;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dy = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Bitmap): Float {
  return reg0.dy;
}

