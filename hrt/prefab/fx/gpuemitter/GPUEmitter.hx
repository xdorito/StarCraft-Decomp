// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$EditorParticleShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.fx.gpuemitter.$GPUEmitter extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.speedMode = [unknown enum variant];
    this.align = [unknown enum variant];
    this.cameraModeDistance = 50;
    this.mode = [unknown enum variant];
    this.infinite = false;
    this.startSpeed = 1;
    this.maxSize = 1.5;
    this.minSize = 0.5;
    this.maxStartSpeed = 1;
    this.minStartSpeed = 0.5;
    this.maxLifeTime = 1;
    this.minLifeTime = 0.5;
    this.maxCount = 512;
    this.rate = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$GPUEmitter.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 31)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rate", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[1] = {defaultValue: 512, hasSetter: false, meta: new dynobj@10325(), name: "maxCount", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[2] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "minLifeTime", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxLifeTime", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[4] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "minStartSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxStartSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[6] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "minSize", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[7] = {defaultValue: 1.5, hasSetter: false, meta: new dynobj@10325(), name: "maxSize", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "startSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "infinite", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: PEnum("hrt.prefab.fx.gpuemitter.Mode")};
      alloc_array([missing expr], 31)[11] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "cameraModeDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "align", type: PEnum("hrt.prefab.fx.gpuemitter.Align")};
      alloc_array([missing expr], 31)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "speedMode", type: PEnum("hrt.prefab.fx.gpuemitter.SpeedMode")};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 31)[24] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 31)[25] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[26] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 31)[30] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$GPUEmitter.serializablePropsFields = <none>(alloc_array([missing expr], 31));
    }
    return hrt.prefab.fx.gpuemitter.$GPUEmitter.serializablePropsFields;
  }

  dynamic function getDefaultPrimitive(): h3d.prim.Cube {
    return defaultUnitCube();
  }
}

class hrt.prefab.fx.gpuemitter.GPUEmitter extends hrt.prefab.Object3D {
  var rate: Int;
  var maxCount: Int;
  var minLifeTime: Float;
  var maxLifeTime: Float;
  var minStartSpeed: Float;
  var maxStartSpeed: Float;
  var minSize: Float;
  var maxSize: Float;
  var startSpeed: Float;
  var infinite: Bool;
  var mode: other;
  var cameraModeDistance: Float;
  var align: other;
  var speedMode: other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.GPUEmitter, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.speedMode = [unknown enum variant];
    this.align = [unknown enum variant];
    this.cameraModeDistance = 50;
    this.mode = [unknown enum variant];
    this.infinite = false;
    this.startSpeed = 1;
    this.maxSize = 1.5;
    this.minSize = 0.5;
    this.maxStartSpeed = 1;
    this.minStartSpeed = 0.5;
    this.maxLifeTime = 1;
    this.minLifeTime = 0.5;
    this.maxCount = 512;
    this.rate = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$GPUEmitter.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 31)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rate", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[1] = {defaultValue: 512, hasSetter: false, meta: new dynobj@10325(), name: "maxCount", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[2] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "minLifeTime", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxLifeTime", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[4] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "minStartSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxStartSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[6] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "minSize", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[7] = {defaultValue: 1.5, hasSetter: false, meta: new dynobj@10325(), name: "maxSize", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "startSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "infinite", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: PEnum("hrt.prefab.fx.gpuemitter.Mode")};
      alloc_array([missing expr], 31)[11] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "cameraModeDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "align", type: PEnum("hrt.prefab.fx.gpuemitter.Align")};
      alloc_array([missing expr], 31)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "speedMode", type: PEnum("hrt.prefab.fx.gpuemitter.SpeedMode")};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 31)[24] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 31)[25] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[26] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 31)[30] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$GPUEmitter.serializablePropsFields = <none>(alloc_array([missing expr], 31));
    }
    return hrt.prefab.fx.gpuemitter.$GPUEmitter.serializablePropsFields;
  }

  static function getDefaultPrimitive(): h3d.prim.Cube {
    return defaultUnitCube();
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new h3d.scene.Object@653(parent3d);
  }

  function updateEmitters(): hl.types.ArrayObj {
    // closure : <none>@32232
    // findAll@3898
    while (this.local3d.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(o)) {
      }
      return null;
    }, null).length > 0) {
      if (this.local3d.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(o)) {
        }
        return null;
      }, null).length <= 0) {
        var emitter = null;
      }
      emitter = this.local3d.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(o)) {
        }
        return null;
      }, null).array[0];
      0++;
      if (emitter != null) {
        if (emitter.parent != null) {
          // removeChild@3915
          emitter.parent.removeChild(emitter);
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var templates = <none>(alloc_array([missing expr], 0));
    if (this._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // isOfType@387
      if (isOfType(c, hrt.prefab.$Shader)) {
        continue;
      }
      var obj = new h3d.scene.Object@653(null);
      var cloned = c.<field23>(new hrt.prefab.ContextShared@775(null, null, obj, null));
      // closure : <none>@32233
      var clonedMeshes = null;
      // alloc_array@333
      // <none>@334
    }
    while (templates.length > 0) {
      if (templates.length <= 0) {
        var t = null;
      }
      t = templates.array[0];
      0++;
      while (t.meshes.length > 0) {
        if (t.meshes.length <= 0) {
          var mesh = null;
        }
        mesh = t.meshes.array[0];
        0++;
        if (isOfType(c, hrt.prefab.$Shader)) {
          var multimat = mesh;
        }
        multimat = null;
        if (multimat == null) {
          alloc_array([missing expr], 0)[0] = mesh.material;
        }
        var materials = multimat.materials;
        emitter = new hrt.prefab.fx.gpuemitter.GPUEmitterObject@14338({align: this.align, cameraModeDistance: this.cameraModeDistance, infinite: this.infinite, maxCount: this.maxCount, maxLifeTime: this.maxLifeTime, maxSize: this.maxSize, maxStartSpeed: this.maxStartSpeed, minLifeTime: this.minLifeTime, minSize: this.minSize, minStartSpeed: this.minStartSpeed, mode: this.mode, rate: this.rate, speedMode: this.speedMode, startSpeed: this.startSpeed, trs: [missing expr]}, mesh.primitive, materials, this.local3d);
      }
    }
    return templates;
  }

  function init() {
    // updateEmitters@32222
    var templates = this.updateEmitters();
    while (templates.length > 0) {
      if (templates.length <= 0) {
        var t = null;
      }
      t = templates.array[0];
      0++;
      while (t.emitters.length > 0) {
        if (t.emitters.length <= 0) {
          var emitter = null;
        }
        emitter = t.emitters.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        emitter.customAnimations = <none>(alloc_array([missing expr], 0));
        if (null == null) {
        }
        // closure : <none>@31902
        // findAll@4790
        var shaders = findAll(t.prefab, hrt.prefab.$Shader, null.<none>, null, null);
        while (shaders.length > 0) {
          if (shaders.length <= 0) {
            var shader = null;
          }
          shader = shaders.array[0];
          0++;
          if (!shader.enabled) {
            continue;
          }
          // closure : <none>@32234
          // find@3897
          // getCustomAnimations@31878
          getCustomAnimations(shader, emitter.customAnimations, emitter.find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$MeshBatch.check(o)) {
            }
            return null;
          }));
        }
        // init@22425
        emitter.init();
        // bakeAnimations@22424
        emitter.bakeAnimations();
      }
    }
  }

  function makeChild(_: hrt.prefab.Prefab) {
    // isOfType@387
    if (!isOfType(c, hrt.prefab.$Shader)) {
      return;
    }
    // makeChild@4770
    this.makeChild(c);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    // init@32223
    this.init();
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Emitter");
    element = new hide.kit.Range@16892(element, "rate", 1, 8192);
    element = new hide.kit.Range@16892("Rate");
    element.int = true;
    element.fieldName = "rate";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32235
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.rate = temp.0.get_value();
    };
    // closure : <none>@32236
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxCount", 1, 8192);
    element = new hide.kit.Range@16892("Max Count");
    element.int = true;
    element.fieldName = "maxCount";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32237
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxCount = temp.1.get_value();
    };
    // closure : <none>@32238
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "minLifeTime");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    element.poly = true;
    // set_label@24711
    element.fieldName = "minLifeTime";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32239
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minLifeTime = temp.1.get_value();
    };
    // closure : <none>@32240
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "maxLifeTime");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    element.poly = true;
    // set_label@24711
    element.fieldName = "maxLifeTime";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32241
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxLifeTime = temp.1.get_value();
    };
    // closure : <none>@32242
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "minSize");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    element.poly = true;
    // set_label@24711
    element.fieldName = "minSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32243
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minSize = temp.1.get_value();
    };
    // closure : <none>@32244
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "maxSize");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    element.poly = true;
    // set_label@24711
    element.fieldName = "maxSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32245
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxSize = temp.1.get_value();
    };
    // closure : <none>@32246
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "infinite");
    // set_label@24711
    element.fieldName = "infinite";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32247
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.infinite = temp.1.get_value();
    };
    // closure : <none>@32248
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    new dynobj@10325()["value"] = [unknown enum variant];
    new dynobj@10325()["label"] = "World";
    [missing expr][0] = new dynobj@10325();
    [missing expr][1] = {label: "Local", value: [unknown enum variant]};
    [missing expr][2] = {label: "Camera", value: [unknown enum variant]};
    element = new hide.kit.Select@16446(element, "mode", [missing expr]);
    // closure : <none>@32249
    element.onValueChange = ctx.<none>;
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = {label: "World", value: [unknown enum variant]};
      alloc_array([missing expr], 3)[1] = {label: "Local", value: [unknown enum variant]};
      alloc_array([missing expr], 3)[2] = {label: "Camera", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 3)));
    }
    element.fieldName = "mode";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32250
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.mode = temp.1.get_value();
    };
    // closure : <none>@32251
    element.getFieldValue = this.<none>;
    if (this.mode == [unknown enum variant]) {
      element = new hide.kit.Slider@16839(element, "cameraModeDistance");
      element.min = 0;
      // syncValueUI@25244
      element.syncValueUI();
      // set_label@24711
      element.fieldName = "cameraModeDistance";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@32252
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.cameraModeDistance = temp.1.get_value();
      };
      // closure : <none>@32253
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    new dynobj@10325()["value"] = [unknown enum variant];
    new dynobj@10325()["label"] = "Speed";
    alloc_array([missing expr], 3)[0] = new dynobj@10325();
    alloc_array([missing expr], 3)[1] = {label: "Face cam", value: [unknown enum variant]};
    element = new hide.kit.Select@16446(element, "align", <none>(alloc_array([missing expr], 3)));
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {label: "Face Cam", value: [unknown enum variant]};
      alloc_array([missing expr], 2)[1] = {label: "Speed", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 2)));
    }
    element.fieldName = "align";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32254
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.align = temp.1.get_value();
    };
    // closure : <none>@32255
    element.getFieldValue = this.<none>;
    new dynobj@10325()["value"] = [unknown enum variant];
    new dynobj@10325()["label"] = "Normal";
    alloc_array([missing expr], 2)[0] = new dynobj@10325();
    alloc_array([missing expr], 2)[1] = {label: "None", value: [unknown enum variant]};
    element = new hide.kit.Select@16446(element, "speedMode", <none>(alloc_array([missing expr], 2)));
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {label: "Normal", value: [unknown enum variant]};
      alloc_array([missing expr], 2)[1] = {label: "None", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 2)));
    }
    element.fieldName = "speedMode";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32256
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.speedMode = temp.1.get_value();
    };
    // closure : <none>@32257
    element.getFieldValue = this.<none>;
    element = new hide.kit.Slider@16839(element, "minStartSpeed");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "minStartSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32258
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minStartSpeed = temp.1.get_value();
    };
    // closure : <none>@32259
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "maxStartSpeed");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "maxStartSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32260
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxStartSpeed = temp.1.get_value();
    };
    // closure : <none>@32261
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
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["rate"] != null) {
    }
    this.rate = 0;
    if (obj["maxCount"] != null) {
    }
    this.maxCount = 512;
    if (obj["minLifeTime"] != null) {
    }
    this.minLifeTime = 0.5;
    if (obj["maxLifeTime"] != null) {
    }
    this.maxLifeTime = 1;
    if (obj["minStartSpeed"] != null) {
    }
    this.minStartSpeed = 0.5;
    if (obj["maxStartSpeed"] != null) {
    }
    this.maxStartSpeed = 1;
    if (obj["minSize"] != null) {
    }
    this.minSize = 0.5;
    if (obj["maxSize"] != null) {
    }
    this.maxSize = 1.5;
    if (obj["startSpeed"] != null) {
    }
    this.startSpeed = 1;
    if (obj["infinite"] != null) {
    }
    if (obj["infinite"]) {
    }
    this.infinite = false;
    // isOfType@387
    if (!isOfType(obj["mode"], $String)) {
    }
    if (obj["mode"] == null) {
      // enumOrNullByName@31754
    }
    this.mode = obj["mode"];
    if (obj["cameraModeDistance"] != null) {
    }
    this.cameraModeDistance = 50;
    // isOfType@387
    if (!isOfType(obj["align"], $String)) {
    }
    if (obj["align"] == null) {
      // enumOrNullByName@31754
    }
    this.align = obj["align"];
    // isOfType@387
    if (!isOfType(obj["speedMode"], $String)) {
    }
    if (obj["speedMode"] == null) {
      // enumOrNullByName@31754
    }
    this.speedMode = obj["speedMode"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.rate = obj.rate;
    this.maxCount = obj.maxCount;
    this.minLifeTime = obj.minLifeTime;
    this.maxLifeTime = obj.maxLifeTime;
    this.minStartSpeed = obj.minStartSpeed;
    this.maxStartSpeed = obj.maxStartSpeed;
    this.minSize = obj.minSize;
    this.maxSize = obj.maxSize;
    this.startSpeed = obj.startSpeed;
    this.infinite = obj.infinite;
    this.mode = obj.mode;
    this.cameraModeDistance = obj.cameraModeDistance;
    this.align = obj.align;
    this.speedMode = obj.speedMode;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.rate != 0) {
      obj["rate"] = this.rate;
    }
    if (this.maxCount != 512) {
      obj["maxCount"] = this.maxCount;
    }
    if (this.minLifeTime != 0.5) {
      obj["minLifeTime"] = this.minLifeTime;
    }
    if (this.maxLifeTime != 1) {
      obj["maxLifeTime"] = this.maxLifeTime;
    }
    if (this.minStartSpeed != 0.5) {
      obj["minStartSpeed"] = this.minStartSpeed;
    }
    if (this.maxStartSpeed != 1) {
      obj["maxStartSpeed"] = this.maxStartSpeed;
    }
    if (this.minSize != 0.5) {
      obj["minSize"] = this.minSize;
    }
    if (this.maxSize != 1.5) {
      obj["maxSize"] = this.maxSize;
    }
    if (this.startSpeed != 1) {
      obj["startSpeed"] = this.startSpeed;
    }
    if (this.infinite != false) {
      obj["infinite"] = this.infinite;
    }
    if (this.mode != [unknown enum variant]) {
      // enumConstructor@16378
      obj["mode"] = enumConstructor(this.mode);
    }
    if (this.cameraModeDistance != 50) {
      obj["cameraModeDistance"] = this.cameraModeDistance;
    }
    if (this.align != [unknown enum variant]) {
      // enumConstructor@16378
      obj["align"] = enumConstructor(this.align);
    }
    if (this.speedMode != [unknown enum variant]) {
      // enumConstructor@16378
      obj["speedMode"] = enumConstructor(this.speedMode);
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(o: h3d.scene.Object): hrt.prefab.fx.gpuemitter.GPUEmitterObject {
  // check@14
  if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(o)) {
  }
  return null;
}

static function <none>(o: h3d.scene.Object): h3d.scene.Mesh {
  // check@14
  if (h3d.scene.$Mesh.check(o)) {
  }
  return null;
}

static function <none>(o: h3d.scene.Object): h3d.scene.MeshBatch {
  // check@14
  if (h3d.scene.$MeshBatch.check(o)) {
  }
  return null;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.rate = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Int {
  return reg0.rate;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxCount = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Int {
  return reg0.maxCount;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minLifeTime = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Float {
  return reg0.minLifeTime;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxLifeTime = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Float {
  return reg0.maxLifeTime;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Float {
  return reg0.minSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Float {
  return reg0.maxSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.infinite = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Bool {
  return reg0.infinite;
}

static function <none>(_: hrt.prefab.EditContext2, _: Bool) {
  // rebuildInspector@13383
  _.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.mode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): other {
  return reg0.mode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cameraModeDistance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Float {
  return reg0.cameraModeDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.align = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): other {
  return reg0.align;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.speedMode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): other {
  return reg0.speedMode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minStartSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Float {
  return reg0.minStartSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxStartSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GPUEmitter): Float {
  return reg0.maxStartSpeed;
}

