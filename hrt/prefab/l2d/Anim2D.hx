// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.Anim2D extends hrt.prefab.Object2D {
  var src: <none>;
  var widthFrame: Int;
  var heightFrame: Int;
  var fpsAnimation: Int;
  var nbFrames: Int;
  var delayStart: Float;
  var loop: Bool;
  var tex: h3d.mat.Texture;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Anim2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "src", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "widthFrame", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "heightFrame", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "fpsAnimation", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[4] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "nbFrames", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "delayStart", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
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
      hrt.prefab.l2d.$Anim2D.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return hrt.prefab.l2d.$Anim2D.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l2d.Anim2D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.loop = false;
    this.delayStart = 0;
    this.nbFrames = 30;
    this.fpsAnimation = 30;
    this.heightFrame = 10;
    this.widthFrame = 10;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    var h2dAnim = this.local2d;
    if (propName != null) {
      if (propName != "src") {
        if (propName != "widthFrame") {
          if (propName != "heightFrame") {
          }
        }
      }
    }
    if (propName == "nbFrames") {
      if (this.tex != null) {
        this.tex = null;
      }
      if (this.src != null) {
        this.tex = this.shared.root2d(this.src, null);
        // fromTexture@8488
        var t = fromTexture(this.tex);
        // alloc_array@333
        // <none>@334
        var tiles = <none>(alloc_array([missing expr], 0));
        var nbFrameRow = t.width / this.widthFrame;
        while (t.height / this.heightFrame > 0) {
          var y = 0;
          y++;
          while (nbFrameRow > 0) {
            var x = 0;
            x++;
            if (y * reg24 + x <= this.nbFrames) {
              // sub@8464
              // push@64
            }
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
    var element = new hide.kit.Category@16470(ctx.root, null, "Frames");
    element = new hide.kit.File@16481(element, "src");
    // set_label@24711
    element.type = "texture";
    element.fieldName = "src";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32541
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.src = temp.0.get_value();
    };
    // closure : <none>@32542
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "widthFrame", 0, 100);
    element = new hide.kit.Range@16892("Width Frame");
    element.int = true;
    element.fieldName = "widthFrame";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32543
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.widthFrame = temp.1.get_value();
    };
    // closure : <none>@32544
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightFrame", 0, 100);
    element = new hide.kit.Range@16892("Height Frame");
    element.int = true;
    element.fieldName = "heightFrame";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32545
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightFrame = temp.1.get_value();
    };
    // closure : <none>@32546
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fpsAnimation", 0, 60);
    element = new hide.kit.Range@16892("FPS");
    element.int = true;
    element.fieldName = "fpsAnimation";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32547
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fpsAnimation = temp.1.get_value();
    };
    // closure : <none>@32548
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "nbFrames", 0, 120);
    element = new hide.kit.Range@16892("Nb Frames");
    element.int = true;
    element.fieldName = "nbFrames";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32549
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.nbFrames = temp.1.get_value();
    };
    // closure : <none>@32550
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "delayStart", 0, 10);
    element = new hide.kit.Range@16892("Delay Start");
    element.fieldName = "delayStart";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32551
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.delayStart = temp.1.get_value();
    };
    // closure : <none>@32552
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
    // closure : <none>@32553
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.loop = temp.1.get_value();
    };
    // closure : <none>@32554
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
    if (obj["widthFrame"] != null) {
    }
    this.widthFrame = 10;
    if (obj["heightFrame"] != null) {
    }
    this.heightFrame = 10;
    if (obj["fpsAnimation"] != null) {
    }
    this.fpsAnimation = 30;
    if (obj["nbFrames"] != null) {
    }
    this.nbFrames = 30;
    if (obj["delayStart"] != null) {
    }
    this.delayStart = 0;
    if (obj["loop"] != null) {
    }
    if (obj["loop"]) {
    }
    this.loop = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
    obj = obj;
    this.src = obj.src;
    this.widthFrame = obj.widthFrame;
    this.heightFrame = obj.heightFrame;
    this.fpsAnimation = obj.fpsAnimation;
    this.nbFrames = obj.nbFrames;
    this.delayStart = obj.delayStart;
    this.loop = obj.loop;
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
    if (this.widthFrame != 10) {
      obj["widthFrame"] = this.widthFrame;
    }
    if (this.heightFrame != 10) {
      obj["heightFrame"] = this.heightFrame;
    }
    if (this.fpsAnimation != 30) {
      obj["fpsAnimation"] = this.fpsAnimation;
    }
    if (this.nbFrames != 30) {
      obj["nbFrames"] = this.nbFrames;
    }
    if (this.delayStart != 0) {
      obj["delayStart"] = this.delayStart;
    }
    if (this.loop != false) {
      obj["loop"] = this.loop;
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

static function <none>(_: hrt.prefab.l2d.Anim2D): <none> {
  return reg0.src;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.widthFrame = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Anim2D): Int {
  return reg0.widthFrame;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightFrame = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Anim2D): Int {
  return reg0.heightFrame;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fpsAnimation = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Anim2D): Int {
  return reg0.fpsAnimation;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.nbFrames = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Anim2D): Int {
  return reg0.nbFrames;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.delayStart = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Anim2D): Float {
  return reg0.delayStart;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.loop = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l2d.Anim2D): Bool {
  return reg0.loop;
}

