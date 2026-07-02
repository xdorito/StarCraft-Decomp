// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$OrbitSpeedSimulationShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.center__ = new h3d.VectorImpl@664(0, 0, 0);
    this.axis__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@31879
    __constructor__(this);
  }
}

class hrt.prefab.fx.gpuemitter.OrbitSpeedSimulationShader extends hrt.prefab.fx.gpuemitter.ComputeUtils {
  var axis__: h3d.VectorImpl;
  var center__: h3d.VectorImpl;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: hrt.prefab.fx.gpuemitter.OrbitSpeedSimulationShader) {
    this.center__ = new h3d.VectorImpl@664(0, 0, 0);
    this.axis__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@31879
    __constructor__(this);
  }

  function onDispatch(_: hrt.prefab.fx.gpuemitter.GPUEmitterObject) {
    // onDispatch@32089
    this.onDispatch(emitter);
    // getAbsPos@3919
    this.center__.x = emitter.getAbsPos()._41;
    this.center__.y = emitter.getAbsPos()._42;
    this.center__.z = emitter.getAbsPos()._43;
  }

  function get_axis(): h3d.VectorImpl {
    return this.axis__;
  }

  function set_axis(_: h3d.VectorImpl): h3d.VectorImpl {
    this.axis__ = _v;
    return _v;
  }

  function get_center(): h3d.VectorImpl {
    return this.center__;
  }

  function set_center(_: h3d.VectorImpl): h3d.VectorImpl {
    this.center__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.axis__;
        return this.center__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    return 0;
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@32096
        writeParam(this, index, type, out, pos);
      case 0:
        var v = this.axis__;
        reg6++;
        out[pos << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
        reg6++;
        out[reg6 << 2] = v.z;
      case 1:
        v = this.center__;
        reg6++;
        out[reg6 << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
        reg6++;
        out[reg6 << 2] = v.z;
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(hrt.prefab.fx.gpuemitter.$OrbitSpeedSimulationShader);
    s.shader = this.shader;
    s.axis__ = this.axis__;
    s.center__ = this.center__;
    return s;
  }
}

class hrt.prefab.fx.gpuemitter.OrbitSpeedSimulation extends hrt.prefab.fx.gpuemitter.SimulationShader {
  var axisX: Float;
  var axisY: Float;
  var axisZ: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$OrbitSpeedSimulation.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "axisX", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "axisY", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "axisZ", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 12)[5] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 12)[6] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 12)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$OrbitSpeedSimulation.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return hrt.prefab.fx.gpuemitter.$OrbitSpeedSimulation.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.OrbitSpeedSimulation, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.axisZ = 1;
    this.axisY = 0;
    this.axisX = 0;
    // __constructor__@32271
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new hrt.prefab.fx.gpuemitter.OrbitSpeedSimulationShader@26624();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    sh.axis__.x = this.axisX;
    sh.axis__.y = this.axisY;
    sh.axis__.z = this.axisZ;
    // math_sqrt@15808
    sh.axis__.x = sh.axis__.x * 1 / math_sqrt(0);
    sh.axis__.y = sh.axis__.y * 1 / math_sqrt(0);
    sh.axis__.z = sh.axis__.z * 1 / math_sqrt(0);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Simulation");
    element = new hide.kit.Line@16459(element, "Speed");
    element.label = "Speed";
    element = new hide.kit.Range@16892(element, "axisX", -1, 1);
    element = new hide.kit.Range@16892("X");
    element.fieldName = "axisX";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32363
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.axisX = temp.0.get_value();
    };
    // closure : <none>@32364
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "axisY", -1, 1);
    element = new hide.kit.Range@16892("Y");
    element.fieldName = "axisY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32365
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.axisY = temp.1.get_value();
    };
    // closure : <none>@32366
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "axisZ", -1, 1);
    element = new hide.kit.Range@16892("Z");
    element.fieldName = "axisZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32367
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.axisZ = temp.1.get_value();
    };
    // closure : <none>@32368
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
    if (obj["axisX"] != null) {
    }
    this.axisX = 0;
    if (obj["axisY"] != null) {
    }
    this.axisY = 0;
    if (obj["axisZ"] != null) {
    }
    this.axisZ = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32275
    this.copyFromOther(obj);
    obj = obj;
    this.axisX = obj.axisX;
    this.axisY = obj.axisY;
    this.axisZ = obj.axisZ;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32276
    obj = this.copyToDynamic(obj);
    if (this.axisX != 0) {
      obj["axisX"] = this.axisX;
    }
    if (this.axisY != 0) {
      obj["axisY"] = this.axisY;
    }
    if (this.axisZ != 1) {
      obj["axisZ"] = this.axisZ;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@32277
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.axisX = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.OrbitSpeedSimulation): Float {
  return reg0.axisX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.axisY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.OrbitSpeedSimulation): Float {
  return reg0.axisY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.axisZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.OrbitSpeedSimulation): Float {
  return reg0.axisZ;
}

