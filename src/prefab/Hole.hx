// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$HoleShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.holeModelViewInverse__ = new h3d.MatrixImpl@649();
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.Hole extends hrt.prefab.Shader {
  var x: Float;
  var y: Float;
  var z: Float;
  var scaleX: Float;
  var scaleY: Float;
  var scaleZ: Float;
  var rotationX: Float;
  var rotationY: Float;
  var rotationZ: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Hole.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Hole.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.$Hole.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.Hole, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.rotationZ = 0;
    this.rotationY = 0;
    this.rotationX = 0;
    this.scaleZ = 1;
    this.scaleY = 1;
    this.scaleX = 1;
    this.z = 0;
    this.y = 0;
    this.x = 0;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    this.shader = new prefab.HoleShader@20799();
    return this.shader;
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var matrix = I();
    // scale@4158
    matrix.scale(this.scaleX, this.scaleY, this.scaleZ);
    // rotate@4159
    matrix.rotate(this.rotationX * 3.141592653589793 / 180, this.rotationY * 3.141592653589793 / 180, this.rotationZ * 3.141592653589793 / 180);
    matrix._41 = this.x;
    matrix._42 = this.y;
    matrix._43 = this.z;
    var holeShader = this.shader;
    // getInverse@4173
    // load@4183
    holeShader.holeModelViewInverse__.load(matrix.getInverse(null));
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
    // copyFromDynamic@25288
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
    if (obj["rotationX"] != null) {
    }
    this.rotationX = 0;
    if (obj["rotationY"] != null) {
    }
    this.rotationY = 0;
    if (obj["rotationZ"] != null) {
    }
    this.rotationZ = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.x = obj.x;
    this.y = obj.y;
    this.z = obj.z;
    this.scaleX = obj.scaleX;
    this.scaleY = obj.scaleY;
    this.scaleZ = obj.scaleZ;
    this.rotationX = obj.rotationX;
    this.rotationY = obj.rotationY;
    this.rotationZ = obj.rotationZ;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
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
    if (this.rotationX != 0) {
      obj["rotationX"] = this.rotationX;
    }
    if (this.rotationY != 0) {
      obj["rotationY"] = this.rotationY;
    }
    if (this.rotationZ != 0) {
      obj["rotationZ"] = this.rotationZ;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@25291
    this.postCloneInit();
  }
}

