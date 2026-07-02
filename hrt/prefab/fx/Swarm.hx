// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$Swarm extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debugTargets = false;
    this.sphereDistanceScale = 1;
    this.sphereAngleRange = 1;
    this.noiseSpeed = 1;
    this.trackRotationSpeed = 0.5;
    this.autoTrackRotation = false;
    this.objectSelfSinFreq = 0;
    this.objectSelfSin = 0;
    this.baseTargetRotationSpeedSpread = 0;
    this.baseTargetRotationSpeed = 1;
    this.braking = 5;
    this.maxSpeedNoise = 0;
    this.maxSpeedRandom = 0;
    this.maxSpeed = 10;
    this.accelerationNoise = 0;
    this.accelerationRandom = 0;
    this.acceleration = 5;
    this.randScale = 0;
    this.seed = 0;
    this.numObjects = 3;
    this.relativeToRoot = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Swarm.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 38)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "relativeToRoot", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[1] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "numObjects", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "seed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "randScale", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[4] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "acceleration", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "accelerationRandom", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "accelerationNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[7] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "maxSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxSpeedRandom", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxSpeedNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[10] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "braking", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "baseTargetRotationSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "baseTargetRotationSpeedSpread", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "objectSelfSin", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "objectSelfSinFreq", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "autoTrackRotation", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[16] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "trackRotationSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sphereAngleRange", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sphereDistanceScale", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugTargets", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[25] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[26] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[28] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[29] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[30] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 38)[31] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 38)[32] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[33] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[35] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[36] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 38)[37] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Swarm.serializablePropsFields = <none>(alloc_array([missing expr], 38));
    }
    return hrt.prefab.fx.$Swarm.serializablePropsFields;
  }
}

class hrt.prefab.fx.$PerObjectRandom extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.randomParam__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.fx.$SwarmElement extends hl.Class {

  dynamic function __constructor__() {
    this.prev_vz = 0;
    this.prev_vy = 0;
    this.prev_vx = 0;
    this.prev_z = 0;
    this.prev_y = 0;
    this.prev_x = 0;
    this.vz = 0;
    this.vy = 0;
    this.vx = 0;
    this.z = 0;
    this.y = 0;
    this.x = 0;
  }
}

class hrt.prefab.fx.$SwarmObject extends hl.Class {
  var tmpVector: h3d.VectorImpl;
  var tmpQuat: h3d.Quat;
  var tmpMatrix: h3d.MatrixImpl;
  var tmpScale: h3d.VectorImpl;

  dynamic function __constructor__(prefab: h3d.scene.Object, _: hrt.prefab.fx.Swarm) {
    this.maxIter = 1;
    this.stepSize = 0.06666666666666667;
    this.stepTime = 0;
    this.time = 0;
    this.swarmElementTemplate = null;
    this.batch = null;
    this.targetAngle = 0;
    this.facingAngle = 0;
    this.lastPos = null;
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    this.prefab = null;
    // __constructor__@3962
    __constructor__(this, parent);
    this.prefab = prefab;
    this.flags = this.flags || 8;
  }
}

// <failed to decompile class hrt.prefab.fx.SwarmObject>

class hrt.prefab.fx.Swarm extends hrt.prefab.Object3D {
  var relativeToRoot: Bool;
  var numObjects: Int;
  var seed: Int;
  var randScale: Float;
  var acceleration: Float;
  var accelerationRandom: Float;
  var accelerationNoise: Float;
  var maxSpeed: Float;
  var maxSpeedRandom: Float;
  var maxSpeedNoise: Float;
  var braking: Float;
  var baseTargetRotationSpeed: Float;
  var baseTargetRotationSpeedSpread: Float;
  var objectSelfSin: Float;
  var objectSelfSinFreq: Float;
  var autoTrackRotation: Bool;
  var trackRotationSpeed: Float;
  var noiseSpeed: Float;
  var sphereAngleRange: Float;
  var sphereDistanceScale: Float;
  var debugTargets: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.Swarm, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debugTargets = false;
    this.sphereDistanceScale = 1;
    this.sphereAngleRange = 1;
    this.noiseSpeed = 1;
    this.trackRotationSpeed = 0.5;
    this.autoTrackRotation = false;
    this.objectSelfSinFreq = 0;
    this.objectSelfSin = 0;
    this.baseTargetRotationSpeedSpread = 0;
    this.baseTargetRotationSpeed = 1;
    this.braking = 5;
    this.maxSpeedNoise = 0;
    this.maxSpeedRandom = 0;
    this.maxSpeed = 10;
    this.accelerationNoise = 0;
    this.accelerationRandom = 0;
    this.acceleration = 5;
    this.randScale = 0;
    this.seed = 0;
    this.numObjects = 3;
    this.relativeToRoot = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Swarm.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 38)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "relativeToRoot", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[1] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "numObjects", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "seed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "randScale", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[4] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "acceleration", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "accelerationRandom", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "accelerationNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[7] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "maxSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxSpeedRandom", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxSpeedNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[10] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "braking", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "baseTargetRotationSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "baseTargetRotationSpeedSpread", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "objectSelfSin", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "objectSelfSinFreq", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "autoTrackRotation", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[16] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "trackRotationSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sphereAngleRange", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sphereDistanceScale", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugTargets", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[25] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[26] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[28] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[29] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[30] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 38)[31] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 38)[32] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[33] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[35] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[36] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 38)[37] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Swarm.serializablePropsFields = <none>(alloc_array([missing expr], 38));
    }
    return hrt.prefab.fx.$Swarm.serializablePropsFields;
  }

  function makeChild(_: hrt.prefab.Prefab) {}

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new hrt.prefab.fx.SwarmObject@26338(parent, this);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    var swarm = this.local3d;
    if (this._children != null) {
    }
    // closure : <none>@32048
    if ((c: hrt.prefab.Prefab) -> {
      if (c.enabled) {
        if (c.name != null) {
          // indexOf@5
        }
        if (c.name.indexOf("collision", null) == -1) {
          // to@4787
          if (c.to(hrt.prefab.$Object3D) != null) {
            // to@4787
          }
        }
      }
      if (c.to(hrt.prefab.$Object3D).visible) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@24691
    }
    // find@15959
    var template = find(hrt.prefab.$Prefab.NULL_CHILDREN, (c: hrt.prefab.Prefab) -> {
      if (c.enabled) {
        if (c.name != null) {
          // indexOf@5
        }
        if (c.name.indexOf("collision", null) == -1) {
          // to@4787
          if (c.to(hrt.prefab.$Object3D) != null) {
            // to@4787
          }
        }
      }
      if (c.to(hrt.prefab.$Object3D).visible) {
      }
      return false;
    }.<none>);
    swarm.swarmElementTemplate = template;
    // init@32031
    swarm.init();
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Swarm Entities");
    element = new hide.kit.Checkbox@16484(element, "relativeToRoot");
    // set_label@24711
    element.tooltip = "Animate relative to the root fx world pos instead of always being in world space";
    element.fieldName = "relativeToRoot";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32049
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.relativeToRoot = temp.0.get_value();
    };
    // closure : <none>@32050
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "numObjects", 1, 100);
    element = new hide.kit.Range@16892("Count");
    element.tooltip = "Total number of entities in the swarm";
    element.int = true;
    element.fieldName = "numObjects";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32051
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.numObjects = temp.1.get_value();
    };
    // closure : <none>@32052
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "seed");
    // set_label@24711
    element.tooltip = "Randomize the values of the swarm";
    element.int = true;
    element.fieldName = "seed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32053
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.seed = temp.1.get_value();
    };
    // closure : <none>@32054
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "randScale", 0, 1);
    element = new hide.kit.Range@16892("Random Scale");
    element.tooltip = "Uniform Random scale applied to each entity in the swarm";
    element.fieldName = "randScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32055
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.randScale = temp.1.get_value();
    };
    // closure : <none>@32056
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "acceleration", 0.01, 10);
    element = new hide.kit.Range@16892("Acceleration");
    element.fieldName = "acceleration";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32057
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.acceleration = temp.1.get_value();
    };
    // closure : <none>@32058
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "accelerationRandom", 0, 1);
    element = new hide.kit.Range@16892("Acceleration Random");
    element.fieldName = "accelerationRandom";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32059
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.accelerationRandom = temp.1.get_value();
    };
    // closure : <none>@32060
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "accelerationNoise", 0, 1);
    element = new hide.kit.Range@16892("Acceleration Noise");
    element.fieldName = "accelerationNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32061
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.accelerationNoise = temp.1.get_value();
    };
    // closure : <none>@32062
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxSpeed", 0.01, 100);
    element = new hide.kit.Range@16892("Max Speed");
    element.fieldName = "maxSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32063
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxSpeed = temp.1.get_value();
    };
    // closure : <none>@32064
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxSpeedRandom", 0, 1);
    element = new hide.kit.Range@16892("Max Speed Random");
    element.fieldName = "maxSpeedRandom";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32065
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxSpeedRandom = temp.1.get_value();
    };
    // closure : <none>@32066
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxSpeedNoise", 0, 1);
    element = new hide.kit.Range@16892("Max Speed Noise");
    element.fieldName = "maxSpeedNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32067
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxSpeedNoise = temp.1.get_value();
    };
    // closure : <none>@32068
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "braking", 0.01, 10);
    element = new hide.kit.Range@16892("Braking");
    element.fieldName = "braking";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32069
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.braking = temp.1.get_value();
    };
    // closure : <none>@32070
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "objectSelfSin", 0.01, 10);
    element = new hide.kit.Range@16892("Move Sin Amp.");
    element.tooltip = "Add a sinusoid to the entities movement that scales with the current speed of the entity";
    element.fieldName = "objectSelfSin";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32071
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.objectSelfSin = temp.1.get_value();
    };
    // closure : <none>@32072
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "objectSelfSinFreq", 0.01, 10);
    element = new hide.kit.Range@16892("Move Sin Freq.");
    element.tooltip = "The frequency of the sinusoid that\' added to the movement";
    element.fieldName = "objectSelfSinFreq";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32073
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.objectSelfSinFreq = temp.1.get_value();
    };
    // closure : <none>@32074
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Targets");
    element = new hide.kit.Text@24889(element, "#Text:0", "Controls the targets that the entities follow. Each entity has a fixed target that it will try to reach. Use theses settings to add some movement to the targets to randomise the placement of the entities.");
    element = new hide.kit.Range@16892(element, "sphereAngleRange", 0, 1);
    element = new hide.kit.Range@16892("Angle Min/Max");
    element.fieldName = "sphereAngleRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32075
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sphereAngleRange = temp.1.get_value();
    };
    // closure : <none>@32076
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "sphereDistanceScale", 0, 1);
    element = new hide.kit.Range@16892("Rand Radius");
    element.fieldName = "sphereDistanceScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32077
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sphereDistanceScale = temp.1.get_value();
    };
    // closure : <none>@32078
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "baseTargetRotationSpeed", -10, 10);
    element = new hide.kit.Range@16892("Auto Rot.");
    element.tooltip = "Add a rotation to the targets that helps randomize the spread of the entities";
    element.fieldName = "baseTargetRotationSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32079
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.baseTargetRotationSpeed = temp.1.get_value();
    };
    // closure : <none>@32080
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "autoTrackRotation");
    // set_label@24711
    element.tooltip = "Align the targets with the velocity of the swarm target object";
    element.fieldName = "autoTrackRotation";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32081
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.autoTrackRotation = temp.1.get_value();
    };
    // closure : <none>@32082
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "trackRotationSpeed", 0.01, 1);
    element = new hide.kit.Range@16892("Align Vel. Spd.");
    element.tooltip = "At which speed the targets realign themselves";
    element.fieldName = "trackRotationSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32083
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.trackRotationSpeed = temp.1.get_value();
    };
    // closure : <none>@32084
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "debugTargets");
    // set_label@24711
    element.tooltip = "Displays the current position of the targets (editor only)";
    element.fieldName = "debugTargets";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32085
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugTargets = temp.1.get_value();
    };
    // closure : <none>@32086
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Advanced");
    element = new hide.kit.Range@16892(element, "noiseSpeed", 0.01, 10);
    element = new hide.kit.Range@16892("Noise Speed");
    element.fieldName = "noiseSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32087
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.noiseSpeed = temp.1.get_value();
    };
    // closure : <none>@32088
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
    if (obj["relativeToRoot"] != null) {
    }
    if (obj["relativeToRoot"]) {
    }
    this.relativeToRoot = false;
    if (obj["numObjects"] != null) {
    }
    this.numObjects = 3;
    if (obj["seed"] != null) {
    }
    this.seed = 0;
    if (obj["randScale"] != null) {
    }
    this.randScale = 0;
    if (obj["acceleration"] != null) {
    }
    this.acceleration = 5;
    if (obj["accelerationRandom"] != null) {
    }
    this.accelerationRandom = 0;
    if (obj["accelerationNoise"] != null) {
    }
    this.accelerationNoise = 0;
    if (obj["maxSpeed"] != null) {
    }
    this.maxSpeed = 10;
    if (obj["maxSpeedRandom"] != null) {
    }
    this.maxSpeedRandom = 0;
    if (obj["maxSpeedNoise"] != null) {
    }
    this.maxSpeedNoise = 0;
    if (obj["braking"] != null) {
    }
    this.braking = 5;
    if (obj["baseTargetRotationSpeed"] != null) {
    }
    this.baseTargetRotationSpeed = 1;
    if (obj["baseTargetRotationSpeedSpread"] != null) {
    }
    this.baseTargetRotationSpeedSpread = 0;
    if (obj["objectSelfSin"] != null) {
    }
    this.objectSelfSin = 0;
    if (obj["objectSelfSinFreq"] != null) {
    }
    this.objectSelfSinFreq = 0;
    if (obj["autoTrackRotation"] != null) {
    }
    if (obj["autoTrackRotation"]) {
    }
    this.autoTrackRotation = false;
    if (obj["trackRotationSpeed"] != null) {
    }
    this.trackRotationSpeed = 0.5;
    if (obj["noiseSpeed"] != null) {
    }
    this.noiseSpeed = 1;
    if (obj["sphereAngleRange"] != null) {
    }
    this.sphereAngleRange = 1;
    if (obj["sphereDistanceScale"] != null) {
    }
    this.sphereDistanceScale = 1;
    if (obj["debugTargets"] != null) {
    }
    if (obj["debugTargets"]) {
    }
    this.debugTargets = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.relativeToRoot = obj.relativeToRoot;
    this.numObjects = obj.numObjects;
    this.seed = obj.seed;
    this.randScale = obj.randScale;
    this.acceleration = obj.acceleration;
    this.accelerationRandom = obj.accelerationRandom;
    this.accelerationNoise = obj.accelerationNoise;
    this.maxSpeed = obj.maxSpeed;
    this.maxSpeedRandom = obj.maxSpeedRandom;
    this.maxSpeedNoise = obj.maxSpeedNoise;
    this.braking = obj.braking;
    this.baseTargetRotationSpeed = obj.baseTargetRotationSpeed;
    this.baseTargetRotationSpeedSpread = obj.baseTargetRotationSpeedSpread;
    this.objectSelfSin = obj.objectSelfSin;
    this.objectSelfSinFreq = obj.objectSelfSinFreq;
    this.autoTrackRotation = obj.autoTrackRotation;
    this.trackRotationSpeed = obj.trackRotationSpeed;
    this.noiseSpeed = obj.noiseSpeed;
    this.sphereAngleRange = obj.sphereAngleRange;
    this.sphereDistanceScale = obj.sphereDistanceScale;
    this.debugTargets = obj.debugTargets;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.relativeToRoot != false) {
      obj["relativeToRoot"] = this.relativeToRoot;
    }
    if (this.numObjects != 3) {
      obj["numObjects"] = this.numObjects;
    }
    if (this.seed != 0) {
      obj["seed"] = this.seed;
    }
    if (this.randScale != 0) {
      obj["randScale"] = this.randScale;
    }
    if (this.acceleration != 5) {
      obj["acceleration"] = this.acceleration;
    }
    if (this.accelerationRandom != 0) {
      obj["accelerationRandom"] = this.accelerationRandom;
    }
    if (this.accelerationNoise != 0) {
      obj["accelerationNoise"] = this.accelerationNoise;
    }
    if (this.maxSpeed != 10) {
      obj["maxSpeed"] = this.maxSpeed;
    }
    if (this.maxSpeedRandom != 0) {
      obj["maxSpeedRandom"] = this.maxSpeedRandom;
    }
    if (this.maxSpeedNoise != 0) {
      obj["maxSpeedNoise"] = this.maxSpeedNoise;
    }
    if (this.braking != 5) {
      obj["braking"] = this.braking;
    }
    if (this.baseTargetRotationSpeed != 1) {
      obj["baseTargetRotationSpeed"] = this.baseTargetRotationSpeed;
    }
    if (this.baseTargetRotationSpeedSpread != 0) {
      obj["baseTargetRotationSpeedSpread"] = this.baseTargetRotationSpeedSpread;
    }
    if (this.objectSelfSin != 0) {
      obj["objectSelfSin"] = this.objectSelfSin;
    }
    if (this.objectSelfSinFreq != 0) {
      obj["objectSelfSinFreq"] = this.objectSelfSinFreq;
    }
    if (this.autoTrackRotation != false) {
      obj["autoTrackRotation"] = this.autoTrackRotation;
    }
    if (this.trackRotationSpeed != 0.5) {
      obj["trackRotationSpeed"] = this.trackRotationSpeed;
    }
    if (this.noiseSpeed != 1) {
      obj["noiseSpeed"] = this.noiseSpeed;
    }
    if (this.sphereAngleRange != 1) {
      obj["sphereAngleRange"] = this.sphereAngleRange;
    }
    if (this.sphereDistanceScale != 1) {
      obj["sphereDistanceScale"] = this.sphereDistanceScale;
    }
    if (this.debugTargets != false) {
      obj["debugTargets"] = this.debugTargets;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(c: hrt.prefab.Prefab): Bool {
  if (c.enabled) {
    if (c.name != null) {
      // indexOf@5
    }
    if (c.name.indexOf("collision", null) == -1) {
      // to@4787
      if (c.to(hrt.prefab.$Object3D) != null) {
        // to@4787
      }
    }
  }
  if (c.to(hrt.prefab.$Object3D).visible) {
  }
  return false;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.relativeToRoot = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Bool {
  return reg0.relativeToRoot;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.numObjects = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Int {
  return reg0.numObjects;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.seed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Int {
  return reg0.seed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.randScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.randScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.acceleration = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.acceleration;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.accelerationRandom = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.accelerationRandom;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.accelerationNoise = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.accelerationNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.maxSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxSpeedRandom = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.maxSpeedRandom;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxSpeedNoise = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.maxSpeedNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.braking = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.braking;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.objectSelfSin = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.objectSelfSin;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.objectSelfSinFreq = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.objectSelfSinFreq;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sphereAngleRange = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.sphereAngleRange;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sphereDistanceScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.sphereDistanceScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.baseTargetRotationSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.baseTargetRotationSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.autoTrackRotation = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Bool {
  return reg0.autoTrackRotation;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.trackRotationSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.trackRotationSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugTargets = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Bool {
  return reg0.debugTargets;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.noiseSpeed = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Swarm): Float {
  return reg0.noiseSpeed;
}

