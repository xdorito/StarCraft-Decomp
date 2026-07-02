// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$PrefabFieldType extends hl.Enum {
  var PBool: other;
  var PDynamic: other;
  var PFloat: other;
  var PInt: other;
  var PString: other;
  var PUnknown: other;

  dynamic function PArray(): other {
    return PArray(reg0);
  }

  dynamic function PEnum(): other {
    return PEnum(reg0);
  }
}

class hrt.prefab.$Object3D extends hl.Class {
  var _: Bool;
  var tmpRelTransformMat: h3d.MatrixImpl;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Object3D.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Object3D.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.$Object3D.serializablePropsFields;
  }

  dynamic function getLocal3d(): h3d.scene.Object {
    // check@14
    var obj3d = if (hrt.prefab.$Object3D.check(prefab)) {
      prefab;
    } else {
      null;
    };
    if (obj3d != null) {
      return obj3d.local3d;
    }
    return null;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.visible = true;
    this.rotationZ = 0;
    this.rotationY = 0;
    this.rotationX = 0;
    this.scaleZ = 1;
    this.scaleY = 1;
    this.scaleX = 1;
    this.z = 0;
    this.y = 0;
    this.x = 0;
    this.local3d = null;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function roundSmall(): Float {
    var num = 10000;
    // math_round@16697
    var r = math_round(f * num) / num;
    return r;
    return f;
  }

  dynamic function makeTransform(): other {
    // getEulerAngles@4187
    var rot = mat.getEulerAngles();
    // roundSmall@4883
    var x = roundSmall(mat._41);
    // roundSmall@4883
    var y = roundSmall(mat._42);
    // roundSmall@4883
    var z = roundSmall(mat._43);
    var s.x = 0;
    var s.y = 0;
    var s.z = 0;
    // math_sqrt@15808
    s.x = math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13);
    // math_sqrt@15808
    s.y = math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23);
    // math_sqrt@15808
    s.z = math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33);
    s.x = s.x * -1;
    s.y = s.y * -1;
    s.z = s.z * -1;
    // roundSmall@4883
    var scaleX = roundSmall(s.x);
    // roundSmall@4883
    var scaleY = roundSmall(s.y);
    // roundSmall@4883
    var scaleZ = roundSmall(s.z);
    // roundSmall@4883
    var rotationX = roundSmall(rot.x * 180 / 3.141592653589793);
    // roundSmall@4883
    var rotationY = roundSmall(rot.y * 180 / 3.141592653589793);
    // roundSmall@4883
    var rotationZ = roundSmall(rot.z * 180 / 3.141592653589793);
    return {rotationX: rotationX, rotationY: rotationY, rotationZ: rotationZ, scaleX: scaleX, scaleY: scaleY, scaleZ: scaleZ, x: x, y: y, z: z};
  }
}

class hrt.prefab.l3d.$Trails extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Trails.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 36)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "startWidth", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "endWidth", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "lifetime", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useScale", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useMagnification", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[5] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "magnificationRefDist", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "useMinify", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[7] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "magnificationMaxDist", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[8] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "minSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[9] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "maxSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "uvMode", type: PEnum("hrt.prefab.l3d.UVMode")};
      alloc_array([missing expr], 36)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "uvStretch", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "uvRepeat", type: PEnum("hrt.prefab.l3d.UVRepeat")};
      alloc_array([missing expr], 36)[13] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "framerate", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useColor", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[15] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "constantSpeedX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "constantSpeedY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "constantSpeedZ", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[26] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 36)[29] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 36)[30] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[31] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 36)[35] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Trails.serializablePropsFields = <none>(alloc_array([missing expr], 36));
    }
    return hrt.prefab.l3d.$Trails.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debug = false;
    this.constantSpeedZ = 0;
    this.constantSpeedY = 0;
    this.constantSpeedX = 0;
    this.color = -1;
    this.useColor = false;
    this.framerate = 30;
    this.uvRepeat = [unknown enum variant];
    this.uvStretch = 1;
    this.uvMode = [unknown enum variant];
    this.maxSpeed = 1000;
    this.minSpeed = 10;
    this.magnificationMaxDist = 1000;
    this.useMinify = true;
    this.magnificationRefDist = 10;
    this.useMagnification = false;
    this.useScale = false;
    this.orientation = [unknown enum variant];
    this.lifetime = 1;
    this.endWidth = 0;
    this.startWidth = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.$Emitter extends hl.Class {
  var emitterParams: hl.types.ArrayObj;
  var instanceParams: hl.types.ArrayObj;
  var PARAMS: haxe.ds.StringMap;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Emitter.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Emitter.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.fx.$Emitter.serializablePropsFields;
  }
}

class hrt.prefab.l3d.$Constraint extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Constraint.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "object", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "target", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "positionOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 10)[3] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 10)[4] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 10)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Constraint.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.l3d.$Constraint.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.$Object2D extends hl.Class {
  var tmpPoint: h2d.col.PointImpl;
  var tmpMat: h2d.col.Matrix;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Object2D.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 14)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 14)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 14)[7] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 14)[8] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 14)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Object2D.serializablePropsFields = <none>(alloc_array([missing expr], 14));
    }
    return hrt.prefab.$Object2D.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.blendMode = [unknown enum variant];
    this.visible = true;
    this.rotation = 0;
    this.scaleY = 1;
    this.scaleX = 1;
    this.y = 0;
    this.x = 0;
    this.local2d = null;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function getLocal2d(): h2d.Object {
    // check@14
    var obj2d = if (hrt.prefab.$Object2D.check(prefab)) {
      prefab;
    } else {
      null;
    };
    if (obj2d != null) {
      return obj2d.local2d;
    }
    return null;
  }
}

class prefab.planet.props.$PropsSpawner extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.props.$PropsSpawner.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 48)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "version", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[1] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "countPerKm", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[2] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "minSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[3] = {defaultValue: 1.2, hasSetter: false, meta: new dynobj@10325(), name: "maxSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[4] = {defaultValue: 5000, hasSetter: false, meta: new dynobj@10325(), name: "maxDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blendingIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[6] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "blendingRange", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[7] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "bendNormalRange", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blendingSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flatBlendNormalIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flatBlendNormalSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[11] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[12] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "simulationRange", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[13] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "normalLOD", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "debugLoop", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "ground", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "grassThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "zOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[18] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "shipMinSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[19] = {defaultValue: 1.2, hasSetter: false, meta: new dynobj@10325(), name: "shipMaxSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[20] = {defaultValue: 25, hasSetter: false, meta: new dynobj@10325(), name: "shipCountPerKm", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[21] = {defaultValue: 5000, hasSetter: false, meta: new dynobj@10325(), name: "shipMaxDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "clusterMin", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "clusterMax", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[24] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "clusterSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "clusterWeights", type: null};
      alloc_array([missing expr], 48)[26] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "rotationUpOnly", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "forceDither", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[28] = {defaultValue: 0.9, hasSetter: false, meta: new dynobj@10325(), name: "ditherRange", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "liquid", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[30] = {defaultValue: 20, hasSetter: false, meta: new dynobj@10325(), name: "liquidOverlapHeight", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 48)[31] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 48)[32] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 48)[33] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[34] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[35] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[36] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[37] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[38] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[39] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[40] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 48)[41] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 48)[42] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 48)[43] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 48)[44] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 48)[45] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 48)[46] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 48)[47] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.props.$PropsSpawner.serializablePropsFields = <none>(alloc_array([missing expr], 48));
    }
    return prefab.planet.props.$PropsSpawner.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maskType = [unknown enum variant];
    this.liquidOverlapHeight = 20;
    this.liquid = false;
    this.ditherRange = 0.9;
    this.forceDither = false;
    this.rotationUpOnly = true;
    // alloc_array@333
    // <none>@334
    this.clusterWeights = <none>(alloc_array([missing expr], 0));
    this.clusterSize = 3;
    this.clusterMax = 1;
    this.clusterMin = 1;
    this.shipMaxDistance = 5000;
    this.shipCountPerKm = 25;
    this.shipMaxSize = 1.2;
    this.shipMinSize = 0.8;
    this.zOffset = 0;
    this.grassThreshold = 0;
    this.ground = false;
    this.normalLOD = 2;
    this.simulationRange = 200;
    this.steps = 10;
    this.flatBlendNormalSmoothness = 1;
    this.flatBlendNormalIntensity = 1;
    this.blendingSmoothness = 1;
    this.bendNormalRange = 50;
    this.blendingRange = 5;
    this.blendingIntensity = 1;
    this.maxDistance = 5000;
    this.maxSize = 1.2;
    this.minSize = 0.8;
    this.countPerKm = 100;
    this.version = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class prefab.planet.$HierarchicalSphere extends hl.Class {
  var SURFACE_DENSITY: Float;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.$HierarchicalSphere.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 20)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "SPHERE", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "OCCLUSION", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG_SPIDER", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 20)[13] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 20)[14] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 20)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.$HierarchicalSphere.serializablePropsFields = <none>(alloc_array([missing expr], 20));
    }
    return prefab.planet.$HierarchicalSphere.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.OCCLUSION = false;
    this.SPHERE = true;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class prefab.planet.water.$UnderWater extends hl.Class {
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.water.$UnderWater.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.water.$UnderWater.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return prefab.planet.water.$UnderWater.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$WorldScan extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$WorldScan.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$WorldScan.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return prefab.$WorldScan.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.$Reference extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Reference.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["doc"] = "
		How the reference can be edited in the editor
	";
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "editMode", type: PEnum("hrt.prefab.EditMode")};
      new dynobj@10325()["doc"] = "
		List of all the properties that differs between this reference
		and the original prefab data. Use the format defined by
		hrt.prefab.Diff.diffPrefab
	";
      alloc_array([missing expr], 19)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "overrides", type: [unknown enum variant]};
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
      hrt.prefab.$Reference.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.$Reference.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.overrides = null;
    this.editMode = [unknown enum variant];
    this.refInstanceVersion = -1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.$RenderProps extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$RenderProps.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "isDefault", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.$RenderProps.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.$RenderProps.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.isDefault = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.animgraph.$AnimGraph extends hl.Class {
  var customResolverProvider: Function;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.animgraph.$AnimGraph.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "animFolder", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.animgraph.$AnimGraph.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.animgraph.$AnimGraph.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.nodeIdCount = 0;
    // alloc_array@333
    // <none>@334
    this.parameters = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.nodes = <none>(alloc_array([missing expr], 0));
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }
}

class prefab.planet.$PlanetGen extends hl.Class {
  var MAP_GROUPS: hl.types.ArrayBytes_Int;
  var AFFIX_GROUPS: hl.types.ArrayBytes_Int;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.$PlanetGen.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "select", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 22)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "seed", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "gradient", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "attribute", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "poiPositions", type: [unknown enum variant]};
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
      prefab.planet.$PlanetGen.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return prefab.planet.$PlanetGen.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // random@386
    this.seed = random(1048576);
    // alloc_array@333
    // <none>@334
    this.select = <none>(alloc_array([missing expr], 0));
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$TemporalBloom extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$TemporalBloom.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 15)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "downScaleCount", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "threshold", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "maxValue", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "useTemporalFilter", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "temporalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 15)[8] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 15)[9] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 15)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$TemporalBloom.serializablePropsFields = <none>(alloc_array([missing expr], 15));
    }
    return hrt.prefab.rfx.$TemporalBloom.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.tonemap = new hrt.prefab.rfx.BloomTonemap@15539();
    this.upScale = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DualFilterUp@28709(), null);
    this.downScale = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DualFilterDown@28698(), null);
    this.thresholdPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.Threshold@28720(), null);
    this.useTemporalFilter = true;
    this.intensity = 1;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$VolumetricLighting extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$VolumetricLighting.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 43)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "AFTER_FX", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[3] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[4] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: PEnum("hrt.prefab.rfx.VolumetricLightingMode")};
      alloc_array([missing expr], 43)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[7] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "blurDepthThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[9] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "endDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxCamDist", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "distanceOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ditheringIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[14] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "noiseLacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[16] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "noisePersistence", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseTurmoil", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseOctave", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogDensity", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogUseNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogHeightFalloff", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogEnvPower", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fogBottom", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[24] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "fogTop", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fogEnvColorMult", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[26] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "secondFogColor", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[27] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "secondFogUseNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[28] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "secondFogDensity", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[29] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "secondFogHeightFalloff", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[30] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "secondFogBottom", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[31] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "secondFogTop", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[32] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "emissiveColor", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[33] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "emissiveIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "offsetCamHeight", type: [unknown enum variant]};
      alloc_array([missing expr], 43)[35] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 43)[36] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 43)[37] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 43)[38] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 43)[39] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 43)[40] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 43)[41] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 43)[42] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$VolumetricLighting.serializablePropsFields = <none>(alloc_array([missing expr], 43));
    }
    return hrt.prefab.rfx.$VolumetricLighting.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.offsetCamHeight = false;
    this.emissiveIntensity = 0;
    this.emissiveColor = 16777215;
    this.secondFogTop = 50;
    this.secondFogBottom = 0;
    this.secondFogHeightFalloff = 5;
    this.secondFogDensity = 0;
    this.secondFogUseNoise = 1;
    this.secondFogColor = 16777215;
    this.fogEnvColorMult = 0;
    this.fogTop = 200;
    this.fogBottom = 0;
    this.fogEnvPower = 1;
    this.fogHeightFalloff = 1;
    this.fogUseNoise = 1;
    this.fogDensity = 1;
    this.noiseOctave = 1;
    this.noiseTurmoil = 1;
    this.noisePersistence = 0.5;
    this.noiseSharpness = 1;
    this.noiseLacunarity = 2;
    this.noiseScale = 1;
    this.ditheringIntensity = 1;
    this.distanceOpacity = 1;
    this.maxCamDist = 0;
    this.endDistance = 200;
    this.startDistance = 0;
    this.blurDepthThreshold = 10;
    this.blur = 0;
    this.mode = [unknown enum variant];
    this.steps = 10;
    this.color = 16777215;
    this.blend = "Alpha";
    this.AFTER_FX = false;
    this.intensity = 1;
    this.vshader = new hrt.prefab.rfx.VolumetricLightingShader@15739();
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
    this.upsamplingPass = new h3d.pass.ScreenFx@972(new h3d.shader.DepthAwareUpsampling@23951(), null);
    this.halfingDepthPass = new h3d.pass.ScreenFx@972(new h3d.shader.CheckerboardDepth@23888(), null);
    this.pass = new h3d.pass.ScreenFx@972(new h3d.shader.ScreenShader@973(), null);
  }
}

class prefab.planet.atmosphere.$AtmoCommonParams extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.atmosphere.$AtmoCommonParams.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: "assets/gfx/bluenoise.png", hasSetter: false, meta: new dynobj@10325(), name: "ditheringNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "atmosphereSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "atmosphereLightSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: 6, hasSetter: false, meta: new dynobj@10325(), name: "atmosphereInsideRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: 156, hasSetter: false, meta: new dynobj@10325(), name: "atmosphereOutsideRatio", type: [unknown enum variant]};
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
      prefab.planet.atmosphere.$AtmoCommonParams.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return prefab.planet.atmosphere.$AtmoCommonParams.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.atmosphereOutsideRatio = 156;
    this.atmosphereInsideRatio = 6;
    this.atmosphereLightSteps = 4;
    this.atmosphereSteps = 50;
    this.ditheringNoise = "assets/gfx/bluenoise.png";
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.$Material extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Material.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 15)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "wrapRepeat", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "diffuseMap", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "normalMap", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "specularMap", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "materialName", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mainPassName", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "refMatLib", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "overrides", type: PArray([unknown enum variant])};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 15)[8] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 15)[9] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 15)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Material.serializablePropsFields = <none>(alloc_array([missing expr], 15));
    }
    return hrt.prefab.$Material.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    if (this.filter == null) {
      // closure : filter@24660
      this.filter = this.filter;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.overrides = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = 1;
    0++;
    alloc_bytes(32)[0 << 3] = 1;
    0++;
    alloc_bytes(32)[0 << 3] = 1;
    0++;
    alloc_bytes(32)[0 << 3] = 1;
    0++;
    // allocF64@57
    this.color = allocF64(alloc_bytes(32), 4);
    this.wrapRepeat = false;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function hasOverride(): Bool {
    if (p._children != null) {
    }
    // closure : <none>@24690
    if ((c: hrt.prefab.Prefab) -> {
      // isOfType@387
      if (isOfType(c, hrt.prefab.$Material)) {
      }
      if (c.enabled) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@24691
    }
    // exists@15955
    if (exists(hrt.prefab.$Prefab.NULL_CHILDREN, (c: hrt.prefab.Prefab) -> {
      // isOfType@387
      if (isOfType(c, hrt.prefab.$Material)) {
      }
      if (c.enabled) {
      }
      return false;
    }.<none>)) {
      return true;
    }
    // getClass@15771
    if (getClass(p._parent) == hrt.prefab.$Object3D) {
      if (p._parent._children != null) {
      }
      // closure : <none>@24692
      if ((c: hrt.prefab.Prefab) -> {
        // isOfType@387
        if (isOfType(c, hrt.prefab.$Material)) {
        }
        if (c.enabled) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@24691
      }
      // exists@15955
      return exists(hrt.prefab.$Prefab.NULL_CHILDREN, (c: hrt.prefab.Prefab) -> {
        // isOfType@387
        if (isOfType(c, hrt.prefab.$Material)) {
        }
        if (c.enabled) {
        }
        return false;
      }.<none>);
    }
    return false;
  }
}

class hrt.prefab.$Shader extends hl.Class {
  var PASS_SELECT: <none>;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Shader.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 9)[2] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 9)[3] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 9)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Shader.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.$Shader.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.recursiveApply = true;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l2d.$Blur extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Blur.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "quality", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "gain", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "linear", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "image", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "zoom", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 13)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 13)[7] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 13)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Blur.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.l2d.$Blur.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.zoom = 1;
    this.linear = 0;
    this.gain = 1;
    this.quality = 1;
    this.radius = 1;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }
}

class hrt.shgraph.$ShaderGraph extends hl.Class {
  var shaderGraphCache: haxe.ds.StringMap;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.shgraph.$ShaderGraph.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 7)[0] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 7)[1] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 7)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.shgraph.$ShaderGraph.serializablePropsFields = <none>(alloc_array([missing expr], 7));
    }
    return hrt.shgraph.$ShaderGraph.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.parametersAvailable = new haxe.ds.IntMap@344();
    this.current_param_id = 0;
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.allParameters = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.cachedDef = null;
    // alloc_array@333
    // <none>@334
    this.variables = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.graphs = <none>(alloc_array([missing expr], 0));
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function setParamValue(variable: hxsl.TVar, value: Dynamic) {
    try {
      switch (variable.type.constructorIndex) {
        default:
          // setParamValue@21655
          shader.setParamValue(variable, value);
        case 5:
          var size = variable.type.0;
          if (size == 4) {
            if (value.length > 0) {
              if (value.length <= 0) {
              }
            }
            if (value.length > 1) {
              if (value.length <= 1) {
              }
            }
            if (value.length > 2) {
              if (value.length <= 2) {
              }
            }
            if (value.length > 3) {
              if (value.length <= 3) {
              }
            }
          } else {
            if (value.length > 0) {
              if (value.length <= 0) {
              }
            }
            if (value.length > 1) {
              if (value.length <= 1) {
              }
            }
            if (value.length > 2) {
              if (value.length <= 2) {
              }
            }
          }
        case 10:
      }
    }
  }

  dynamic function resolveDynamicType(inVars: hl.types.ArrayObj): other {
    var dynamicType = [unknown enum variant];
    while (inputTypes.length > 0) {
      if (inputTypes.length <= 0) {
        var t = null;
      }
      t = inputTypes.array[0];
      var i = 0;
      i++;
      if (inVars.length <= i) {
        var targetInput = null;
      }
      targetInput = inVars.array[i];
      if (targetInput == null) {
        // thrown@23
        throw thrown("More input types than inputs")
      }
      if (!targetInput.isDynamic) {
        continue;
      }
      if (t != null) {
        switch (t.constructorIndex) {
          default:
            // string@388
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Type " + string(t) + " is incompatible with Dynamic")
            if (dynamicType == null) {
              dynamicType = [unknown enum variant];
            }
          case 5:
            var size = t.0;
            var t1 = t.1;
            if (dynamicType == null) {
              dynamicType = t;
            }
            switch (dynamicType.constructorIndex) {
              case 3:
                dynamicType = dynamicType;
              case 5:
                var size2 = dynamicType.0;
                var t2 = dynamicType.1;
                if (t1 != t2) {
                  // thrown@23
                  throw thrown("Incompatible vectors types")
                }
                if (size2 > size) {
                }
                dynamicType = TVec(size2, t1);
            }
        }
      }
    }
    return dynamicType;
  }
}

class prefab.planet.clouds.$CloudsVolumeRendering extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.clouds.$CloudsVolumeRendering.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 16)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[1] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[2] = {defaultValue: 20, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[3] = {defaultValue: 20, hasSetter: false, meta: new dynobj@10325(), name: "roughSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[4] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "lightSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ditheringIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxDist", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[7] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 16)[9] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 16)[10] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 16)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.clouds.$CloudsVolumeRendering.serializablePropsFields = <none>(alloc_array([missing expr], 16));
    }
    return prefab.planet.clouds.$CloudsVolumeRendering.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.upsamplingPass = new h3d.pass.ScreenFx@972(new h3d.shader.DepthAwareUpsampling@23951(), null);
    this.halfingDepthPass = new h3d.pass.ScreenFx@972(new h3d.shader.CheckerboardDepth@23888(), null);
    this.blur = 5;
    this.maxDist = 0;
    this.ditheringIntensity = 1;
    this.lightSteps = 3;
    this.roughSteps = 20;
    this.steps = 20;
    this.size = 0.5;
    this.blend = "AlphaAdd";
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.$SubFX extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$SubFX.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "time", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		How the reference can be edited in the editor
	";
      alloc_array([missing expr], 22)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "editMode", type: PEnum("hrt.prefab.EditMode")};
      new dynobj@10325()["doc"] = "
		List of all the properties that differs between this reference
		and the original prefab data. Use the format defined by
		hrt.prefab.Diff.diffPrefab
	";
      alloc_array([missing expr], 22)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "overrides", type: [unknown enum variant]};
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
      hrt.prefab.fx.$SubFX.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.fx.$SubFX.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.selected = false;
    this.lock = false;
    this.hidden = false;
    // __constructor__@11779
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$Ship extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Ship.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 20)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "kind", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "thrust", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "damage", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 20)[13] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 20)[14] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 20)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Ship.serializablePropsFields = <none>(alloc_array([missing expr], 20));
    }
    return prefab.$Ship.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$Box extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Box.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Box.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.l3d.$Box.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$Spline extends hl.Class {
  var OLD_CLASS_POINT: <none>;
  var tmpPoint: h3d.VectorImpl;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Spline.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "sampleResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "showSpline", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "overlayGizmos", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "factorTanLengthEdition", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$Spline.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.l3d.$Spline.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.orphanHandles = <none>(alloc_array([missing expr], 0));
    this.handles = new haxe.ds.ObjectMap@347();
    this.tangentColor = -16777216;
    this.selectedPointColor = 16759304;
    this.pointColor = 16738740;
    this.lineColor = -16777216;
    this.tangentThickness = 1;
    this.handlesThickness = 4;
    this.lineThickness = 2;
    this.factorTanLengthEdition = 1;
    this.overlayGizmos = false;
    this.showSpline = true;
    this.shape = [unknown enum variant];
    this.sampleResolution = 16;
    this.loop = false;
    this.samples = null;
    // alloc_array@333
    // <none>@334
    this.points = <none>(alloc_array([missing expr], 0));
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class shiro.audio.$ParameterCurve extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (shiro.audio.$ParameterCurve.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 16)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "keyMode", type: null};
      alloc_array([missing expr], 16)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "keys", type: null};
      alloc_array([missing expr], 16)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "previewKeys", type: null};
      alloc_array([missing expr], 16)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendParam", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "remapPath", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "offset", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 16)[9] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 16)[10] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 16)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      shiro.audio.$ParameterCurve.serializablePropsFields = <none>(alloc_array([missing expr], 16));
    }
    return shiro.audio.$ParameterCurve.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6184
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.$CrashTest extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$CrashTest.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnLoad", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnInspector", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnMake", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnSync", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnUpdateInstance", type: [unknown enum variant]};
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
      hrt.prefab.$CrashTest.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.$CrashTest.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.crashOnUpdateInstance = false;
    this.crashOnSync = false;
    this.crashOnMake = false;
    this.crashOnInspector = false;
    this.crashOnLoad = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$Environment extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Environment.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[1] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "hdrMax", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 12, hasSetter: false, meta: new dynobj@10325(), name: "sampleBits", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "diffSize", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: 512, hasSetter: false, meta: new dynobj@10325(), name: "specSize", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ignoredSpecLevels", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "sourceMapPath", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "configName", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 26)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 26)[19] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 26)[20] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 26)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Environment.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return hrt.prefab.l3d.$Environment.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.ignoredSpecLevels = 1;
    this.specSize = 512;
    this.diffSize = 64;
    this.sampleBits = 12;
    this.rotation = 0;
    this.hdrMax = 10;
    this.power = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.$Billboard extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Billboard.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "IsAbsolute", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "LockX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "LockY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "LockZ", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.fx.$Billboard.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return hrt.prefab.fx.$Billboard.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.$Emitter2D extends hl.Class {
  var emitterParams: hl.types.ArrayObj;
  var instanceParams: hl.types.ArrayObj;
  var PARAMS: haxe.ds.StringMap;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Emitter2D.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 14)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 14)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 14)[7] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 14)[8] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 14)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Emitter2D.serializablePropsFields = <none>(alloc_array([missing expr], 14));
    }
    return hrt.prefab.fx.$Emitter2D.serializablePropsFields;
  }
}

class hrt.prefab.l2d.$Anim2D extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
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

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.loop = false;
    this.delayStart = 0;
    this.nbFrames = 30;
    this.fpsAnimation = 30;
    this.heightFrame = 10;
    this.widthFrame = 10;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.gpuemitter.$SpawnShader extends hl.Class {
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$SpawnShader.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 9)[2] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 9)[3] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 9)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$SpawnShader.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.fx.gpuemitter.$SpawnShader.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.gpuemitter.$CubeSpawn extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$CubeSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cubeEdge", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 10)[3] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 10)[4] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 10)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$CubeSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.fx.gpuemitter.$CubeSpawn.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.cubeEdge = 1;
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.gpuemitter.$SimulationShader extends hl.Class {
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$SimulationShader.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 9)[2] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 9)[3] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 9)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$SimulationShader.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.fx.gpuemitter.$SimulationShader.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.gpuemitter.$GravitySimulation extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$GravitySimulation.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "gravityX", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "gravityY", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "gravityZ", type: [unknown enum variant]};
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
      hrt.prefab.fx.gpuemitter.$GravitySimulation.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return hrt.prefab.fx.gpuemitter.$GravitySimulation.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.gravityZ = -1;
    this.gravityY = 0;
    this.gravityX = 0;
    // __constructor__@32271
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.gpuemitter.$OrbitSpeedSimulation extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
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

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.axisZ = 1;
    this.axisY = 0;
    this.axisX = 0;
    // __constructor__@32271
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.gpuemitter.$RandomColorSpawn extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$RandomColorSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color1", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color2", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 11)[4] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 11)[5] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 11)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$RandomColorSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return hrt.prefab.fx.gpuemitter.$RandomColorSpawn.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.color2 = -1;
    this.color1 = -1;
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.gpuemitter.$RelativeTransformSimulation extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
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

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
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
}

class hrt.prefab.fx.gpuemitter.$SphereSpawn extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$SphereSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "minRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 11)[4] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 11)[5] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 11)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$SphereSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return hrt.prefab.fx.gpuemitter.$SphereSpawn.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maxRadius = 1;
    this.minRadius = 0.2;
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.fx.gpuemitter.$TurbulenceSimulation extends hl.Class {
  var noiseTex: h3d.mat.Texture;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "octaves", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scrollSpeedX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "scrollSpeedY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "scrollSpeedZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "innerTurmoil", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "lacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "persistence", type: [unknown enum variant]};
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
      hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.fx.gpuemitter.$TurbulenceSimulation.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.persistence = 0.5;
    this.lacunarity = 2;
    this.innerTurmoil = 0;
    this.scrollSpeedZ = 0;
    this.scrollSpeedY = 0;
    this.scrollSpeedX = 1;
    this.noiseScale = 1;
    this.octaves = 2;
    this.intensity = 1;
    // __constructor__@32271
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l2d.$Flow extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Flow.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "width", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "height", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "vAlign", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "hAlign", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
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
      hrt.prefab.l2d.$Flow.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l2d.$Flow.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.hAlign = 0;
    this.vAlign = 0;
    this.height = 0;
    this.width = 0;
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l2d.$Gradient extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Gradient.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "gradient", type: null};
      alloc_array([missing expr], 17)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dx", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dy", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Gradient.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.l2d.$Gradient.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.gradient = getDefaultGradientData();
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l2d.$Particle2D extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Particle2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "paramsParticleGroup", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "isBurstEmit", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "burstParticleCount", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "initialBurstDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "burstDelay", type: [unknown enum variant]};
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
      hrt.prefab.l2d.$Particle2D.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.l2d.$Particle2D.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l2d.$Tile extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Tile.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "posX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "posY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sizeX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sizeY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[5] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "src", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dx", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "dy", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Tile.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.l2d.$Tile.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.sizeY = 1;
    this.sizeX = 1;
    this.posY = 0;
    this.posX = 0;
    // __constructor__@23701
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$Border extends hl.Class {
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Border.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Border.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.prefab.rfx.$Border.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$GameController extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$GameController.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 31)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "moveSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "zOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "followGround", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "cameraFollowGround", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "startFullScreen", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[5] = {defaultValue: "idle", hasSetter: false, meta: new dynobj@10325(), name: "animIdle", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[6] = {defaultValue: "walk", hasSetter: false, meta: new dynobj@10325(), name: "animMove", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[7] = {defaultValue: "jump", hasSetter: false, meta: new dynobj@10325(), name: "animJump", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[8] = {defaultValue: "fall", hasSetter: false, meta: new dynobj@10325(), name: "animFall", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[9] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "animSmooth", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "jumpPower", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "jumpPowerHold", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "jumpPowerHoldTime", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[13] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "gravity", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$GameController.serializablePropsFields = <none>(alloc_array([missing expr], 31));
    }
    return hrt.prefab.l3d.$GameController.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.gravity = 50;
    this.jumpPowerHoldTime = 0;
    this.jumpPowerHold = 0;
    this.jumpPower = 0;
    this.animSmooth = 0.2;
    this.animFall = "fall";
    this.animJump = "jump";
    this.animMove = "walk";
    this.animIdle = "idle";
    this.startFullScreen = true;
    this.cameraFollowGround = true;
    this.followGround = true;
    this.zOffset = 0;
    this.moveSpeed = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$Instance extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Instance.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Instance.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.l3d.$Instance.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$LocalVolumetricLighting extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$LocalVolumetricLighting.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "shape", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "coneTipRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "cubeRoundCorner", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogDensity", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[4] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "showBounds", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$LocalVolumetricLighting.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.l3d.$LocalVolumetricLighting.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.showBounds = false;
    this.color = 16777215;
    this.fogDensity = 1;
    this.cubeRoundCorner = 0;
    this.coneTipRadius = 0.5;
    this.shape = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$MeshSpray extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$MeshSpray.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "split", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "binaryStorage", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editChildren", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "sources", type: PArray([unknown enum variant])};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$MeshSpray.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return hrt.prefab.l3d.$MeshSpray.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.clearBinaryMeshes = true;
    this.editChildren = false;
    this.binaryStorage = false;
    // __constructor__@33415
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$Particles3D extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Particles3D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "data", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$Particles3D.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$Particles3D.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$PrefabSpray extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$PrefabSpray.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "sources", type: PArray([unknown enum variant])};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$PrefabSpray.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$PrefabSpray.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@33415
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$SplineMeshSpawner extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$SplineMeshSpawner.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 17)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$SplineMeshSpawner.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.l3d.$SplineMeshSpawner.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.spline = null;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.l3d.$Text3D extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Text3D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 25)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[1] = {defaultValue: 12, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[2] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "cutoff", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[3] = {defaultValue: 0.03125, hasSetter: false, meta: new dynobj@10325(), name: "smoothing", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "letterSpacing", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "align", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "pathFont", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[7] = {defaultValue: "Empty string", hasSetter: false, meta: new dynobj@10325(), name: "contentText", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 25)[18] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 25)[19] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 25)[24] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Text3D.serializablePropsFields = <none>(alloc_array([missing expr], 25));
    }
    return hrt.prefab.l3d.$Text3D.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    if (this.loadFont == null) {
      // closure : loadFont@33572
      this.loadFont = this.loadFont;
    }
    if (this.loadText == null) {
      // closure : loadText@33573
      this.loadText = this.loadText;
    }
    this.contentText = "Empty string";
    this.align = 0;
    this.letterSpacing = 0;
    this.smoothing = 0.03125;
    this.cutoff = 0.5;
    this.size = 12;
    this.color = 16777215;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function defaultLoadFont(size: Int, cutoff: Float, smoothing: Float): h2d.Font {
    return null;
  }

  dynamic function defaultLoadText(): <none> {
    return null;
  }
}

class hrt.prefab.l3d.$Trail extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Trail.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "data", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$Trail.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$Trail.serializablePropsFields;
  }
}

class hrt.prefab.pbr.$Anisotropy extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.pbr.$Anisotropy.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 16)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "direction", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "noiseFrequency", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensityFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "noiseIntensityPath", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "noiseDirectionPath", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationOffset", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 16)[9] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 16)[10] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 16)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.pbr.$Anisotropy.serializablePropsFields = <none>(alloc_array([missing expr], 16));
    }
    return hrt.prefab.pbr.$Anisotropy.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.rotationOffset = 0;
    this.noiseDirectionPath = null;
    this.noiseIntensityPath = null;
    this.intensityFactor = 1;
    this.noiseIntensity = 1;
    this.noiseFrequency = 0;
    this.direction = 0;
    this.intensity = 0;
    this.mode = "Flat";
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$Bloom extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Bloom.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 15)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "threshold", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "saturation", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blurLinear", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 15)[8] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 15)[9] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 15)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Bloom.serializablePropsFields = <none>(alloc_array([missing expr], 15));
    }
    return hrt.prefab.rfx.$Bloom.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.blurQuality = 1;
    this.intensity = 1;
    this.tonemap = new hrt.prefab.rfx.BloomTonemap@15539();
    this.bloomBlur = new h3d.pass.Blur@1219(null, null, null, null);
    this.bloomPass = new h3d.pass.ScreenFx@972(new hrt.shader.Bloom@28127(), null);
  }
}

class hrt.prefab.rfx.$ChromaticAberration extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$ChromaticAberration.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "opacity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "softness", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 13)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 13)[7] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 13)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$ChromaticAberration.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.rfx.$ChromaticAberration.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.ChromaticAberrationShader@28165(), null);
    this.softness = 0.2;
    this.radius = 1;
    this.intensity = 1;
    this.opacity = 1;
    this.DEBUG = false;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$CloudShadow extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$CloudShadow.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 14)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "opacity", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "speed", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "angle", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texturePath", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "distort", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 14)[7] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 14)[8] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 14)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$CloudShadow.serializablePropsFields = <none>(alloc_array([missing expr], 14));
    }
    return hrt.prefab.rfx.$CloudShadow.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.scale = 1;
    this.opacity = 1;
    this.dlwc = new hrt.prefab.rfx.DirLightWithClouds@28196();
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$ColorGrading extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$ColorGrading.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texturePath", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 11)[4] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 11)[5] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 11)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$ColorGrading.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return hrt.prefab.rfx.$ColorGrading.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.intensity = 1;
    this.size = 16;
    this.customLutsBlend = null;
    this.tonemap = new hrt.prefab.rfx.ColorGradingTonemap@28255();
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$Distortion extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Distortion.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "amount", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 9)[2] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 9)[3] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 9)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Distortion.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.rfx.$Distortion.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.amount = 1;
    this.tonemap = new hrt.prefab.rfx.DistortionTonemap@28377();
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$KuwaharaFilter extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$KuwaharaFilter.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startDist", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "endDist", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "endOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 13)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 13)[7] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 13)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$KuwaharaFilter.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.rfx.$KuwaharaFilter.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.KuwaharaShader@28484(), null);
    this.endOpacity = 1;
    this.startOpacity = 0;
    this.endDist = 100;
    this.startDist = 0;
    this.radius = 4;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.rfx.$Refraction extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Refraction.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Refraction.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.prefab.rfx.$Refraction.serializablePropsFields;
  }
}

class hrt.prefab.rfx.$Sao extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Sao.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "samples", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "bias", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "microIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "useWorldUV", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "noiseTexturePath", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "USE_START_FADE", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startFadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[13] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "startFadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "USE_FADE", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[15] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "fadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[16] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "fadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "useScalableBias", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 26)[19] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 26)[20] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 26)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Sao.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return hrt.prefab.rfx.$Sao.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.saoMergePass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.SaoMerge@28607(), null);
    this.saoCopy = new h3d.pass.Copy@16510();
    this.saoBlur = new h3d.pass.Blur@1219(null, null, null, null);
    this.fadeEnd = 200;
    this.fadeStart = 100;
    this.USE_FADE = false;
    this.startFadeEnd = 50;
    this.startFadeStart = 0;
    this.USE_START_FADE = false;
    this.microIntensity = 1;
    this.intensity = 1;
    this.noiseScale = 1;
    this.blurQuality = 1;
    this.size = 1;
  }
}

class hrt.prefab.rfx.$Vignetting extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Vignetting.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "alpha", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "softness", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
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
      hrt.prefab.rfx.$Vignetting.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return hrt.prefab.rfx.$Vignetting.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.radius = 1;
    this.alpha = 1;
    this.color = 16777215;
    this.vignettingPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.VignettingShader@28792(), null);
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.vlm.$LightProbe extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.vlm.$LightProbe.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 33)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fadeDist", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "fadeMode", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "shape", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texturePath", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[5] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "hdrMax", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "bounce", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "emissive", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[10] = {defaultValue: 12, hasSetter: false, meta: new dynobj@10325(), name: "sampleBits", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[11] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "diffSize", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[12] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "specSize", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[13] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "ignoredSpecLevels", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "debugDisplay", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[15] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "sphereRadius", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[24] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[25] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 33)[26] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 33)[27] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[30] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[31] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 33)[32] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.vlm.$LightProbe.serializablePropsFields = <none>(alloc_array([missing expr], 33));
    }
    return hrt.prefab.vlm.$LightProbe.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.sphereRadius = 0.5;
    this.debugDisplay = true;
    this.ignoredSpecLevels = 2;
    this.specSize = 64;
    this.diffSize = 16;
    this.sampleBits = 12;
    this.power = 1;
    this.emissive = 1;
    this.bounce = 1;
    this.rotation = 0;
    this.hdrMax = 10;
    this.texturePath = null;
    this.shape = "Cube";
    this.fadeMode = "Linear";
    this.fadeDist = 0;
    this.mode = "Texture";
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.vlm.$VolumetricLightmap extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.vlm.$VolumetricLightmap.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 25)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "voxelsize_x", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "voxelsize_y", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "voxelsize_z", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "strength", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "order", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useWorldAlignedProbe", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "displaySH", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[7] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "resolution", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 25)[18] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 25)[19] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 25)[24] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.vlm.$VolumetricLightmap.serializablePropsFields = <none>(alloc_array([missing expr], 25));
    }
    return hrt.prefab.vlm.$VolumetricLightmap.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.useGPU = true;
    this.resolution = 16;
    this.displaySH = false;
    this.useWorldAlignedProbe = false;
    this.order = 1;
    this.strength = 1;
    this.voxelsize_z = 1;
    this.voxelsize_y = 1;
    this.voxelsize_x = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$DitherBlend extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$DitherBlend.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "range", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "start", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: null};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 11)[4] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 11)[5] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 11)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$DitherBlend.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return prefab.$DitherBlend.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.start = 0;
    this.range = 0.5;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$EyeSparkle extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$EyeSparkle.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 15)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "pointOffsetX", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "pointOffsetY", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "pointScaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "pointScaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 15)[8] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 15)[9] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 15)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$EyeSparkle.serializablePropsFields = <none>(alloc_array([missing expr], 15));
    }
    return prefab.$EyeSparkle.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.pointScaleY = 1;
    this.pointScaleX = 1;
    this.pointOffsetY = 0;
    this.pointOffsetX = 0;
    this.power = 1;
    this.scale = 1;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$GravitySimulation extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$GravitySimulation.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "usePlanetGravity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "gravityX", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "gravityY", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "gravityZ", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 13)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 13)[7] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 13)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$GravitySimulation.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return prefab.$GravitySimulation.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.usePlanetGravity = false;
    // __constructor__@32279
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$GroundDistortion extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$GroundDistortion.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 15)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "startDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "endDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "endIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "speed", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texture", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: null};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 15)[8] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 15)[9] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 15)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$GroundDistortion.serializablePropsFields = <none>(alloc_array([missing expr], 15));
    }
    return prefab.$GroundDistortion.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.scale = 1;
    this.speed = 1;
    this.endIntensity = 1;
    this.startIntensity = 0;
    this.endDistance = 1;
    this.startDistance = 0.5;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$Hole extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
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

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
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
}

class prefab.$LensFlare extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$LensFlare.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 27)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "threshold", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ghostSpacing", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ghostCount", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ghostIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[4] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "chromaticAberrationIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "haloIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "haloRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "haloThickness", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "aspectRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurRadiusBefore", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurRadiusAfter", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[11] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "textureScale", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "staticTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "staticTextureScale", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "staticTextureIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "radialTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radialTextureScale", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radialTextureIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[18] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "radialDisturb", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[19] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 27)[20] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 27)[21] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[22] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 27)[26] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$LensFlare.serializablePropsFields = <none>(alloc_array([missing expr], 27));
    }
    return prefab.$LensFlare.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.radialDisturb = 0.1;
    this.radialTextureIntensity = 1;
    this.radialTextureScale = 1;
    this.staticTextureIntensity = 1;
    this.staticTextureScale = 1;
    this.textureScale = 0.5;
    this.blurRadiusAfter = 1;
    this.blurRadiusBefore = 1;
    this.aspectRatio = 1;
    this.haloThickness = 1;
    this.haloRadius = 1;
    this.haloIntensity = 1;
    this.chromaticAberrationIntensity = 10;
    this.ghostIntensity = 1;
    this.ghostCount = 1;
    this.ghostSpacing = 1;
    this.threshold = 1;
    this.blurPass = new h3d.pass.Blur@1219(null, null, null, null);
  }
}

class prefab.$LensFlareObject extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$LensFlareObject.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      prefab.$LensFlareObject.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.$LensFlareObject.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.color = -1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$LightScattering extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$LightScattering.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 27)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[1] = {defaultValue: 0.9, hasSetter: false, meta: new dynobj@10325(), name: "decay", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[2] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "samples", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[4] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "borderFadeMin", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[5] = {defaultValue: 0.75, hasSetter: false, meta: new dynobj@10325(), name: "borderFadeMax", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "ditheringIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[8] = {defaultValue: 1000000, hasSetter: false, meta: new dynobj@10325(), name: "camFadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[9] = {defaultValue: 10000000, hasSetter: false, meta: new dynobj@10325(), name: "camFadeEnd", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 27)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 27)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 27)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[19] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 27)[20] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 27)[21] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[22] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 27)[26] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$LightScattering.serializablePropsFields = <none>(alloc_array([missing expr], 27));
    }
    return prefab.$LightScattering.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.camFadeEnd = 10000000;
    this.camFadeStart = 1000000;
    this.ditheringIntensity = 1;
    this.DEBUG = false;
    this.borderFadeMax = 0.75;
    this.borderFadeMin = 0.5;
    this.blur = 0;
    this.samples = 10;
    this.decay = 0.9;
    this.intensity = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$Material extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Material.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "referenceBase", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tilingBase", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "referenceR", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tilingR", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "referenceG", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tilingG", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "referenceB", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tilingB", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "maskMode", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "layerMask", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maskScale", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "wrapRepeat", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "diffuseMap", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "normalMap", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "specularMap", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "materialName", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mainPassName", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "refMatLib", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "overrides", type: PArray([unknown enum variant])};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 26)[19] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 26)[20] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 26)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Material.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return prefab.$Material.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maskScale = 1;
    this.maskMode = "VertexColor";
    this.tilingB = 1;
    this.tilingG = 1;
    this.tilingR = 1;
    this.tilingBase = 1;
    // __constructor__@24678
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$NoiseGenerator extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$NoiseGenerator.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 32)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "debug", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "seed", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "channels", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "normals", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "contrast", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "brightness", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "repeat", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[9] = {defaultValue: 512, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "octaves", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[11] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "persist", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[12] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "lacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[13] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "gain", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[14] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "offset", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "turbulence", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "turbulenceScale", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "inverse", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 32)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 32)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[24] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 32)[25] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 32)[26] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 32)[27] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 32)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 32)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 32)[30] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 32)[31] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$NoiseGenerator.serializablePropsFields = <none>(alloc_array([missing expr], 32));
    }
    return prefab.$NoiseGenerator.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debug = true;
    // __constructor__@31591
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$PropsMaskPolygon extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$PropsMaskPolygon.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      prefab.$PropsMaskPolygon.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.$PropsMaskPolygon.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@20963
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$Sao extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Sao.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "samples", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "bias", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "microIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "useWorldUV", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "noiseTexturePath", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "USE_START_FADE", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startFadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[13] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "startFadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "USE_FADE", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[15] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "fadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[16] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "fadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "useScalableBias", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 26)[19] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 26)[20] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 26)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Sao.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return prefab.$Sao.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@34690
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$SplineObjectSpawner extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$SplineObjectSpawner.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 27)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "paths", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 27)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "maxObjects", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "speed", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cooldown", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cooldownRandom", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[6] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "sampleResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "showSpline", type: null};
      alloc_array([missing expr], 27)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "overlayGizmos", type: null};
      alloc_array([missing expr], 27)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "factorTanLengthEdition", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 27)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 27)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 27)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 27)[19] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 27)[20] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 27)[21] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[22] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 27)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 27)[26] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$SplineObjectSpawner.serializablePropsFields = <none>(alloc_array([missing expr], 27));
    }
    return prefab.$SplineObjectSpawner.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maxObjects = 0;
    // alloc_array@333
    // <none>@334
    this.paths = <none>(alloc_array([missing expr], 0));
    // __constructor__@28252
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$WaterPolygon extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$WaterPolygon.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 33)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "colorGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[1] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "roughness", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "metalness", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[3] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "opacityPower", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[4] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "minOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[5] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "maxDepth", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "normalMap", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveScale", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "secondWaveScale", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "secondWaveRotate", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "secondWaveSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[13] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "depthOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[14] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "distortion", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[15] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[24] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[25] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 33)[26] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 33)[27] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[30] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[31] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 33)[32] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$WaterPolygon.serializablePropsFields = <none>(alloc_array([missing expr], 33));
    }
    return prefab.$WaterPolygon.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.distortion = 0.5;
    this.depthOffset = 0.1;
    this.waveSpeed = 1;
    this.waveScale = 1;
    this.waveIntensity = 1;
    this.normalMap = null;
    this.maxDepth = 5;
    this.minOpacity = 0.3;
    this.opacityPower = 5;
    this.metalness = 0;
    this.roughness = 0.1;
    // __constructor__@20963
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$Wear extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Wear.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "contrast", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "wearAmount", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "occlusionMult", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "occlusionPow", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "occlusionStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cavityMult", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cavityPow", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cavityStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "wearRoughness", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "wearMetallic", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "wearGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "tex", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      prefab.$Wear.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return prefab.$Wear.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.noiseTiling = 1;
    this.cavityStrength = 1;
    this.cavityPow = 1;
    this.cavityMult = 1;
    this.occlusionStrength = 1;
    this.occlusionPow = 1;
    this.occlusionMult = 1;
    this.wearAmount = 1;
    this.contrast = 1;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }
}

class prefab.$ZDecal extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$ZDecal.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "zColor", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "range", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "smoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      prefab.$ZDecal.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return prefab.$ZDecal.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.smoothness = 1;
    this.range = 1;
    this.zColor = 16777215;
    // __constructor__@20963
    __constructor__(this, parent, contextShared);
  }
}

class prefab.fx.$Swarm extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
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

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@27963
    __constructor__(this, parent, contextShared);
  }
}

class prefab.planet.props.$RandomProp extends hl.Class {
  var debugTags: <none>;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.props.$RandomProp.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "category", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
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
      prefab.planet.props.$RandomProp.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return prefab.planet.props.$RandomProp.serializablePropsFields;
  }

  dynamic function createRandomConfig(planetTags: Int): other {
    var choices = new haxe.ds.StringMap@137();
    var categories = $Data.randomProp.all;
    while (categories.length > 0) {
      reg10++;
      if (categories.length <= 0) {
        var category = null;
      }
      category = categories.array[0];
      while (category.sizes.length > 0) {
        reg11++;
        if (category.sizes.length <= 0) {
          var size = null;
        }
        size = category.sizes.array[0];
        if (planetTags == 0) {
          var filter = size.choices;
        }
        // alloc_array@333
        // <none>@334
        while (size.choices.length > 0) {
          if (size.choices.length <= 0) {
          }
          0++;
          if (size.choices.array[0].tags != 0) {
          }
          if (size.choices.array[0].tags && planetTags != 0) {
            // push@64
          }
        }
        filter = <none>(alloc_array([missing expr], 0));
        if (filter.length > 0) {
          // __add__@21
          // __add__@21
          if (_Data.$RandomProp_sizes_size_Impl_.NAMES.length <= size.size) {
          }
          // __add__@21
          if (random == null) {
            // random@386
          }
          random.seed = 36969 * random.seed && 65535 + random.seed >> 16;
          random.seed2 = 18000 * random.seed2 && 65535 + random.seed2 >> 16;
          if (filter.length <= random.seed << 16 + random.seed2 && 1073741823 % filter.length) {
          }
          // set@533
          choices.set("" + category.category + "." + _Data.$RandomProp_sizes_size_Impl_.NAMES.array[size.size], filter.array[random.seed << 16 + random.seed2 && 1073741823 % filter.length]);
        }
      }
    }
    return {choices: choices, random: random, tags: planetTags};
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }
}

class prefab.planet.atmosphere.$AtmosphereRendering extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.atmosphere.$AtmosphereRendering.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blend", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[1] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "textureSize", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "bakeSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "bakeLightSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blurBake", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "indirectPower", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "groundIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "debugIndirect", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.atmosphere.$AtmosphereRendering.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return prefab.planet.atmosphere.$AtmosphereRendering.serializablePropsFields;
  }

  dynamic function bake(ctx: h3d.scene.RenderContext, atmoObject: prefab.planet.atmosphere.AtmosphereObject, tex: h3d.mat.Texture) {
    var customCamera = new h3d.Camera@693(null, null, null, null, null, null);
    var pass = atmoObject.material.passes;
    var sh = [missing expr];
    customCamera = new h3d.Camera@693(0, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 1, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(1, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 2, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(2, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 3, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(3, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 4, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(4, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    // pushTarget@2552
    pushTarget(ctx.engine, tex, 5, null, null);
    // clear@2560
    ctx.engine.clear(0, null, null);
    // setCubeMap@4120
    customCamera.setCubeMap(5, null);
    // update@4123
    customCamera.update();
    // getInverseViewProj@4113
    bakePass.shader.camMatrix__ = customCamera.getInverseViewProj();
    // render@6564
    bakePass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    bakePass.shader.camMatrix__ = null;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debugIndirect = "None";
    this.groundIntensity = 1;
    this.indirectPower = 1;
    this.blurBake = 0;
    this.bakeLightSteps = 3;
    this.bakeSteps = 3;
    this.blur = 0;
    this.textureSize = 0.5;
    this.blend = "Alpha";
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class prefab.planet.atmosphere.AtmoCommonParams extends hrt.prefab.Prefab {
  var ditheringNoise: <none>;
  var atmosphereSteps: Int;
  var atmosphereLightSteps: Int;
  var atmosphereInsideRatio: Float;
  var atmosphereOutsideRatio: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.atmosphere.$AtmoCommonParams.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: "assets/gfx/bluenoise.png", hasSetter: false, meta: new dynobj@10325(), name: "ditheringNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "atmosphereSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "atmosphereLightSteps", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: 6, hasSetter: false, meta: new dynobj@10325(), name: "atmosphereInsideRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: 156, hasSetter: false, meta: new dynobj@10325(), name: "atmosphereOutsideRatio", type: [unknown enum variant]};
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
      prefab.planet.atmosphere.$AtmoCommonParams.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return prefab.planet.atmosphere.$AtmoCommonParams.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.planet.atmosphere.AtmoCommonParams, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.atmosphereOutsideRatio = 156;
    this.atmosphereInsideRatio = 6;
    this.atmosphereLightSteps = 4;
    this.atmosphereSteps = 50;
    this.ditheringNoise = "assets/gfx/bluenoise.png";
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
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
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
    if (obj["ditheringNoise"] != null) {
    }
    this.ditheringNoise = "assets/gfx/bluenoise.png";
    if (obj["atmosphereSteps"] != null) {
    }
    this.atmosphereSteps = 50;
    if (obj["atmosphereLightSteps"] != null) {
    }
    this.atmosphereLightSteps = 4;
    if (obj["atmosphereInsideRatio"] != null) {
    }
    this.atmosphereInsideRatio = 6;
    if (obj["atmosphereOutsideRatio"] != null) {
    }
    this.atmosphereOutsideRatio = 156;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.ditheringNoise = obj.ditheringNoise;
    this.atmosphereSteps = obj.atmosphereSteps;
    this.atmosphereLightSteps = obj.atmosphereLightSteps;
    this.atmosphereInsideRatio = obj.atmosphereInsideRatio;
    this.atmosphereOutsideRatio = obj.atmosphereOutsideRatio;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.ditheringNoise != "assets/gfx/bluenoise.png") {
      obj["ditheringNoise"] = this.ditheringNoise;
    }
    if (this.atmosphereSteps != 50) {
      obj["atmosphereSteps"] = this.atmosphereSteps;
    }
    if (this.atmosphereLightSteps != 4) {
      obj["atmosphereLightSteps"] = this.atmosphereLightSteps;
    }
    if (this.atmosphereInsideRatio != 6) {
      obj["atmosphereInsideRatio"] = this.atmosphereInsideRatio;
    }
    if (this.atmosphereOutsideRatio != 156) {
      obj["atmosphereOutsideRatio"] = this.atmosphereOutsideRatio;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
  }
}

class prefab.planet.clouds.$CloudsShadows extends hl.Class {
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.clouds.$CloudsShadows.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.clouds.$CloudsShadows.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return prefab.planet.clouds.$CloudsShadows.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.pass = new h3d.pass.ScreenFx@972(new h3d.shader.ScreenShader@973(), null);
    this.shader = new prefab.planet.clouds.CloudsShadowsShader@34269();
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }
}

class prefab.planet.props.$PropsColor extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.props.$PropsColor.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "category", type: PEnum("prefab.planet.props.Category")};
      alloc_array([missing expr], 12)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "gradient", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useAlpha", type: [unknown enum variant]};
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
      prefab.planet.props.$PropsColor.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return prefab.planet.props.$PropsColor.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.useAlpha = false;
    this.category = [unknown enum variant];
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }
}

class shaders.$CrystalShader extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (shaders.$CrystalShader.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 14)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mask", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "color2", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[3] = {defaultValue: 25, hasSetter: false, meta: new dynobj@10325(), name: "range", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tiling", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 14)[7] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 14)[8] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 14)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      shaders.$CrystalShader.serializablePropsFields = <none>(alloc_array([missing expr], 14));
    }
    return shaders.$CrystalShader.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.tiling = 1;
    this.range = 25;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }
}

class hrt.prefab.$Macros extends hl.Class {

  dynamic function enumOrNullByName(constr: <none>, params: hl.types.ArrayDyn, defValue: Dynamic): Dynamic {
    if (constr == null) {
      var value = null;
    } else {
      try {
        // createEnum@16345
        value = createEnum(e, constr, params);
      }
      if (true) {
        value = null;
      } else {
        throw value
      }
    }
    if (value == null) {
      if (defValue != null) {
        value = defValue;
      } else {
        // allEnums@16382
        var defaultConstructors = allEnums(e);
        // get_length@552
        if (defaultConstructors.get_length() > 0) {
          value = defaultConstructors.array(0);
        }
      }
    }
    return value;
  }

  dynamic function tryCopyInst(params: hl.types.ArrayObj, funcName: <none>, source: other): other {
    if (cl.toString() != null) {
      if (cl.toString().length == 5) {
        // string_compare@2484
      }
    }
    if (string_compare(cl.toString().bytes, "Array", cl.toString().length) != 0) {
      if (cl.toString() != null) {
        if (cl.toString().length == 6) {
          // string_compare@2484
        }
      }
      if (string_compare(cl.toString().bytes, "String", cl.toString().length) != 0) {
        // copy@78
        var name = cl.get().pack.copy();
        // push@64
        // toFieldExpr@30944
        // alloc_array@333
        // alloc_array@333
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = toFieldExpr(name, null);
        // <none>@334
        // alloc_array@333
        // <none>@334
        alloc_array([missing expr], 1)[0] = {expr: {expr: ECall({expr: EField({expr: EField({expr: EConst(CIdent("std")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3561, min: 3558}}, "Type", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3566, min: 3558}}, "createEmptyInstance", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3586, min: 3558}}, <none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3596, min: 3558}}, isFinal: false, isStatic: false, meta: <none>(alloc_array([missing expr], 0)), name: "tmp", namePos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3555, min: 3552}, type: null};
        // <none>@334
        alloc_array([missing expr], 3)[0] = {expr: EVars(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3597, min: 3548}};
        // alloc_array@333
        // <none>@334
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = source;
        // <none>@334
        alloc_array([missing expr], 3)[1] = {expr: EMeta({name: ":privateAccess", params: <none>(alloc_array([missing expr], 0)), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3620, min: 3605}}, {expr: ECall({expr: EField({expr: EConst(CIdent("tmp")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3624, min: 3621}}, funcName, [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3634, min: 3621}}, <none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3646, min: 3621}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3646, min: 3605}};
        alloc_array([missing expr], 3)[2] = {expr: EConst(CIdent("tmp")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3658, min: 3655}};
        // <none>@334
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = {expr: EConst(CIdent("null")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3692, min: 3688}};
        // <none>@334
        alloc_array([missing expr], 1)[0] = {expr: EIf({expr: EBinop([unknown enum variant], source, {expr: EConst(CIdent("null")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3537, min: 3533}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3537, min: 3521}}, {expr: EBlock(<none>(alloc_array([missing expr], 3))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3667, min: 3539}}, {expr: EBlock(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3701, min: 3679}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3701, min: 3515}};
        // <none>@334
        return {expr: EBlock(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3708, min: 3507}};
      }
    }
    return null;
  }
}

class hrt.animgraph.Parameter {
  var name: <none>;
  var defaultValue: Float;
  var runtimeValue: Float;

  static function __constructor__(_: hrt.animgraph.Parameter) {
    this.runtimeValue = 0;
    this.defaultValue = 0;
    this.name = null;
  }

  function copyFromDynamic(_: Dynamic) {
    this.name = obj["name"];
    if (obj["defaultValue"] != null) {
    }
    this.defaultValue = 0;
  }

  function copyFromOther(_: hrt.animgraph.Parameter) {
    this.name = obj.name;
    this.defaultValue = obj.defaultValue;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    if (this.name != null) {
      obj["name"] = this.name;
    }
    if (this.defaultValue != 0) {
      obj["defaultValue"] = this.defaultValue;
    }
    return obj;
  }

  function postCloneInit() {}
}

class hrt.animgraph.BlendSpacePoint {
  var x: Float;
  var y: Float;
  var speed: Float;
  var animPath: <none>;
  var keepSync: Bool;

  static function __constructor__(x: hrt.animgraph.BlendSpacePoint, y: other, speed: other, animPath: other, keepSync: <none>, _: other) {
    this.keepSync = true;
    this.animPath = null;
    this.speed = 1;
    this.y = 0;
    this.x = 0;
    if (x != null) {
      this.x = x;
    }
    if (y != null) {
      this.y = y;
    }
    if (speed != null) {
      this.speed = speed;
    }
    if (animPath != null) {
      this.animPath = animPath;
    }
    if (keepSync != null) {
      this.keepSync = keepSync;
    }
  }

  function copyFromDynamic(_: Dynamic) {
    if (obj["x"] != null) {
    }
    this.x = 0;
    if (obj["y"] != null) {
    }
    this.y = 0;
    if (obj["speed"] != null) {
    }
    this.speed = 1;
    this.animPath = obj["animPath"];
    if (obj["keepSync"] != null) {
    }
    this.keepSync = true;
  }

  function copyFromOther(_: hrt.animgraph.BlendSpacePoint) {
    this.x = obj.x;
    this.y = obj.y;
    this.speed = obj.speed;
    this.animPath = obj.animPath;
    this.keepSync = obj.keepSync;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    if (this.x != 0) {
      obj["x"] = this.x;
    }
    if (this.y != 0) {
      obj["y"] = this.y;
    }
    if (this.speed != 1) {
      obj["speed"] = this.speed;
    }
    if (this.animPath != null) {
      obj["animPath"] = this.animPath;
    }
    if (this.keepSync != true) {
      obj["keepSync"] = this.keepSync;
    }
    return obj;
  }

  function postCloneInit() {}
}

class hrt.prefab.CurveHandle {
  var dv: Float;
  var dt: Float;

  static function __constructor__(t: hrt.prefab.CurveHandle, v: Float, _: Float) {
    this.dt = -1;
    this.dv = -1;
    this.dt = t;
    this.dv = v;
  }

  function copyFromDynamic(_: Dynamic) {
    if (obj["dv"] != null) {
    }
    this.dv = -1;
    if (obj["dt"] != null) {
    }
    this.dt = -1;
  }

  function copyFromOther(_: hrt.prefab.CurveHandle) {
    this.dv = obj.dv;
    this.dt = obj.dt;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    if (this.dv != -1) {
      obj["dv"] = this.dv;
    }
    if (this.dt != -1) {
      obj["dt"] = this.dt;
    }
    return obj;
  }

  function postCloneInit() {}
}

class hrt.prefab.CurveKey {
  var time: Float;
  var value: Float;
  var mode: Int;
  var prevHandle: hrt.prefab.CurveHandle;
  var nextHandle: hrt.prefab.CurveHandle;

  static function __constructor__(_: hrt.prefab.CurveKey) {
    this.mode = 0;
    this.value = -1;
    this.time = -1;
  }

  function copyFromDynamic(_: Dynamic) {
    if (obj["time"] != null) {
    }
    this.time = -1;
    if (obj["value"] != null) {
    }
    this.value = -1;
    if (obj["mode"] != null) {
    }
    this.mode = 0;
    if (obj["prevHandle"] != null) {
      // createEmptyInstance@16346
      var tmp = createEmptyInstance(hrt.prefab.$CurveHandle);
      // copyFromDynamic@6170
      tmp.copyFromDynamic(obj["prevHandle"]);
    }
    this.prevHandle = null;
    if (obj["nextHandle"] != null) {
      // createEmptyInstance@16346
      tmp = createEmptyInstance(hrt.prefab.$CurveHandle);
      // copyFromDynamic@6170
      tmp.copyFromDynamic(obj["nextHandle"]);
    }
    this.nextHandle = null;
  }

  function copyFromOther(_: hrt.prefab.CurveKey) {
    this.time = obj.time;
    this.value = obj.value;
    this.mode = obj.mode;
    this.prevHandle = obj.prevHandle;
    this.nextHandle = obj.nextHandle;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    if (this.time != -1) {
      obj["time"] = this.time;
    }
    if (this.value != -1) {
      obj["value"] = this.value;
    }
    if (this.mode != 0) {
      obj["mode"] = this.mode;
    }
    if (this.prevHandle != null) {
      if (this.prevHandle != null) {
        // copyToDynamic@6172
      }
      obj["prevHandle"] = null;
    }
    if (this.nextHandle != null) {
      if (this.nextHandle != null) {
        // copyToDynamic@6172
      }
      obj["nextHandle"] = null;
    }
    return obj;
  }

  function postCloneInit() {}
}

class hrt.prefab.l3d.GameController extends hrt.prefab.Object3D {
  var moveSpeed: Float;
  var zOffset: Float;
  var followGround: Bool;
  var cameraFollowGround: Bool;
  var startFullScreen: Bool;
  var animIdle: <none>;
  var animMove: <none>;
  var animJump: <none>;
  var animFall: <none>;
  var animSmooth: Float;
  var jumpPower: Float;
  var jumpPowerHold: Float;
  var jumpPowerHoldTime: Float;
  var gravity: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$GameController.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 31)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "moveSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "zOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "followGround", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "cameraFollowGround", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "startFullScreen", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[5] = {defaultValue: "idle", hasSetter: false, meta: new dynobj@10325(), name: "animIdle", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[6] = {defaultValue: "walk", hasSetter: false, meta: new dynobj@10325(), name: "animMove", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[7] = {defaultValue: "jump", hasSetter: false, meta: new dynobj@10325(), name: "animJump", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[8] = {defaultValue: "fall", hasSetter: false, meta: new dynobj@10325(), name: "animFall", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[9] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "animSmooth", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "jumpPower", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "jumpPowerHold", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "jumpPowerHoldTime", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[13] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "gravity", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$GameController.serializablePropsFields = <none>(alloc_array([missing expr], 31));
    }
    return hrt.prefab.l3d.$GameController.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.GameController, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.gravity = 50;
    this.jumpPowerHoldTime = 0;
    this.jumpPowerHold = 0;
    this.jumpPower = 0;
    this.animSmooth = 0.2;
    this.animFall = "fall";
    this.animJump = "jump";
    this.animMove = "walk";
    this.animIdle = "idle";
    this.startFullScreen = true;
    this.cameraFollowGround = true;
    this.followGround = true;
    this.zOffset = 0;
    this.moveSpeed = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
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
    if (obj["moveSpeed"] != null) {
    }
    this.moveSpeed = 1;
    if (obj["zOffset"] != null) {
    }
    this.zOffset = 0;
    if (obj["followGround"] != null) {
    }
    this.followGround = true;
    if (obj["cameraFollowGround"] != null) {
    }
    this.cameraFollowGround = true;
    if (obj["startFullScreen"] != null) {
    }
    this.startFullScreen = true;
    if (obj["animIdle"] != null) {
    }
    this.animIdle = "idle";
    if (obj["animMove"] != null) {
    }
    this.animMove = "walk";
    if (obj["animJump"] != null) {
    }
    this.animJump = "jump";
    if (obj["animFall"] != null) {
    }
    this.animFall = "fall";
    if (obj["animSmooth"] != null) {
    }
    this.animSmooth = 0.2;
    if (obj["jumpPower"] != null) {
    }
    this.jumpPower = 0;
    if (obj["jumpPowerHold"] != null) {
    }
    this.jumpPowerHold = 0;
    if (obj["jumpPowerHoldTime"] != null) {
    }
    this.jumpPowerHoldTime = 0;
    if (obj["gravity"] != null) {
    }
    this.gravity = 50;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.moveSpeed = obj.moveSpeed;
    this.zOffset = obj.zOffset;
    this.followGround = obj.followGround;
    this.cameraFollowGround = obj.cameraFollowGround;
    this.startFullScreen = obj.startFullScreen;
    this.animIdle = obj.animIdle;
    this.animMove = obj.animMove;
    this.animJump = obj.animJump;
    this.animFall = obj.animFall;
    this.animSmooth = obj.animSmooth;
    this.jumpPower = obj.jumpPower;
    this.jumpPowerHold = obj.jumpPowerHold;
    this.jumpPowerHoldTime = obj.jumpPowerHoldTime;
    this.gravity = obj.gravity;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.moveSpeed != 1) {
      obj["moveSpeed"] = this.moveSpeed;
    }
    if (this.zOffset != 0) {
      obj["zOffset"] = this.zOffset;
    }
    if (this.followGround != true) {
      obj["followGround"] = this.followGround;
    }
    if (this.cameraFollowGround != true) {
      obj["cameraFollowGround"] = this.cameraFollowGround;
    }
    if (this.startFullScreen != true) {
      obj["startFullScreen"] = this.startFullScreen;
    }
    if (this.animIdle != "idle") {
      obj["animIdle"] = this.animIdle;
    }
    if (this.animMove != "walk") {
      obj["animMove"] = this.animMove;
    }
    if (this.animJump != "jump") {
      obj["animJump"] = this.animJump;
    }
    if (this.animFall != "fall") {
      obj["animFall"] = this.animFall;
    }
    if (this.animSmooth != 0.2) {
      obj["animSmooth"] = this.animSmooth;
    }
    if (this.jumpPower != 0) {
      obj["jumpPower"] = this.jumpPower;
    }
    if (this.jumpPowerHold != 0) {
      obj["jumpPowerHold"] = this.jumpPowerHold;
    }
    if (this.jumpPowerHoldTime != 0) {
      obj["jumpPowerHoldTime"] = this.jumpPowerHoldTime;
    }
    if (this.gravity != 50) {
      obj["gravity"] = this.gravity;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

class hrt.prefab.l3d.PrefabSpray extends hrt.prefab.l3d.Spray {
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$PrefabSpray.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "sources", type: PArray([unknown enum variant])};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$PrefabSpray.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$PrefabSpray.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.PrefabSpray, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@33415
    __constructor__(this, parent, contextShared);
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
    // copyFromDynamic@33410
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@33411
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@33412
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@33413
    this.postCloneInit();
  }
}

class shiro.audio.ParameterCurve extends hrt.prefab.Curve {
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (shiro.audio.$ParameterCurve.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 16)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "keyMode", type: null};
      alloc_array([missing expr], 16)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "keys", type: null};
      alloc_array([missing expr], 16)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "previewKeys", type: null};
      alloc_array([missing expr], 16)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendParam", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "remapPath", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "offset", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 16)[9] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 16)[10] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 16)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      shiro.audio.$ParameterCurve.serializablePropsFields = <none>(alloc_array([missing expr], 16));
    }
    return shiro.audio.$ParameterCurve.serializablePropsFields;
  }

  static function __constructor__(parent: shiro.audio.ParameterCurve, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6184
    __constructor__(this, parent, contextShared);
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
    // copyFromDynamic@6162
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6163
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6164
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6165
    this.postCloneInit();
  }
}

class hrt.prefab.Macros {

  static function enumOrNullByName(e: hl.BaseType, constr: <none>, params: hl.types.ArrayDyn, defValue: Dynamic): Dynamic {
    if (constr == null) {
      var value = null;
    } else {
      try {
        // createEnum@16345
        value = createEnum(e, constr, params);
      }
      if (true) {
        value = null;
      } else {
        throw value
      }
    }
    if (value == null) {
      if (defValue != null) {
        value = defValue;
      } else {
        // allEnums@16382
        var defaultConstructors = allEnums(e);
        // get_length@552
        if (defaultConstructors.get_length() > 0) {
          value = defaultConstructors.array(0);
        }
      }
    }
    return value;
  }

  static function tryCopyInst(cl: other, params: hl.types.ArrayObj, funcName: <none>, source: other): other {
    if (cl.toString() != null) {
      if (cl.toString().length == 5) {
        // string_compare@2484
      }
    }
    if (string_compare(cl.toString().bytes, "Array", cl.toString().length) != 0) {
      if (cl.toString() != null) {
        if (cl.toString().length == 6) {
          // string_compare@2484
        }
      }
      if (string_compare(cl.toString().bytes, "String", cl.toString().length) != 0) {
        // copy@78
        var name = cl.get().pack.copy();
        // push@64
        // toFieldExpr@30944
        // alloc_array@333
        // alloc_array@333
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = toFieldExpr(name, null);
        // <none>@334
        // alloc_array@333
        // <none>@334
        alloc_array([missing expr], 1)[0] = {expr: {expr: ECall({expr: EField({expr: EField({expr: EConst(CIdent("std")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3561, min: 3558}}, "Type", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3566, min: 3558}}, "createEmptyInstance", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3586, min: 3558}}, <none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3596, min: 3558}}, isFinal: false, isStatic: false, meta: <none>(alloc_array([missing expr], 0)), name: "tmp", namePos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3555, min: 3552}, type: null};
        // <none>@334
        alloc_array([missing expr], 3)[0] = {expr: EVars(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3597, min: 3548}};
        // alloc_array@333
        // <none>@334
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = source;
        // <none>@334
        alloc_array([missing expr], 3)[1] = {expr: EMeta({name: ":privateAccess", params: <none>(alloc_array([missing expr], 0)), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3620, min: 3605}}, {expr: ECall({expr: EField({expr: EConst(CIdent("tmp")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3624, min: 3621}}, funcName, [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3634, min: 3621}}, <none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3646, min: 3621}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3646, min: 3605}};
        alloc_array([missing expr], 3)[2] = {expr: EConst(CIdent("tmp")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3658, min: 3655}};
        // <none>@334
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = {expr: EConst(CIdent("null")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3692, min: 3688}};
        // <none>@334
        alloc_array([missing expr], 1)[0] = {expr: EIf({expr: EBinop([unknown enum variant], source, {expr: EConst(CIdent("null")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3537, min: 3533}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3537, min: 3521}}, {expr: EBlock(<none>(alloc_array([missing expr], 3))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3667, min: 3539}}, {expr: EBlock(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3701, min: 3679}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3701, min: 3515}};
        // <none>@334
        return {expr: EBlock(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/prefab/Macros.hx", max: 3708, min: 3507}};
      }
    }
    return null;
  }
}

