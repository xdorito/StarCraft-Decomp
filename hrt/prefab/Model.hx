// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$Model extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.randomStart = false;
    this.retargetAnim = false;
    this.lockAnimation = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Model.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "animation", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "lockAnimation", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "retargetAnim", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "randomStart", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "retargetIgnore", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 22)[15] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 22)[16] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 22)[21] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Model.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.$Model.serializablePropsFields;
  }
}

class hrt.prefab.Model extends hrt.prefab.Object3D {
  var animation: <none>;
  var lockAnimation: Bool;
  var retargetAnim: Bool;
  var randomStart: Bool;
  var retargetIgnore: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.Model, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.randomStart = false;
    this.retargetAnim = false;
    this.lockAnimation = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Model.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "animation", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "lockAnimation", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "retargetAnim", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "randomStart", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "retargetIgnore", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 22)[15] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 22)[16] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 22)[21] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Model.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.$Model.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function getPreloadFiles(): hl.types.ArrayObj {
    // getPreloadFiles@4801
    var files = this.getPreloadFiles();
    if (this.animation != null) {
      if (this.animation != this.source) {
        // push@64
      }
    }
    return files;
  }

  function save(): Dynamic {
    if (this.retargetIgnore == "") {
      this.retargetIgnore = null;
    }
    // save@4811
    return this.save();
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    if (this.source == null) {
      // makeObject@4863
      return this.makeObject(parent3d);
    }
    try {
      // loadModel@4828
      var obj = this.shared.loadModel(this.source, null);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      var e = caught([missing expr]).__exceptionMessage();
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Could not load model " + this.source + " needed in " + this.shared.currentPath + " 

 " + string(e))
    }
    throw [missing expr]
    if (obj.defaultTransform != null) {
      if (this._children != null) {
      }
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      }
    }
    if (false) {
      obj.name = "root";
      var root = new h3d.scene.Object@653(null);
      // addChild@3909
      root.addChild(obj);
      obj = root;
    }
    if (this.retargetAnim) {
      // applyRetarget@27968
      this.applyRetarget(obj);
    }
    // addChild@3909
    parent3d.addChild(obj);
    if (this.animation != null) {
      // loadAnimation@4829
      var a = this.shared.loadAnimation(this.animation);
      if (a == null) {
        // __add__@21
        // thrown@23
        throw thrown("Missing animation file " + this.animation)
      }
      if (this.randomStart) {
        obj.currentAnimation.frameCount(random() * obj.currentAnimation.frameCount);
      }
    }
    if (obj.currentAnimation != null) {
      // getObjects@4378
      while (obj.currentAnimation.getObjects().length > 0) {
        if (obj.currentAnimation.getObjects().length <= 0) {
          var o = null;
        }
        o = obj.currentAnimation.getObjects().array[0];
        0++;
        if (o != null) {
        }
        if (null == obj) {
          o.objectName = this.name;
        }
      }
    }
    obj.name = this.name;
    return obj;
  }

  function applyRetarget(_: h3d.scene.Object) {
    if (!this.retargetAnim) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var ignorePrefix = <none>(alloc_array([missing expr], 0));
    var ignoreNames = new haxe.ds.StringMap@137();
    if (this.retargetIgnore != null) {
      // split@7
      while (this.retargetIgnore.split(",").length > 0) {
        if (this.retargetIgnore.split(",").length <= 0) {
          var i = null;
        }
        i = this.retargetIgnore.split(",").array[0];
        0++;
        // charCodeAt@3
        if (i.charCodeAt(i.length - 1) != null) {
          if (i.charCodeAt(i.length - 1) == 42) {
            // substr@8
            // push@64
          }
        }
        // set@533
        ignoreNames.set(i, true);
      }
    }
    // getMeshes@3905
    while (obj.getMeshes(null).length > 0) {
      if (obj.getMeshes(null).length <= 0) {
        var o = null;
      }
      o = obj.getMeshes(null).array[0];
      0++;
      // check@14
      if (h3d.scene.$Skin.check(o)) {
        var sk = o;
      }
      sk = null;
      if (sk == null) {
        continue;
      }
      // getSkinData@4429
      while (sk.getSkinData().allJoints.length > 0) {
        if (sk.getSkinData().allJoints.length <= 0) {
          var j = null;
        }
        j = sk.getSkinData().allJoints.array[0];
        0++;
        // get@532
        var ignored = ignoreNames.get(j.name);
        if (ignored) {
          continue;
        }
        while (ignorePrefix.length > 0) {
          if (ignorePrefix.length <= 0) {
            i = null;
          }
          i = ignorePrefix.array[0];
          0++;
          // startsWith@15800
          if (startsWith(j.name, i)) {
            ignored = true;
            break;
          }
        }
        if (!ignored) {
          j.retargetAnim = true;
        }
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    reg2.edit2(ctx);
    // alloc_array@333
    // <none>@334
    var anims = <none>(alloc_array([missing expr], 0));
    // listModelAnimations@13396
    while (ctx.listModelAnimations(this.source).length > 0) {
      if (ctx.listModelAnimations(this.source).length <= 0) {
        var anim = null;
      }
      anim = ctx.listModelAnimations(this.source).array[0];
      0++;
      new dynobj@10325()["value"] = anim;
      // animName@13382
      new dynobj@10325()["label"] = ctx.animName(anim);
      // push@64
    }
    var txt = "For model -> prefab conversion and Change all, switch back to the old inspector. These feature will be reworked in hide hl";
    var element = new hide.kit.Category@16470(ctx.root, null, "Animation");
    element = new hide.kit.Text@24889(element, "#Text:0", txt);
    element = new hide.kit.File@16481(element, "source");
    // set_label@24711
    element.type = "model";
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31759
    element.onValueChange = (_: other, _: Bool) -> {
      _.1.animation = null;
      // rebuildPrefab@13384
      _.0.rebuildPrefab(_.1);
      // rebuildInspector@13383
      _.0.rebuildInspector();
    };
    element.fieldName = "source";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31760
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      // set_source@4761
    };
    // closure : <none>@31761
    element.getFieldValue = this.<none>;
    element = new hide.kit.Select@16446(element, "animation", anims);
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31762
    element.onValueChange = (_: other, _: Bool) -> {
      // rebuildPrefab@13384
      _.0.rebuildPrefab(_.1);
    };
    if (anims.length == 0) {
    }
    // set_disabled@13418
    // set_label@24711
    element.fieldName = "animation";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31763
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.animation = temp.1.get_value();
    };
    // closure : <none>@31764
    element.getFieldValue = this.<none>;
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
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    this.animation = obj["animation"];
    if (obj["lockAnimation"] != null) {
    }
    if (obj["lockAnimation"]) {
    }
    this.lockAnimation = false;
    if (obj["retargetAnim"] != null) {
    }
    if (obj["retargetAnim"]) {
    }
    this.retargetAnim = false;
    if (obj["randomStart"] != null) {
    }
    if (obj["randomStart"]) {
    }
    this.randomStart = false;
    this.retargetIgnore = obj["retargetIgnore"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.animation = obj.animation;
    this.lockAnimation = obj.lockAnimation;
    this.retargetAnim = obj.retargetAnim;
    this.randomStart = obj.randomStart;
    this.retargetIgnore = obj.retargetIgnore;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.animation != null) {
      obj["animation"] = this.animation;
    }
    if (this.lockAnimation != false) {
      obj["lockAnimation"] = this.lockAnimation;
    }
    if (this.retargetAnim != false) {
      obj["retargetAnim"] = this.retargetAnim;
    }
    if (this.randomStart != false) {
      obj["randomStart"] = this.randomStart;
    }
    if (this.retargetIgnore != null) {
      obj["retargetIgnore"] = this.retargetIgnore;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(_: other, _: Bool) {
  _.1.animation = null;
  // rebuildPrefab@13384
  _.0.rebuildPrefab(_.1);
  // rebuildInspector@13383
  _.0.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  // set_source@4761
}

static function <none>(_: hrt.prefab.Model): <none> {
  return reg0.source;
}

static function <none>(_: other, _: Bool) {
  // rebuildPrefab@13384
  _.0.rebuildPrefab(_.1);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.animation = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Model): <none> {
  return reg0.animation;
}

