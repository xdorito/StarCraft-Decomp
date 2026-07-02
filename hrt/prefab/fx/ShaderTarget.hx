// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$ShaderTarget extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.priority = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function updateShaderTargets() {
    // alloc_array@333
    // <none>@334
    var sts = <none>(alloc_array([missing expr], 0));
    while (o.children.length > 0) {
      var idx = 0;
      idx++;
      if (o.children.length <= idx) {
      }
      // isOfType@387
      if (!isOfType(o.children.array[idx], hrt.prefab.fx.$ShaderTargetObj)) {
        continue;
      }
      if (o.children.length <= idx) {
      }
      // push@64
    }
    var actives = new haxe.ds.StringMap@137();
    while (sts.length > 0) {
      if (sts.length <= 0) {
        var st = null;
      }
      st = sts.array[0];
      0++;
      if (st.tag == null) {
        // isApplied@6406
        if (!st.isApplied()) {
          // applyShaders@6404
          st.applyShaders();
        }
        continue;
      }
      // get@532
      var arr = actives.get(st.tag);
      if (arr == null) {
        // alloc_array@333
        // <none>@334
        arr = <none>(alloc_array([missing expr], 0));
        // set@533
        actives.set(st.tag, arr);
      }
      idx = 0;
      while (arr.length > idx) {
        if (arr.length <= idx) {
        }
        if (arr.array[idx].priority <= st.priority) {
          break;
        }
        idx++;
      }
      // insert@72
      arr.insert(idx, st);
    }
    // keys@536
    var k = actives.keys();
    while (k.hasNext()) {
      k = k.next();
      // get@532
      arr = actives.get(k);
      while (arr.length > 0) {
        idx = 0;
        idx++;
        if (idx == 0) {
          if (arr.length <= idx) {
          }
          // isApplied@6406
          if (!arr.array[idx].isApplied()) {
            if (arr.length <= idx) {
            }
            // applyShaders@6404
            arr.array[idx].applyShaders();
          }
          continue;
        }
        if (arr.length <= idx) {
        }
        // isApplied@6406
        if (arr.array[idx].isApplied()) {
          if (arr.length <= idx) {
          }
          // removeShaders@6405
          arr.array[idx].removeShaders();
        }
      }
    }
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$ShaderTarget.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "tag", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "priority", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.fx.$ShaderTarget.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.fx.$ShaderTarget.serializablePropsFields;
  }
}

class hrt.prefab.fx.$ShaderTargetObj extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.guard = 0;
    this.priority = 1;
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class hrt.prefab.fx.ShaderTarget extends hrt.prefab.Object3D {
  var tag: <none>;
  var priority: Int;
  var target: h3d.scene.Object;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.ShaderTarget, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.priority = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function updateShaderTargets(o: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    var sts = <none>(alloc_array([missing expr], 0));
    while (o.children.length > 0) {
      var idx = 0;
      idx++;
      if (o.children.length <= idx) {
      }
      // isOfType@387
      if (!isOfType(o.children.array[idx], hrt.prefab.fx.$ShaderTargetObj)) {
        continue;
      }
      if (o.children.length <= idx) {
      }
      // push@64
    }
    var actives = new haxe.ds.StringMap@137();
    while (sts.length > 0) {
      if (sts.length <= 0) {
        var st = null;
      }
      st = sts.array[0];
      0++;
      if (st.tag == null) {
        // isApplied@6406
        if (!st.isApplied()) {
          // applyShaders@6404
          st.applyShaders();
        }
        continue;
      }
      // get@532
      var arr = actives.get(st.tag);
      if (arr == null) {
        // alloc_array@333
        // <none>@334
        arr = <none>(alloc_array([missing expr], 0));
        // set@533
        actives.set(st.tag, arr);
      }
      idx = 0;
      while (arr.length > idx) {
        if (arr.length <= idx) {
        }
        if (arr.array[idx].priority <= st.priority) {
          break;
        }
        idx++;
      }
      // insert@72
      arr.insert(idx, st);
    }
    // keys@536
    var k = actives.keys();
    while (k.hasNext()) {
      k = k.next();
      // get@532
      arr = actives.get(k);
      while (arr.length > 0) {
        idx = 0;
        idx++;
        if (idx == 0) {
          if (arr.length <= idx) {
          }
          // isApplied@6406
          if (!arr.array[idx].isApplied()) {
            if (arr.length <= idx) {
            }
            // applyShaders@6404
            arr.array[idx].applyShaders();
          }
          continue;
        }
        if (arr.length <= idx) {
        }
        // isApplied@6406
        if (arr.array[idx].isApplied()) {
          if (arr.length <= idx) {
          }
          // removeShaders@6405
          arr.array[idx].removeShaders();
        }
      }
    }
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$ShaderTarget.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "tag", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "priority", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.fx.$ShaderTarget.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.fx.$ShaderTarget.serializablePropsFields;
  }

  function __newInit(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, contextShared);
  }

  function makeShaderTargetObj(_: h3d.scene.Object): hrt.prefab.fx.ShaderTargetObj {
    return new hrt.prefab.fx.ShaderTargetObj@26189(target);
  }

  function applyShaderTarget(target: hrt.prefab.fx.FX, _: h3d.scene.Object) {
    if (target == null) {
      return;
    }
    // makeShaderTargetObj@6410
    var o = this.makeShaderTargetObj(target);
    o.priority = this.priority;
    o.tag = this.tag;
    o.shadersRoot = this;
    // apply@6403
    o.apply(fx);
    // updateShaderTargets@6420
    updateShaderTargets(target);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    // alloc_array@333
    // <none>@334
    var tags = <none>(alloc_array([missing expr], 0));
    var element = new hide.kit.Category@16470(ctx.root, null, "Shader Target");
    element = new hide.kit.Select@16446(element, "tag", [missing expr]);
    // set_label@24711
    element.fieldName = "tag";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32010
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.tag = temp.0.get_value();
    };
    // closure : <none>@32011
    element.getFieldValue = this.<none>;
    element = new hide.kit.Slider@16839(element, "priority");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.int = true;
    element.fieldName = "priority";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32012
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.priority = temp.1.get_value();
    };
    // closure : <none>@32013
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(data);
    this.editorOnly = false;
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(data);
    this.editorOnly = false;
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
    this.tag = obj["tag"];
    if (obj["priority"] != null) {
    }
    this.priority = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.tag = obj.tag;
    this.priority = obj.priority;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.tag != null) {
      obj["tag"] = this.tag;
    }
    if (this.priority != 1) {
      obj["priority"] = this.priority;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

class hrt.prefab.fx.ShaderTargetObj extends h3d.scene.Object {
  var tag: <none>;
  var priority: Int;
  var shadersRoot: hrt.prefab.fx.ShaderTarget;
  var guard: Int;

  static function __constructor__(parent: hrt.prefab.fx.ShaderTargetObj, _: h3d.scene.Object) {
    this.guard = 0;
    this.priority = 1;
    // __constructor__@3962
    __constructor__(this, parent);
  }

  function apply(_: hrt.prefab.fx.FX) {
    // closure : <none>@32008
    var reparentChildren = this.<none>;
    if (this.shadersRoot._children != null) {
    }
    // copy@78
    var children = hrt.prefab.$Prefab.NULL_CHILDREN.copy();
    if (children.length > 0) {
      // alloc_array@333
      // <none>@334
      this.shadersRoot._children = <none>(alloc_array([missing expr], 0));
      while (children.length > 0) {
        if (children.length <= 0) {
          var c = null;
        }
        c = children.array[0];
        0++;
        // isOfType@387
        if (isOfType(c, hrt.prefab.$Object3D)) {
          reparentChildren(c);
        }
      }
    }
    var fxAnim = fx.local3d;
    this.shadersRoot.local3d = this.parent;
    if (fxAnim == null) {
      return;
    }
    if (fxAnim.shaderTargets == null) {
      // alloc_array@333
      // <none>@334
      fxAnim.shaderTargets = <none>(alloc_array([missing expr], 0));
    }
    // push@64
  }

  function applyShaders() {
    if (null == null) {
    } else {
      // closure : <none>@31902
    }
    // findAll@4790
    while (findAll(this.shadersRoot, hrt.prefab.$Shader, null.<none>, null, null).length > 0) {
      if (findAll(this.shadersRoot, hrt.prefab.$Shader, null.<none>, null, null).length <= 0) {
        var s = null;
      }
      s = findAll(this.shadersRoot, hrt.prefab.$Shader, null.<none>, null, null).array[0];
      0++;
      if (s.enabled) {
      }
      if (s.editorOnly) {
        continue;
      }
      if (s.shader == null) {
        s._parent(null);
      }
      // applyShader@6407
      this.applyShader(s);
    }
  }

  function removeShaders() {
    if (null == null) {
    } else {
      // closure : <none>@31902
    }
    // findAll@4790
    while (findAll(this.shadersRoot, hrt.prefab.$Shader, null.<none>, null, null).length > 0) {
      if (findAll(this.shadersRoot, hrt.prefab.$Shader, null.<none>, null, null).length <= 0) {
        var s = null;
      }
      s = findAll(this.shadersRoot, hrt.prefab.$Shader, null.<none>, null, null).array[0];
      0++;
      // dispose@25284
      s.dispose();
    }
    this.guard = 0;
  }

  function isApplied(): Bool {
    if (this.guard > 0) {
    }
    return false;
  }

  function applyShader(_: hrt.prefab.Shader) {
    // closure : <none>@32009
    // apply3d@25285
    s.apply3d((o: h3d.scene.Object) -> {
      // isOfType@387
      return !isOfType(o, hrt.prefab.fx.$FXAnimation);
    });
    this.guard++;
    this.guard = this.guard;
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    // removeShaders@6405
    this.removeShaders();
    if (this.parent != null) {
      if (this.parent.flags && 32 != 0) {
      }
    }
    if (null) {
      // updateShaderTargets@6420
      updateShaderTargets(this.shadersRoot.target);
    }
  }
}

static function <none>(obj: hrt.prefab.fx.ShaderTargetObj, _: hrt.prefab.Object3D) {
  var i = 0;
  while (true) {
    if (reg1._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= i) {
      break;
    }
    if (reg1._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= i) {
      var c = null;
    }
    c = hrt.prefab.$Prefab.NULL_CHILDREN.array[i];
    if (c.enabled) {
      if (!c.editorOnly) {
        // isOfType@387
        if (!isOfType(c, hrt.prefab.$Shader)) {
          // isOfType@387
          if (!isOfType(c, hrt.prefab.$Material)) {
            // isOfType@387
          }
        }
        if (isOfType(c, hrt.prefab.$MaterialSelector)) {
          // addChild@4776
          obj.shadersRoot.addChild(c);
          i--;
        }
      }
    }
    i++;
  }
}

static function <none>(o: h3d.scene.Object): Bool {
  // isOfType@387
  return !isOfType(o, hrt.prefab.fx.$FXAnimation);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.tag = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.ShaderTarget): <none> {
  return reg0.tag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.priority = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.ShaderTarget): Int {
  return reg0.priority;
}

