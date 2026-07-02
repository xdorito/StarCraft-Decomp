// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.fx.Swarm extends hrt.prefab.fx.Swarm {
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.fx.$Swarm.serializablePropsFields == null) {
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
      alloc_array([missing expr], 38)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "baseTargetRotationSpeedSpread", type: null};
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
      prefab.fx.$Swarm.serializablePropsFields = <none>(alloc_array([missing expr], 38));
    }
    return prefab.fx.$Swarm.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.fx.Swarm, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@27963
    __constructor__(this, parent, contextShared);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    this.relativeToRoot = true;
    // makeObject@32040
    return this.makeObject(parent3d);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@32042
    this.edit2(ctx);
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
    // copyFromDynamic@32044
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32045
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32046
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@32047
    this.postCloneInit();
  }
}

