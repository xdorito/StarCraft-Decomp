// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.$Atlas extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.forcePivotCenter = false;
    this.loop = false;
    this.delayStart = 0;
    this.fpsAnimation = 30;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Atlas.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "src", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "fpsAnimation", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "delayStart", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "forcePivotCenter", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 19)[12] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 19)[13] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 19)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Atlas.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.l2d.$Atlas.serializablePropsFields;
  }
}

class hrt.prefab.l2d.Atlas extends hrt.prefab.Object2D {
  var src: <none>;
  var fpsAnimation: Int;
  var delayStart: Float;
  var loop: Bool;
  var forcePivotCenter: Bool;
  var atlas: hxd.res.Atlas;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l2d.Atlas, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.forcePivotCenter = false;
    this.loop = false;
    this.delayStart = 0;
    this.fpsAnimation = 30;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Atlas.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "src", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "fpsAnimation", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "delayStart", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "forcePivotCenter", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 19)[12] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 19)[13] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 19)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Atlas.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.l2d.$Atlas.serializablePropsFields;
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    var h2dAnim = this.local2d;
    h2dAnim.smooth = true;
    if (propName != null) {
      if (propName != "src") {
      }
    }
    if (propName == "forcePivotCenter") {
      if (this.src != null) {
        // load@11797
        // to@11792
        this.atlas = hxd.res.$Loader.currentInstance.load(this.src).to(hxd.res.$Atlas);
        // getAnim@23723
        var tiles = this.atlas.getAnim(null, null, null);
        if (this.forcePivotCenter) {
          while (tiles.length > 0) {
            if (tiles.length <= 0) {
              var t = null;
            }
            t = tiles.array[0];
            0++;
            if (0.5 == null) {
            }
            if (0.5 == null) {
            }
            t.dx = -0.5 * t.width;
            t.dy = -0.5 * t.height;
          }
        }
        // play@23715
        h2dAnim.play(tiles, null);
      } else {
        // alloc_array@333
        // <none>@334
        // play@23715
        h2dAnim.play(<none>(alloc_array([missing expr], 0)), null);
      }
    }
    if (propName != null) {
    }
    if (propName == "fpsAnimation") {
      h2dAnim.speed = this.fpsAnimation;
    }
    if (propName != null) {
    }
    if (propName == "loop") {
      h2dAnim.loop = this.loop;
    }
    h2dAnim.pause = !this.loop;
    h2dAnim.blendMode = this.blendMode;
  }

  function makeObject(_: h2d.Object): h2d.Object {
    var h2dAnim = new h2d.Anim@15498([missing expr], this.fpsAnimation, parent2d);
    return h2dAnim;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6468
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Parameters");
    element = new hide.kit.File@16481(element, "src");
    // set_label@24711
    element.type = "atlas";
    element.fieldName = "src";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32555
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.src = temp.0.get_value();
    };
    // closure : <none>@32556
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "fpsAnimation", 0, 60);
    element = new hide.kit.Range@16892("FPS");
    element.int = true;
    element.fieldName = "fpsAnimation";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32557
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fpsAnimation = temp.1.get_value();
    };
    // closure : <none>@32558
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "delayStart", 0, 5);
    element = new hide.kit.Range@16892("Delay Start");
    element.fieldName = "delayStart";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32559
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.delayStart = temp.1.get_value();
    };
    // closure : <none>@32560
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "loop");
    // set_label@24711
    element.fieldName = "loop";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32561
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.loop = temp.1.get_value();
    };
    // closure : <none>@32562
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "forcePivotCenter");
    // set_label@24711
    element.fieldName = "forcePivotCenter";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32563
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.forcePivotCenter = temp.1.get_value();
    };
    // closure : <none>@32564
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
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
    var h2dAnim = this.local2d;
    // getFrame@23720
    var frame = h2dAnim.getFrame();
    if (frame == null) {
      if (null == null) {
      } else {
        if (null. == null) {
          null. = null;
        }
      }
      return null;
    }
    var int = new h2d.Interactive@1075(frame.width, frame.height, null, null);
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
    this.src = obj["src"];
    if (obj["fpsAnimation"] != null) {
    }
    this.fpsAnimation = 30;
    if (obj["delayStart"] != null) {
    }
    this.delayStart = 0;
    if (obj["loop"] != null) {
    }
    if (obj["loop"]) {
    }
    this.loop = false;
    if (obj["forcePivotCenter"] != null) {
    }
    if (obj["forcePivotCenter"]) {
    }
    this.forcePivotCenter = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
    obj = obj;
    this.src = obj.src;
    this.fpsAnimation = obj.fpsAnimation;
    this.delayStart = obj.delayStart;
    this.loop = obj.loop;
    this.forcePivotCenter = obj.forcePivotCenter;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    if (this.src != null) {
      obj["src"] = this.src;
    }
    if (this.fpsAnimation != 30) {
      obj["fpsAnimation"] = this.fpsAnimation;
    }
    if (this.delayStart != 0) {
      obj["delayStart"] = this.delayStart;
    }
    if (this.loop != false) {
      obj["loop"] = this.loop;
    }
    if (this.forcePivotCenter != false) {
      obj["forcePivotCenter"] = this.forcePivotCenter;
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
  temp.1.src = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l2d.Atlas): <none> {
  return reg0.src;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fpsAnimation = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Atlas): Int {
  return reg0.fpsAnimation;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.delayStart = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Atlas): Float {
  return reg0.delayStart;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.loop = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Atlas): Bool {
  return reg0.loop;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.forcePivotCenter = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Atlas): Bool {
  return reg0.forcePivotCenter;
}

