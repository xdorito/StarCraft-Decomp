// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.RelativeTransformSimulationShader extends hrt.prefab.fx.gpuemitter.ComputeUtils {
  var CURVE_MASK__: Int;
  var x__: Float;
  var y__: Float;
  var z__: Float;
  var scaleX__: Float;
  var scaleY__: Float;
  var scaleZ__: Float;
  var rotX__: Float;
  var rotY__: Float;
  var rotZ__: Float;
  var speedX__: Float;
  var speedY__: Float;
  var speedZ__: Float;
  var curveTexture__: h3d.mat.Texture;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulationShader) {
    this.speedZ__ = 0;
    this.speedY__ = 0;
    this.speedX__ = 0;
    this.rotZ__ = 0;
    this.rotY__ = 0;
    this.rotX__ = 0;
    this.scaleZ__ = 0;
    this.scaleY__ = 0;
    this.scaleX__ = 0;
    this.z__ = 0;
    this.y__ = 0;
    this.x__ = 0;
    this.CURVE_MASK__ = 0;
    // __constructor__@31879
    __constructor__(this);
  }

  function onRemove(_: hrt.prefab.fx.gpuemitter.GPUEmitterObject) {
    // onRemove@32090
    this.onRemove(emitter);
    if (this.curveTexture__ != null) {
      // dispose@2617
      this.curveTexture__.dispose();
    }
    this.curveTexture__ = null;
  }

  function get_CURVE_MASK(): Int {
    return this.CURVE_MASK__;
  }

  function set_CURVE_MASK(_: Int): Int {
    this.constModified = true;
    this.CURVE_MASK__ = _v;
    return _v;
  }

  function get_x(): Float {
    return this.x__;
  }

  function set_x(_: Float): Float {
    this.x__ = _v;
    return _v;
  }

  function get_y(): Float {
    return this.y__;
  }

  function set_y(_: Float): Float {
    this.y__ = _v;
    return _v;
  }

  function get_z(): Float {
    return this.z__;
  }

  function set_z(_: Float): Float {
    this.z__ = _v;
    return _v;
  }

  function get_scaleX(): Float {
    return this.scaleX__;
  }

  function set_scaleX(_: Float): Float {
    this.scaleX__ = _v;
    return _v;
  }

  function get_scaleY(): Float {
    return this.scaleY__;
  }

  function set_scaleY(_: Float): Float {
    this.scaleY__ = _v;
    return _v;
  }

  function get_scaleZ(): Float {
    return this.scaleZ__;
  }

  function set_scaleZ(_: Float): Float {
    this.scaleZ__ = _v;
    return _v;
  }

  function get_rotX(): Float {
    return this.rotX__;
  }

  function set_rotX(_: Float): Float {
    this.rotX__ = _v;
    return _v;
  }

  function get_rotY(): Float {
    return this.rotY__;
  }

  function set_rotY(_: Float): Float {
    this.rotY__ = _v;
    return _v;
  }

  function get_rotZ(): Float {
    return this.rotZ__;
  }

  function set_rotZ(_: Float): Float {
    this.rotZ__ = _v;
    return _v;
  }

  function get_speedX(): Float {
    return this.speedX__;
  }

  function set_speedX(_: Float): Float {
    this.speedX__ = _v;
    return _v;
  }

  function get_speedY(): Float {
    return this.speedY__;
  }

  function set_speedY(_: Float): Float {
    this.speedY__ = _v;
    return _v;
  }

  function get_speedZ(): Float {
    return this.speedZ__;
  }

  function set_speedZ(_: Float): Float {
    this.speedZ__ = _v;
    return _v;
  }

  function get_curveTexture(): h3d.mat.Texture {
    return this.curveTexture__;
  }

  function set_curveTexture(_: h3d.mat.Texture): h3d.mat.Texture {
    this.curveTexture__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    var v = this.CURVE_MASK__;
    if (v >> 9 != 0) {
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("CURVE_MASK" + " is out of range " + v + ">" + 511 + ", consider using @const(MAX_VALUE)")
    }
    this.constBits = this.constBits || reg4;
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.CURVE_MASK__;
        return this.x__;
        return this.y__;
        return this.z__;
        return this.scaleX__;
        return this.scaleY__;
        return this.scaleZ__;
        return this.rotX__;
        return this.rotY__;
        return this.rotZ__;
        return this.speedX__;
        return this.speedY__;
        return this.speedZ__;
        return this.curveTexture__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    switch (index) {
      case 0:
        return this.CURVE_MASK__;
        return this.x__;
        return this.y__;
        return this.z__;
        return this.scaleX__;
        return this.scaleY__;
        return this.scaleZ__;
        return this.rotX__;
        return this.rotY__;
        return this.rotZ__;
        return this.speedX__;
        return this.speedY__;
        return this.speedZ__;
    }
    return 0;
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@32096
        writeParam(this, index, type, out, pos);
      case 0:
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(this.CURVE_MASK__);
      case 1:
        out[pos << 2] = this.x__;
      case 2:
        out[pos << 2] = this.y__;
      case 3:
        out[pos << 2] = this.z__;
      case 4:
        out[pos << 2] = this.scaleX__;
      case 5:
        out[pos << 2] = this.scaleY__;
      case 6:
        out[pos << 2] = this.scaleZ__;
      case 7:
        out[pos << 2] = this.rotX__;
      case 8:
        out[pos << 2] = this.rotY__;
      case 9:
        out[pos << 2] = this.rotZ__;
      case 10:
        out[pos << 2] = this.speedX__;
      case 11:
        out[pos << 2] = this.speedY__;
      case 12:
        out[pos << 2] = this.speedZ__;
      case 13:
        // writeParam@32096
        writeParam(this, index, type, out, pos);
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(hrt.prefab.fx.gpuemitter.$RelativeTransformSimulationShader);
    s.shader = this.shader;
    s.CURVE_MASK__ = this.CURVE_MASK__;
    s.x__ = this.x__;
    s.y__ = this.y__;
    s.z__ = this.z__;
    s.scaleX__ = this.scaleX__;
    s.scaleY__ = this.scaleY__;
    s.scaleZ__ = this.scaleZ__;
    s.rotX__ = this.rotX__;
    s.rotY__ = this.rotY__;
    s.rotZ__ = this.rotZ__;
    s.speedX__ = this.speedX__;
    s.speedY__ = this.speedY__;
    s.speedZ__ = this.speedZ__;
    s.curveTexture__ = this.curveTexture__;
    return s;
  }
}

class hrt.prefab.fx.gpuemitter.RelativeTransformSimulation extends hrt.prefab.fx.gpuemitter.SimulationShader {
  var x: Float;
  var y: Float;
  var z: Float;
  var scaleX: Float;
  var scaleY: Float;
  var scaleZ: Float;
  var rotX: Float;
  var rotY: Float;
  var rotZ: Float;
  var speedX: Float;
  var speedY: Float;
  var speedZ: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$RelativeTransformSimulation.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "speedX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "speedY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "speedZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      hrt.prefab.fx.gpuemitter.$RelativeTransformSimulation.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return hrt.prefab.fx.gpuemitter.$RelativeTransformSimulation.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.speedZ = 0;
    this.speedY = 0;
    this.speedX = 0;
    this.rotZ = 0;
    this.rotY = 0;
    this.rotX = 0;
    this.scaleZ = 1;
    this.scaleY = 1;
    this.scaleX = 1;
    this.z = 0;
    this.y = 0;
    this.x = 0;
    // __constructor__@32271
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new hrt.prefab.fx.gpuemitter.RelativeTransformSimulationShader@26685();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    // check@14
    var s = if (hrt.prefab.fx.gpuemitter.$RelativeTransformSimulationShader.check(this.shader)) {
      this.shader;
    } else {
      null;
    };
    if (s.curveTexture__ != null) {
      // dispose@2617
      s.curveTexture__.dispose();
    }
    s.x__ = this.x;
    s.y__ = this.y;
    s.z__ = this.z;
    s.scaleX__ = this.scaleX;
    s.scaleY__ = this.scaleY;
    s.scaleZ__ = this.scaleZ;
    s.rotX__ = this.rotX;
    s.rotY__ = this.rotY;
    s.rotZ__ = this.rotZ;
    s.speedX__ = this.speedX;
    s.speedY__ = this.speedY;
    s.speedZ__ = this.speedZ;
    s.constModified = true;
    s.CURVE_MASK__ = 0;
    var width = 256;
    var height = 9;
    // closure : <none>@32439
    if ((p: hrt.prefab.Curve) -> {
      // shouldBeInstanciated@4808
      return p.shouldBeInstanciated();
    } == null) {
    } else {
      // closure : <none>@32440
    }
    if (null.length == 0) {
      return;
    }
    [missing expr][0] = "x";
    [missing expr][1] = "y";
    [missing expr][2] = "z";
    [missing expr][3] = "scaleX";
    [missing expr][4] = "scaleY";
    [missing expr][5] = "scaleZ";
    [missing expr][6] = "rotX";
    [missing expr][7] = "rotY";
    [missing expr][8] = "rotZ";
    var evaluator = new hrt.prefab.fx.Evaluator@1002(null, null);
    while (null.length > 0) {
      if (null.length <= 0) {
        var c = null;
      }
      c = null.array[0];
      0++;
      while ([missing expr].length > 0) {
        if ([missing expr].length <= 0) {
          var name = null;
        }
        name = [missing expr].array[0];
        reg29++;
        var index = 0;
        if (c.name != name) {
          continue;
        }
        while (width > 0) {
          var i = 0;
          i++;
        }
      }
    }
  }

  function postMakeInstance() {
    // postMakeInstance@4772
    this.postMakeInstance();
    // updateInstance@32431
    this.updateInstance(null);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Simulation");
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
    // closure : <none>@32441
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.x = temp.0.get_value();
    };
    // closure : <none>@32442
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
    // closure : <none>@32443
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.y = temp.1.get_value();
    };
    // closure : <none>@32444
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "z");
    // set_label@24711
    element.fieldName = "z";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32445
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.z = temp.1.get_value();
    };
    // closure : <none>@32446
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.SliderGroup@16847(element, "Scale");
    element.label = "Scale";
    element = new hide.kit.Slider@16839(element, "scaleX");
    // set_label@24711
    element.fieldName = "scaleX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32447
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scaleX = temp.1.get_value();
    };
    // closure : <none>@32448
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "scaleY");
    // set_label@24711
    element.fieldName = "scaleY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32449
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scaleY = temp.1.get_value();
    };
    // closure : <none>@32450
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "scaleZ");
    // set_label@24711
    element.fieldName = "scaleZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32451
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.scaleZ = temp.1.get_value();
    };
    // closure : <none>@32452
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Rotation");
    element.label = "Rotation";
    element = new hide.kit.Slider@16839(element, "rotX");
    // set_label@24711
    element.fieldName = "rotX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32453
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.rotX = temp.1.get_value();
    };
    // closure : <none>@32454
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "rotY");
    // set_label@24711
    element.fieldName = "rotY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32455
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.rotY = temp.1.get_value();
    };
    // closure : <none>@32456
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "rotZ");
    // set_label@24711
    element.fieldName = "rotZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32457
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.rotZ = temp.1.get_value();
    };
    // closure : <none>@32458
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Speed");
    element.label = "Speed";
    element = new hide.kit.Slider@16839(element, "speedX");
    // set_label@24711
    element.fieldName = "speedX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32459
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.speedX = temp.1.get_value();
    };
    // closure : <none>@32460
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "speedY");
    // set_label@24711
    element.fieldName = "speedY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32461
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.speedY = temp.1.get_value();
    };
    // closure : <none>@32462
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "speedZ");
    // set_label@24711
    element.fieldName = "speedZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32463
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.speedZ = temp.1.get_value();
    };
    // closure : <none>@32464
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@32274
    this.copyFromDynamic(obj);
    if (obj["x"] != null) {
    }
    this.x = 0;
    if (obj["y"] != null) {
    }
    this.y = 0;
    if (obj["z"] != null) {
    }
    this.z = 0;
    if (obj["scaleX"] != null) {
    }
    this.scaleX = 1;
    if (obj["scaleY"] != null) {
    }
    this.scaleY = 1;
    if (obj["scaleZ"] != null) {
    }
    this.scaleZ = 1;
    if (obj["rotX"] != null) {
    }
    this.rotX = 0;
    if (obj["rotY"] != null) {
    }
    this.rotY = 0;
    if (obj["rotZ"] != null) {
    }
    this.rotZ = 0;
    if (obj["speedX"] != null) {
    }
    this.speedX = 0;
    if (obj["speedY"] != null) {
    }
    this.speedY = 0;
    if (obj["speedZ"] != null) {
    }
    this.speedZ = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32275
    this.copyFromOther(obj);
    obj = obj;
    this.x = obj.x;
    this.y = obj.y;
    this.z = obj.z;
    this.scaleX = obj.scaleX;
    this.scaleY = obj.scaleY;
    this.scaleZ = obj.scaleZ;
    this.rotX = obj.rotX;
    this.rotY = obj.rotY;
    this.rotZ = obj.rotZ;
    this.speedX = obj.speedX;
    this.speedY = obj.speedY;
    this.speedZ = obj.speedZ;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32276
    obj = this.copyToDynamic(obj);
    if (this.x != 0) {
      obj["x"] = this.x;
    }
    if (this.y != 0) {
      obj["y"] = this.y;
    }
    if (this.z != 0) {
      obj["z"] = this.z;
    }
    if (this.scaleX != 1) {
      obj["scaleX"] = this.scaleX;
    }
    if (this.scaleY != 1) {
      obj["scaleY"] = this.scaleY;
    }
    if (this.scaleZ != 1) {
      obj["scaleZ"] = this.scaleZ;
    }
    if (this.rotX != 0) {
      obj["rotX"] = this.rotX;
    }
    if (this.rotY != 0) {
      obj["rotY"] = this.rotY;
    }
    if (this.rotZ != 0) {
      obj["rotZ"] = this.rotZ;
    }
    if (this.speedX != 0) {
      obj["speedX"] = this.speedX;
    }
    if (this.speedY != 0) {
      obj["speedY"] = this.speedY;
    }
    if (this.speedZ != 0) {
      obj["speedZ"] = this.speedZ;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@32277
    this.postCloneInit();
  }
}

static function <none>(p: hrt.prefab.Curve): Bool {
  // shouldBeInstanciated@4808
  return p.shouldBeInstanciated();
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.x = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.x;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.y = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.y;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.z = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.z;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.scaleX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.scaleY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.scaleZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.scaleZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.rotX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.rotY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.rotZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.speedX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.speedX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.speedY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.speedY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.speedZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RelativeTransformSimulation): Float {
  return reg0.speedZ;
}

