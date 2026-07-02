// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.Gradient extends hrt.prefab.Object2D {
  var gradient: other;
  var dx: Float;
  var dy: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Gradient.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "gradient", type: null};
      alloc_array([missing expr], 17)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dx", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dy", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Gradient.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.l2d.$Gradient.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l2d.Gradient, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.gradient = getDefaultGradientData();
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  function makeObject(_: h2d.Object): h2d.Object {
    var bmp = new h2d.Bitmap@1107(null, parent2d);
    bmp.smooth = true;
    return bmp;
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    var bmp = this.local2d;
    // set_visible@3102
    if (bmp.tile == null) {
      // textureFromData@25716
      // fromTexture@8488
      // set_tile@10266
      // setSize@8470
      bmp.tile.setSize(64, 64);
    } else {
      // textureFromData@25716
      // setTexture@8462
      bmp.tile.setTexture(textureFromData(this.gradient, null));
    }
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
    // edit2@6468
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Parameters");
    element = new hide.kit.Gradient@24886(element, "gradient");
    // set_label@24711
    element.fieldName = "gradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32605
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.gradient = temp.0.get_value();
    };
    // closure : <none>@32606
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "dx", -0.5, 0.5);
    element = new hide.kit.Range@16892("Bg Pivot DX");
    element.fieldName = "dx";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32607
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dx = temp.1.get_value();
    };
    // closure : <none>@32608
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
    // closure : <none>@32609
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dy = temp.1.get_value();
    };
    // closure : <none>@32610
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
    if (obj["gradient"] != null) {
      if (obj["gradient"]["colorMode"] != null) {
      }
      if (obj["gradient"]["interpolation"] != null) {
      }
      if (obj["gradient"]["isVertical"] != null) {
      }
      if (obj["gradient"]["resolution"] != null) {
      }
      if (obj["gradient"]["stops"] == null) {
      } else {
        var _a = obj["gradient"]["stops"];
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
    }
    this.gradient = getDefaultGradientData();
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
    this.gradient = obj.gradient;
    this.dx = obj.dx;
    this.dy = obj.dy;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    if (this.gradient != getDefaultGradientData()) {
      if (this.gradient != null) {
        if (this.gradient.stops == null) {
          // alloc_array@333
          // <none>@334
        } else {
          var _a = this.gradient.stops;
          // alloc_array@333
          // <none>@334
          var target = <none>(alloc_array([missing expr], 0));
          // get_length@552
          // resize@83
          target.resize(_a.get_length());
          while (_a.get_length() > 0) {
            // get_length@552
            var _elem = _a.array(0);
            var idx = 0;
            idx++;
            if (_elem != null) {
            }
            if (target.length <= idx) {
              // __expand@84
              target.__expand(idx);
            }
            target.array[idx] = null;
          }
        }
      }
      obj["gradient"] = null;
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
  temp.1.gradient = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l2d.Gradient): other {
  return reg0.gradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dx = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Gradient): Float {
  return reg0.dx;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dy = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Gradient): Float {
  return reg0.dy;
}

