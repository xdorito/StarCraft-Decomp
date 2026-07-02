// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$Light extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debugDisplay = true;
    this.highPrecision = false;
    this.debugShader = false;
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    this.transitionFraction = 0.15;
    this.castingMaxDist = 0;
    this.minPixelSize = 1;
    this.firstCascadeSize = 10;
    this.cascadePow = 2;
    this.cascadeNbr = 1;
    this.cascade = false;
    this.horizontalAngle = 1;
    this.verticalAngle = 1;
    this.height = 1;
    this.width = 1;
    this.length = 1;
    this.autoZPlanes = false;
    this.autoShrink = true;
    this.minDist = -1;
    this.maxDist = -1;
    this.cookieTex = null;
    this.cookiePath = null;
    this.fallOff = 80;
    this.angle = 90;
    this.size = 1;
    this.shadows = getShadowsDefault();
    this.isMainLight = false;
    this.occlusionFactor = 1;
    this.power = 1;
    this.color = 16777215;
    this.kind = "Point";
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getShadowsDefault(): other {
    return {bias: 0.1, mode: [unknown enum variant], quality: 1, radius: 0, samplingMode: {kind: "None"}, size: 256};
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Light.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 48)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "kind", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[1] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "occlusionFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "isMainLight", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "range", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "zNear", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[8] = {defaultValue: 90, hasSetter: false, meta: new dynobj@10325(), name: "angle", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[9] = {defaultValue: 80, hasSetter: false, meta: new dynobj@10325(), name: "fallOff", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cookiePath", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[11] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "maxDist", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[12] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "minDist", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "autoShrink", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "autoZPlanes", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "length", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "width", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "height", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "verticalAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "horizontalAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "cascade", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cascadeNbr", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[22] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "cascadePow", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[23] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "firstCascadeSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "minPixelSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "castingMaxDist", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[26] = {defaultValue: 0.15, hasSetter: false, meta: new dynobj@10325(), name: "transitionFraction", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[27] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "params", type: null};
      alloc_array([missing expr], 48)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugShader", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "highPrecision", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[30] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "debugDisplay", type: [unknown enum variant]};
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
      hrt.prefab.$Light.serializablePropsFields = <none>(alloc_array([missing expr], 48));
    }
    return hrt.prefab.$Light.serializablePropsFields;
  }
}

class hrt.prefab.Light extends hrt.prefab.Object3D {
  var kind: <none>;
  var color: Int;
  var power: Float;
  var occlusionFactor: Float;
  var isMainLight: Bool;
  var shadows: other;
  var range: Float;
  var size: Float;
  var zNear: Float;
  var angle: Float;
  var fallOff: Float;
  var cookiePath: <none>;
  var cookieTex: h3d.mat.Texture;
  var maxDist: Float;
  var minDist: Float;
  var autoShrink: Bool;
  var autoZPlanes: Bool;
  var length: Float;
  var width: Float;
  var height: Float;
  var verticalAngle: Float;
  var horizontalAngle: Float;
  var cascade: Bool;
  var cascadeNbr: Int;
  var cascadePow: Float;
  var firstCascadeSize: Float;
  var minPixelSize: Int;
  var castingMaxDist: Float;
  var transitionFraction: Float;
  var params: hl.types.ArrayObj;
  var debugShader: Bool;
  var highPrecision: Bool;
  var debugDisplay: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.Light, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debugDisplay = true;
    this.highPrecision = false;
    this.debugShader = false;
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    this.transitionFraction = 0.15;
    this.castingMaxDist = 0;
    this.minPixelSize = 1;
    this.firstCascadeSize = 10;
    this.cascadePow = 2;
    this.cascadeNbr = 1;
    this.cascade = false;
    this.horizontalAngle = 1;
    this.verticalAngle = 1;
    this.height = 1;
    this.width = 1;
    this.length = 1;
    this.autoZPlanes = false;
    this.autoShrink = true;
    this.minDist = -1;
    this.maxDist = -1;
    this.cookieTex = null;
    this.cookiePath = null;
    this.fallOff = 80;
    this.angle = 90;
    this.size = 1;
    this.shadows = getShadowsDefault();
    this.isMainLight = false;
    this.occlusionFactor = 1;
    this.power = 1;
    this.color = 16777215;
    this.kind = "Point";
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getShadowsDefault(): other {
    return {bias: 0.1, mode: [unknown enum variant], quality: 1, radius: 0, samplingMode: {kind: "None"}, size: 256};
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Light.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 48)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "kind", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[1] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "occlusionFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "isMainLight", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "range", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "zNear", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[8] = {defaultValue: 90, hasSetter: false, meta: new dynobj@10325(), name: "angle", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[9] = {defaultValue: 80, hasSetter: false, meta: new dynobj@10325(), name: "fallOff", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cookiePath", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[11] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "maxDist", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[12] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "minDist", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "autoShrink", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "autoZPlanes", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "length", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "width", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "height", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "verticalAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "horizontalAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "cascade", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cascadeNbr", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[22] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "cascadePow", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[23] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "firstCascadeSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "minPixelSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "castingMaxDist", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[26] = {defaultValue: 0.15, hasSetter: false, meta: new dynobj@10325(), name: "transitionFraction", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[27] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "params", type: null};
      alloc_array([missing expr], 48)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugShader", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "highPrecision", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[30] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "debugDisplay", type: [unknown enum variant]};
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
      hrt.prefab.$Light.serializablePropsFields = <none>(alloc_array([missing expr], 48));
    }
    return hrt.prefab.$Light.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.range = 10;
    this.zNear = 0.02;
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    if (this.shadows.mode != [unknown enum variant]) {
      // obj_copy@16411
      obj["shadows"] = obj_copy(this.shadows);
      // enumConstructor@16378
      obj["shadows"]["mode"] = enumConstructor(this.shadows.mode);
    }
    if (!this.cascade) {
      // deleteField@16410
    }
    return obj;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    if (obj["shadows"] != null) {
      // obj_copy@16411
      var sh = obj_copy(obj["shadows"]);
      this.shadows = sh;
      // createEnum@16345
      this.shadows.mode = createEnum(h3d.pass.$RenderMode, sh["mode"], null);
    } else {
      this.shadows = getShadowsDefault();
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(prefab);
  }

  function applyTransform() {
    if (this.local3d != null) {
      // applyTransformToObject@31646
      this.applyTransformToObject(this.local3d);
    }
  }

  function applyTransformToObject(_: h3d.scene.Object) {
    if (o.x != this.x) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.x = this.x;
    if (o.y != this.y) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.y = this.y;
    if (o.z != this.z) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.z = this.z;
    // setRotation@3948
    o.setRotation(this.rotationX * 3.141592653589793 / 180, this.rotationY * 3.141592653589793 / 180, this.rotationZ * 3.141592653589793 / 180);
  }

  function initTexture(wrap: <none>, _: other): h3d.mat.Texture {
    if (path != null) {
      // load@11797
      // toTexture@11785
      var texture = hxd.res.$Loader.currentInstance.load(path).toTexture();
      if (texture != null) {
        if (wrap == null) {
        }
        // set_wrap@2624
      }
      return texture;
    }
    return null;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var object = null;
    // isOfType@387
    var isPbr = isOfType(h3d.mat.$MaterialSetup.current, h3d.mat.$PbrMaterialSetup);
    if (!isPbr) {
      if (this.kind != null) {
        if (this.kind.length == 7) {
          // string_compare@2484
        }
      }
      if (string_compare(this.kind.bytes, "Capsule", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 11) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Directional", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Point", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Rectangle", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Spot", this.kind.length) != 0) {
      } else {
        object = new h3d.scene.fwd.DirLight@23628(null, parent3d);
        object = new h3d.scene.fwd.PointLight@23647(parent3d);
      }
    } else {
      if (this.kind != null) {
        if (this.kind.length == 7) {
          // string_compare@2484
        }
      }
      if (string_compare(this.kind.bytes, "Capsule", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 11) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Directional", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Point", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Rectangle", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Spot", this.kind.length) != 0) {
      } else {
        object = new h3d.scene.pbr.CapsuleLight@21207(parent3d);
        object = new h3d.scene.pbr.DirLight@10395(null, parent3d, this.cascade);
        object = new h3d.scene.pbr.PointLight@23115(parent3d);
        object = new h3d.scene.pbr.RectangleLight@23125(parent3d);
        object = new h3d.scene.pbr.SpotLight@1221(parent3d);
      }
    }
    // initTexture@31647
    this.cookieTex = this.initTexture(this.cookiePath, null);
    return object;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    if (this.local3d == null) {
      return;
    }
    var color = this.color || -16777216;
    // check@14
    var light = if (h3d.scene.pbr.$Light.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (light != null) {
      light.isMainLight = this.isMainLight;
      light.occlusionFactor = this.occlusionFactor;
      // get_color@9256
      light.get_color().x = color >> 16 && 255 / 255;
      light.get_color().y = color >> 8 && 255 / 255;
      light.get_color().z = color && 255 / 255;
      light.power = this.power;
      // set_radius@9328
      // set_quality@9329
      light.shadows.bias = this.shadows.bias * 0.1;
      if (this.kind != null) {
        if (this.kind.length == 7) {
          // string_compare@2484
        }
      }
      if (string_compare(this.kind.bytes, "Capsule", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 11) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Directional", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Point", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Rectangle", this.kind.length) != 0) {
        if (this.kind != null) {
          if (this.kind.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.kind.bytes, "Spot", this.kind.length) != 0) {
      } else {
        // check@14
        var cl = if (h3d.scene.pbr.$CapsuleLight.check(light)) {
          light;
        } else {
          null;
        };
        // set_range@28475
        // set_length@28476
        cl.radius = this.size;
        cl.zNear = 0.02;
        // check@14
        var dl = if (h3d.scene.pbr.$DirLight.check(light)) {
          light;
        } else {
          null;
        };
        if (dl.shadows != null) {
          // check@14
          var s = if (h3d.pass.$DirShadowMap.check(dl.shadows)) {
            dl.shadows;
          } else {
            null;
          };
          s.maxDist = this.maxDist;
          s.minDist = this.minDist;
          s.autoShrink = this.autoShrink;
          s.autoZPlanes = this.autoZPlanes;
          // check@14
          var cs = if (h3d.pass.$CascadeShadowMap.check(s)) {
            s;
          } else {
            null;
          };
          if (cs != null) {
            // set_cascade@26555
            cs.ditributionPower = this.cascadePow;
            cs.firstCascadeSize = this.firstCascadeSize;
            cs.minPixelSize = this.minPixelSize;
            cs.debug = this.debugDisplay;
            cs.castingMaxDist = this.castingMaxDist;
            cs.transitionFraction = this.transitionFraction;
            cs.debugShader = this.debugShader;
            // set_radius@9328
            if (this.shadows.mode == [unknown enum variant]) {
            }
            // set_mode@25629
            // resize@83
            this.params.resize(this.cascadeNbr);
            while (this.params.length > 0) {
              var i = 0;
              i++;
              if (this.params.length <= i) {
              }
              if (this.params.array[i] == null) {
                if (this.params.length <= i) {
                  // __expand@84
                  this.params.__expand(i);
                }
                this.params.array[i] = {depthBias: 1, slopeBias: 3};
              }
            }
            cs.params = this.params;
            cs.highPrecision = this.highPrecision;
          }
        }
        // check@14
        var pl = if (h3d.scene.pbr.$PointLight.check(light)) {
          light;
        } else {
          null;
        };
        // set_range@26524
        pl.size = this.size;
        pl.zNear = 0.02;
        // check@14
        var rec = if (h3d.scene.pbr.$RectangleLight.check(light)) {
          light;
        } else {
          null;
        };
        // set_range@30270
        // set_height@30267
        // set_width@30266
        // set_verticalAngle@30268
        // set_horizontalAngle@30269
        rec.fallOff = this.fallOff;
        // check@14
        var sl = if (h3d.scene.pbr.$SpotLight.check(light)) {
          light;
        } else {
          null;
        };
        // set_range@9262
        // set_angle@9263
        sl.fallOff = this.fallOff;
        sl.cookie = this.cookieTex;
      }
      if (this.shadows.samplingMode.kind != null) {
        if (this.shadows.samplingMode.kind.length == 3) {
          // string_compare@2484
        }
      }
      if (string_compare(this.shadows.samplingMode.kind.bytes, "ESM", this.shadows.samplingMode.kind.length) != 0) {
        if (this.shadows.samplingMode.kind != null) {
          if (this.shadows.samplingMode.kind.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.shadows.samplingMode.kind.bytes, "None", this.shadows.samplingMode.kind.length) != 0) {
        if (this.shadows.samplingMode.kind != null) {
          if (this.shadows.samplingMode.kind.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.shadows.samplingMode.kind.bytes, "PCF", this.shadows.samplingMode.kind.length) != 0) {
      } else {
        var sm = this.shadows.samplingMode;
        light.shadows.power = sm.power;
        light.shadows.samplingKind = [unknown enum variant];
        light.shadows.samplingKind = [unknown enum variant];
        sm = this.shadows.samplingMode;
        light.shadows.pcfQuality = sm.quality;
        light.shadows.pcfScale = sm.scale;
        light.shadows.samplingKind = [unknown enum variant];
      }
    } else {
      if (light != null) {
        // get_color@9256
        light.get_color().x = color || -16777216 >> 16 && 255 / 255;
        light.get_color().y = color || -16777216 >> 8 && 255 / 255;
        light.get_color().z = color || -16777216 && 255 / 255;
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    reg2.edit2(ctx);
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = reg2;
    // closure : <none>@31656
    var refresh = (_: other, _: Bool) -> {
      // rebuildPrefab@13384
      _.0.rebuildPrefab(_.1);
      // rebuildInspector@13383
      _.0.rebuildInspector();
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = reg2;
    // closure : <none>@31657
    var addCascade = (_: other, _: Bool) -> {
      if (_.1.params.length > _.1.cascadeNbr) {
        // resize@83
        _.1.params.resize(_.1.cascadeNbr);
      } else {
        while (_.1.cascadeNbr > _.1.params.length) {
          // push@64
        }
      }
      // rebuildInspector@13383
      _.0.rebuildInspector();
    };
    var tmp = this.shadows.samplingMode;
    var lightKind = null;
    var cookiePathEl = null;
    var samplingModeSel = null;
    var cascadeParams = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Light");
    element = new hide.kit.Checkbox@16484(element, "debugDisplay");
    // set_label@24711
    element.fieldName = "debugDisplay";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31658
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugDisplay = temp.1.get_value();
    };
    // closure : <none>@31659
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "isMainLight");
    // set_label@24711
    element.fieldName = "isMainLight";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31660
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.isMainLight = temp.1.get_value();
    };
    // closure : <none>@31661
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    lightKind = new hide.kit.Select@16446(element, "lightKind", null);
    lightKind.onValueChange = refresh;
    // set_label@24711
    if (lightKind.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = {label: "Point", value: "Point"};
      alloc_array([missing expr], 5)[1] = {label: "Directional", value: "Directional"};
      alloc_array([missing expr], 5)[2] = {label: "Spot", value: "Spot"};
      alloc_array([missing expr], 5)[3] = {label: "Capsule", value: "Capsule"};
      alloc_array([missing expr], 5)[4] = {label: "Rectangle", value: "Rectangle"};
      // <none>@334
      // setEntries@24759
      lightKind.setEntries(<none>(alloc_array([missing expr], 5)));
    }
    lightKind.fieldName = "kind";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = lightKind;
    // closure : <none>@31662
    lightKind.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.kind = temp.1.get_value();
    };
    // closure : <none>@31663
    lightKind.getFieldValue = reg2.<none>;
    element = new hide.kit.Color@16489(element, "color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31664
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.color = temp.1.get_value();
    };
    // closure : <none>@31665
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "power", 0, 10);
    element = new hide.kit.Range@16892("Power");
    element.fieldName = "power";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31666
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.power = temp.1.get_value();
    };
    // closure : <none>@31667
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "occlusionFactor", 0, 1);
    element = new hide.kit.Range@16892("Occlusion Factor");
    element.fieldName = "occlusionFactor";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31668
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.occlusionFactor = temp.1.get_value();
    };
    // closure : <none>@31669
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    if (this.kind == "Directional") {
      element = new hide.kit.Block@16912(element, "#Block:6");
      element = new hide.kit.Range@16892(element, "maxDist", 0, 1000);
      element = new hide.kit.Range@16892("Max Dist");
      element.fieldName = "maxDist";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31670
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.maxDist = temp.1.get_value();
      };
      // closure : <none>@31671
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "minDist", 0, 50);
      element = new hide.kit.Range@16892("Min Dist");
      element.fieldName = "minDist";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31672
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.minDist = temp.1.get_value();
      };
      // closure : <none>@31673
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Checkbox@16484(element, "autoShrink");
      element.onValueChange = refresh;
      // set_label@24711
      element.fieldName = "autoShrink";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31674
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.autoShrink = temp.1.get_value();
      };
      // closure : <none>@31675
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@24887
      }
      element.getFieldValue = reg2.<none>.<none>;
      if (this.autoShrink) {
        element = new hide.kit.Checkbox@16484(element, "autoZPlanes");
        // set_label@24711
        element.fieldName = "autoZPlanes";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31676
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.autoZPlanes = temp.1.get_value();
        };
        // closure : <none>@31677
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@24887
        }
        element.getFieldValue = reg2.<none>.<none>;
      }
      element = new hide.kit.Checkbox@16484(element, "cascade");
      element.onValueChange = refresh;
      // set_label@24711
      element.fieldName = "cascade";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31678
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.cascade = temp.1.get_value();
      };
      // closure : <none>@31679
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@24887
      }
      element.getFieldValue = reg2.<none>.<none>;
    }
    if (this.kind == "Spot") {
      element = new hide.kit.Block@16912(element, "#Block:7");
      element = new hide.kit.Range@16892(element, "range", 1, 20);
      element = new hide.kit.Range@16892("Range");
      element.fieldName = "range";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31680
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.range = temp.1.get_value();
      };
      // closure : <none>@31681
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "angle", 1, 90);
      element = new hide.kit.Range@16892("Angle");
      element.fieldName = "angle";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31682
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.angle = temp.1.get_value();
      };
      // closure : <none>@31683
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "fallOff", 1, 90);
      element = new hide.kit.Range@16892("Fall Off");
      element.fieldName = "fallOff";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31684
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.fallOff = temp.1.get_value();
      };
      // closure : <none>@31685
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      cookiePathEl = new hide.kit.File@16481(element, "cookiePathEl");
      cookiePathEl.type = "texture";
      // set_label@24711
      cookiePathEl.fieldName = "cookiePath";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = cookiePathEl;
      // closure : <none>@31686
      cookiePathEl.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.cookiePath = temp.1.get_value();
      };
      // closure : <none>@31687
      cookiePathEl.getFieldValue = reg2.<none>;
    }
    if (this.kind == "Point") {
      element = new hide.kit.Block@16912(element, "#Block:8");
      element = new hide.kit.Range@16892(element, "size", 0, 5);
      element = new hide.kit.Range@16892("Size");
      element.fieldName = "size";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31688
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.size = temp.1.get_value();
      };
      // closure : <none>@31689
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "range", 1, 20);
      element = new hide.kit.Range@16892("Range");
      element.fieldName = "range";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31690
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.range = temp.1.get_value();
      };
      // closure : <none>@31691
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "zNear", 0.02, 5);
      element = new hide.kit.Range@16892("ZNear");
      element.fieldName = "zNear";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31692
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.zNear = temp.1.get_value();
      };
      // closure : <none>@31693
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
    }
    if (this.kind == "Capsule") {
      element = new hide.kit.Block@16912(element, "#Block:9");
      element = new hide.kit.Range@16892(element, "size", 0, 5);
      element = new hide.kit.Range@16892("Size");
      element.fieldName = "size";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31694
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.size = temp.1.get_value();
      };
      // closure : <none>@31695
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "length", 0, 5);
      element = new hide.kit.Range@16892("Length");
      element.fieldName = "length";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31696
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.length = temp.1.get_value();
      };
      // closure : <none>@31697
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "range", 1, 20);
      element = new hide.kit.Range@16892("Range");
      element.fieldName = "range";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31698
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.range = temp.1.get_value();
      };
      // closure : <none>@31699
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "zNear", 0.02, 5);
      element = new hide.kit.Range@16892("ZNear");
      element.fieldName = "zNear";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31700
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.zNear = temp.1.get_value();
      };
      // closure : <none>@31701
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
    }
    if (this.kind == "Rectangle") {
      element = new hide.kit.Block@16912(element, "#Block:10");
      element = new hide.kit.Range@16892(element, "width", 0, 5);
      element = new hide.kit.Range@16892("Width");
      element.fieldName = "width";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31702
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.width = temp.1.get_value();
      };
      // closure : <none>@31703
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "height", 0, 5);
      element = new hide.kit.Range@16892("Height");
      element.fieldName = "height";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31704
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.height = temp.1.get_value();
      };
      // closure : <none>@31705
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "horizontalAngle", 1, 90);
      element = new hide.kit.Range@16892("Horizontal Angle");
      element.fieldName = "horizontalAngle";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31706
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.horizontalAngle = temp.1.get_value();
      };
      // closure : <none>@31707
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "verticalAngle", 1, 90);
      element = new hide.kit.Range@16892("Vertical Angle");
      element.fieldName = "verticalAngle";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31708
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.verticalAngle = temp.1.get_value();
      };
      // closure : <none>@31709
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "fallOff", 1, 90);
      element = new hide.kit.Range@16892("Fall Off");
      element.fieldName = "fallOff";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31710
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.fallOff = temp.1.get_value();
      };
      // closure : <none>@31711
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "range", 1, 20);
      element = new hide.kit.Range@16892("Range");
      element.fieldName = "range";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31712
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.range = temp.1.get_value();
      };
      // closure : <none>@31713
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
    }
    element = new hide.kit.Category@16470(__parent, null, "Shadows");
    element = new hide.kit.Select@16446(element, "shadows.mode", null);
    element.onValueChange = refresh;
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = {label: "None", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[1] = {label: "Static", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[2] = {label: "Dynamic", value: [unknown enum variant]};
      alloc_array([missing expr], 4)[3] = {label: "Mixed", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 4)));
    }
    element.fieldName = "mode";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31714
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.shadows.mode = temp.1.get_value();
    };
    // closure : <none>@31715
    element.getFieldValue = reg2.<none>;
    new dynobj@10325()["value"] = 64;
    new dynobj@10325()["label"] = "64";
    alloc_array([missing expr], 4)[0] = new dynobj@10325();
    alloc_array([missing expr], 4)[1] = {label: "128", value: 128};
    alloc_array([missing expr], 4)[2] = {label: "256", value: 256};
    alloc_array([missing expr], 4)[3] = {label: "512", value: 512};
    alloc_array([missing expr], 4)[4] = {label: "1024", value: 1024};
    alloc_array([missing expr], 4)[5] = {label: "2048", value: 2048};
    alloc_array([missing expr], 4)[6] = {label: "4096", value: 4096};
    element = new hide.kit.Select@16446(element, "shadows.size", <none>(alloc_array([missing expr], 4)));
    // set_label@24711
    element.fieldName = "size";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31716
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.shadows.size = temp.1.get_value();
    };
    // closure : <none>@31717
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    if (!this.cascade) {
      element = new hide.kit.Block@16912(element, "#Block:2");
      element = new hide.kit.Range@16892(element, "shadows.radius", 0, 20);
      element = new hide.kit.Range@16892("Blur Radius");
      element.fieldName = "radius";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31718
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.shadows.radius = temp.1.get_value();
      };
      // closure : <none>@31719
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "shadows.quality", 0, 1);
      element = new hide.kit.Range@16892("Blur Quality");
      element.fieldName = "quality";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31720
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.shadows.quality = temp.1.get_value();
      };
      // closure : <none>@31721
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
      element = new hide.kit.Range@16892(element, "shadows.bias", 0, 1);
      element = new hide.kit.Range@16892("Bias");
      element.fieldName = "bias";
      // set_value@24714
      // closure capture
      <construct0>().0 = reg2;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@31722
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.shadows.bias = temp.1.get_value();
      };
      // closure : <none>@31723
      if (reg2.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = reg2.<none>.<none>;
    }
    samplingModeSel = new hide.kit.Select@16446(element, "samplingModeSel", null);
    // set_label@24711
    if (samplingModeSel.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = {label: "None", value: "None"};
      alloc_array([missing expr], 3)[1] = {label: "PCF", value: "PCF"};
      alloc_array([missing expr], 3)[2] = {label: "ESM", value: "ESM"};
      // <none>@334
      // setEntries@24759
      samplingModeSel.setEntries(<none>(alloc_array([missing expr], 3)));
    }
    samplingModeSel.fieldName = "kind";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = samplingModeSel;
    // closure : <none>@31724
    samplingModeSel.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.shadows.samplingMode.kind = temp.1.get_value();
    };
    // closure : <none>@31725
    samplingModeSel.getFieldValue = reg2.<none>;
    if (this.shadows.mode != [unknown enum variant]) {
      if (this.shadows.samplingMode.kind == "ESM") {
        element = new hide.kit.Category@16470(element, null, "ESM");
        element = new hide.kit.Range@16892(element, "tmp.power", 0, 50);
        element = new hide.kit.Range@16892("Power");
        element.fieldName = "power";
        // set_value@24714
        // closure capture
        <construct0>().0 = tmp;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31726
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0["power"] = temp.1.get_value();
        };
        // closure : <none>@31727
        element.getFieldValue = tmp.<none>;
      }
    }
    if (this.shadows.mode != [unknown enum variant]) {
      if (this.shadows.samplingMode.kind == "PCF") {
        element = new hide.kit.Category@16470(element, null, "PCF");
        element = new hide.kit.Range@16892(element, "tmp.quality", 0, 1);
        element = new hide.kit.Range@16892("Quality");
        element.fieldName = "quality";
        // set_value@24714
        // closure capture
        <construct0>().0 = tmp;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31728
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0["quality"] = temp.1.get_value();
        };
        // closure : <none>@31729
        element.getFieldValue = tmp.<none>;
        element = new hide.kit.Range@16892(element, "tmp.scale", 0, 10);
        element = new hide.kit.Range@16892("Scale");
        element.fieldName = "scale";
        // set_value@24714
        // closure capture
        <construct0>().0 = tmp;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31730
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0["scale"] = temp.1.get_value();
        };
        // closure : <none>@31731
        element.getFieldValue = tmp.<none>;
      }
    }
    if (this.cascade) {
      if (this.shadows.mode != [unknown enum variant]) {
        element = new hide.kit.Category@16470(element, null, "Cascades");
        element = new hide.kit.Range@16892(element, "cascadeNbr", 1, 4);
        element = new hide.kit.Range@16892("Number");
        element.onValueChange = addCascade;
        element.int = true;
        element.fieldName = "cascadeNbr";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31732
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.cascadeNbr = temp.1.get_value();
        };
        // closure : <none>@31733
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@24796
        }
        element.getFieldValue = reg2.<none>.<none>;
        element = new hide.kit.Range@16892(element, "minPixelSize", 0, 100);
        element = new hide.kit.Range@16892("Min Pixel Size");
        element.int = true;
        element.fieldName = "minPixelSize";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31734
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.minPixelSize = temp.1.get_value();
        };
        // closure : <none>@31735
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@24796
        }
        element.getFieldValue = reg2.<none>.<none>;
        element = new hide.kit.Range@16892(element, "firstCascadeSize", 5, 100);
        element = new hide.kit.Range@16892("First Cascade Size");
        element.fieldName = "firstCascadeSize";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31736
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.firstCascadeSize = temp.1.get_value();
        };
        // closure : <none>@31737
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@25250
        }
        element.getFieldValue = reg2.<none>.<none>;
        element = new hide.kit.Range@16892(element, "cascadePow", 0.1, 10);
        element = new hide.kit.Range@16892("Distribution Power");
        element.fieldName = "cascadePow";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31738
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.cascadePow = temp.1.get_value();
        };
        // closure : <none>@31739
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@25250
        }
        element.getFieldValue = reg2.<none>.<none>;
        element = new hide.kit.Range@16892(element, "castingMaxDist", -1, 1000);
        element = new hide.kit.Range@16892("Casting Max Dist");
        element.fieldName = "castingMaxDist";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31740
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.castingMaxDist = temp.1.get_value();
        };
        // closure : <none>@31741
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@25250
        }
        element.getFieldValue = reg2.<none>.<none>;
        element = new hide.kit.Range@16892(element, "transitionFraction", 0, 0.3);
        element = new hide.kit.Range@16892("Transition Fraction");
        element.fieldName = "transitionFraction";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31742
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.transitionFraction = temp.1.get_value();
        };
        // closure : <none>@31743
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@25250
        }
        element.getFieldValue = reg2.<none>.<none>;
        element = new hide.kit.Checkbox@16484(element, "debugShader");
        // set_label@24711
        element.fieldName = "debugShader";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31744
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.debugShader = temp.1.get_value();
        };
        // closure : <none>@31745
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@24887
        }
        element.getFieldValue = reg2.<none>.<none>;
        element = new hide.kit.Checkbox@16484(element, "highPrecision");
        // set_label@24711
        element.fieldName = "highPrecision";
        // set_value@24714
        // closure capture
        <construct0>().0 = reg2;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@31746
        element.onFieldChange = (temp: other, _: Bool) -> {
          // get_value@24713
          temp.0.highPrecision = temp.1.get_value();
        };
        // closure : <none>@31747
        if (reg2.<none> == null) {
        } else {
          // closure : <none>@24887
        }
        element.getFieldValue = reg2.<none>.<none>;
        cascadeParams = new hide.kit.Category@16470(element, "cascadeParams", "Params");
      }
    }
    var _ = true;
    if (this.params.length > 0) {
      while (this.cascadeNbr > 0) {
        var n = 0;
        n++;
        // itos@24
        // __alloc__@16
        // __add__@21
        var cascadeLabel = "Cascade " + n;
        element = new hide.kit.Category@16470(cascadeParams, null, cascadeLabel);
        // alloc_array@333
        // <none>@334
        element = <none>(alloc_array([missing expr], 0));
        if (element.length <= 0) {
        }
        element.array[0] = new hide.kit.Range@16892(element, "params.depthBias", 0, 10);
        if (element.length <= 0) {
        }
        if (element.length <= 0) {
        }
        element.array[0].fieldName = "depthBias";
        if (element.length <= 0) {
        }
        if (this.params.length <= reg61) {
        }
        // set_value@24714
        if (element.length <= 0) {
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = reg61;
        // closure capture
        <construct0>().2 = element;
        // closure : <none>@31748
        element.array[0].onFieldChange = (temp: other, _: Bool) -> {
          if (temp.0.params.length <= temp.1) {
          }
          if (temp.2.length <= 0) {
          }
          // get_value@24713
          temp.0.params.array[temp.1].depthBias = temp.2.array[0].get_value();
        };
        if (element.length <= 0) {
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = reg61;
        // closure : <none>@31749
        if ((_: other) -> {
          if (reg0.0.params.length <= reg0.1) {
          }
          return reg0.0.params.array[reg0.1].depthBias;
        } == null) {
        }
        // closure : <none>@25250
        element.array[0].getFieldValue = (_: other) -> {
          if (reg0.0.params.length <= reg0.1) {
          }
          return reg0.0.params.array[reg0.1].depthBias;
        }.<none>;
        // alloc_array@333
        // <none>@334
        element = <none>(alloc_array([missing expr], 0));
        if (element.length <= 0) {
        }
        element.array[0] = new hide.kit.Range@16892(element, "params.slopeBias", 0, 10);
        if (element.length <= 0) {
        }
        if (element.length <= 0) {
        }
        element.array[0].fieldName = "slopeBias";
        if (element.length <= 0) {
        }
        if (this.params.length <= reg61) {
        }
        // set_value@24714
        if (element.length <= 0) {
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = reg61;
        // closure capture
        <construct0>().2 = element;
        // closure : <none>@31750
        element.array[0].onFieldChange = (temp: other, _: Bool) -> {
          if (temp.0.params.length <= temp.1) {
          }
          if (temp.2.length <= 0) {
          }
          // get_value@24713
          temp.0.params.array[temp.1].slopeBias = temp.2.array[0].get_value();
        };
        if (element.length <= 0) {
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = reg61;
        // closure : <none>@31751
        if ((_: other) -> {
          if (reg0.0.params.length <= reg0.1) {
          }
          return reg0.0.params.array[reg0.1].slopeBias;
        } == null) {
        }
        // closure : <none>@25250
        element.array[0].getFieldValue = (_: other) -> {
          if (reg0.0.params.length <= reg0.1) {
          }
          return reg0.0.params.array[reg0.1].slopeBias;
        }.<none>;
        _ = true;
      }
    }
    if (cookiePathEl != null) {
      // closure : <none>@31752
      cookiePathEl.onValueChange = (_: Bool) -> {
      };
    }
    if (samplingModeSel != null) {
      // closure capture
      <construct0>().0 = ctx;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@31753
      samplingModeSel.onValueChange = (_: other, _: Bool) -> {
        if (_.1.shadows.samplingMode.kind != null) {
          if (_.1.shadows.samplingMode.kind.length == 3) {
            // string_compare@2484
          }
        }
        if (string_compare(_.1.shadows.samplingMode.kind.bytes, "ESM", _.1.shadows.samplingMode.kind.length) != 0) {
          if (_.1.shadows.samplingMode.kind != null) {
            if (_.1.shadows.samplingMode.kind.length == 4) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(_.1.shadows.samplingMode.kind.bytes, "None", _.1.shadows.samplingMode.kind.length) != 0) {
          if (_.1.shadows.samplingMode.kind != null) {
            if (_.1.shadows.samplingMode.kind.length == 3) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(_.1.shadows.samplingMode.kind.bytes, "PCF", _.1.shadows.samplingMode.kind.length) != 0) {
        } else {
          _.1.shadows.samplingMode = {bias: 0.1, kind: "ESM", power: 30};
          _.1.shadows.samplingMode = {kind: "None"};
          _.1.shadows.samplingMode = {bias: 0.1, kind: "PCF", quality: 1, scale: 1};
        }
        // rebuildInspector@13383
        _.0.rebuildInspector();
      };
    }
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
    if (obj["kind"] != null) {
    }
    this.kind = "Point";
    if (obj["color"] != null) {
    }
    this.color = 16777215;
    if (obj["power"] != null) {
    }
    this.power = 1;
    if (obj["occlusionFactor"] != null) {
    }
    this.occlusionFactor = 1;
    if (obj["isMainLight"] != null) {
    }
    if (obj["isMainLight"]) {
    }
    this.isMainLight = false;
    if (obj["range"] != null) {
    }
    this.range = 0;
    if (obj["size"] != null) {
    }
    this.size = 1;
    if (obj["zNear"] != null) {
    }
    this.zNear = 0;
    if (obj["angle"] != null) {
    }
    this.angle = 90;
    if (obj["fallOff"] != null) {
    }
    this.fallOff = 80;
    this.cookiePath = obj["cookiePath"];
    if (obj["maxDist"] != null) {
    }
    this.maxDist = -1;
    if (obj["minDist"] != null) {
    }
    this.minDist = -1;
    if (obj["autoShrink"] != null) {
    }
    this.autoShrink = true;
    if (obj["autoZPlanes"] != null) {
    }
    if (obj["autoZPlanes"]) {
    }
    this.autoZPlanes = false;
    if (obj["length"] != null) {
    }
    this.length = 1;
    if (obj["width"] != null) {
    }
    this.width = 1;
    if (obj["height"] != null) {
    }
    this.height = 1;
    if (obj["verticalAngle"] != null) {
    }
    this.verticalAngle = 1;
    if (obj["horizontalAngle"] != null) {
    }
    this.horizontalAngle = 1;
    if (obj["cascade"] != null) {
    }
    if (obj["cascade"]) {
    }
    this.cascade = false;
    if (obj["cascadeNbr"] != null) {
    }
    this.cascadeNbr = 1;
    if (obj["cascadePow"] != null) {
    }
    this.cascadePow = 2;
    if (obj["firstCascadeSize"] != null) {
    }
    this.firstCascadeSize = 10;
    if (obj["minPixelSize"] != null) {
    }
    this.minPixelSize = 1;
    if (obj["castingMaxDist"] != null) {
    }
    this.castingMaxDist = 0;
    if (obj["transitionFraction"] != null) {
    }
    this.transitionFraction = 0.15;
    if (obj["params"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["params"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.params = target;
    if (obj["debugShader"] != null) {
    }
    if (obj["debugShader"]) {
    }
    this.debugShader = false;
    if (obj["highPrecision"] != null) {
    }
    if (obj["highPrecision"]) {
    }
    this.highPrecision = false;
    if (obj["debugDisplay"] != null) {
    }
    this.debugDisplay = true;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.kind = obj.kind;
    this.color = obj.color;
    this.power = obj.power;
    this.occlusionFactor = obj.occlusionFactor;
    this.isMainLight = obj.isMainLight;
    this.shadows = obj.shadows;
    this.range = obj.range;
    this.size = obj.size;
    this.zNear = obj.zNear;
    this.angle = obj.angle;
    this.fallOff = obj.fallOff;
    this.cookiePath = obj.cookiePath;
    this.maxDist = obj.maxDist;
    this.minDist = obj.minDist;
    this.autoShrink = obj.autoShrink;
    this.autoZPlanes = obj.autoZPlanes;
    this.length = obj.length;
    this.width = obj.width;
    this.height = obj.height;
    this.verticalAngle = obj.verticalAngle;
    this.horizontalAngle = obj.horizontalAngle;
    this.cascade = obj.cascade;
    this.cascadeNbr = obj.cascadeNbr;
    this.cascadePow = obj.cascadePow;
    this.firstCascadeSize = obj.firstCascadeSize;
    this.minPixelSize = obj.minPixelSize;
    this.castingMaxDist = obj.castingMaxDist;
    this.transitionFraction = obj.transitionFraction;
    this.params = obj.params;
    this.debugShader = obj.debugShader;
    this.highPrecision = obj.highPrecision;
    this.debugDisplay = obj.debugDisplay;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.kind != "Point") {
      obj["kind"] = this.kind;
    }
    if (this.color != 16777215) {
      obj["color"] = this.color;
    }
    if (this.power != 1) {
      obj["power"] = this.power;
    }
    if (this.occlusionFactor != 1) {
      obj["occlusionFactor"] = this.occlusionFactor;
    }
    if (this.isMainLight != false) {
      obj["isMainLight"] = this.isMainLight;
    }
    if (this.range != 0) {
      obj["range"] = this.range;
    }
    if (this.size != 1) {
      obj["size"] = this.size;
    }
    if (this.zNear != 0) {
      obj["zNear"] = this.zNear;
    }
    if (this.angle != 90) {
      obj["angle"] = this.angle;
    }
    if (this.fallOff != 80) {
      obj["fallOff"] = this.fallOff;
    }
    if (this.cookiePath != null) {
      obj["cookiePath"] = this.cookiePath;
    }
    if (this.maxDist != -1) {
      obj["maxDist"] = this.maxDist;
    }
    if (this.minDist != -1) {
      obj["minDist"] = this.minDist;
    }
    if (this.autoShrink != true) {
      obj["autoShrink"] = this.autoShrink;
    }
    if (this.autoZPlanes != false) {
      obj["autoZPlanes"] = this.autoZPlanes;
    }
    if (this.length != 1) {
      obj["length"] = this.length;
    }
    if (this.width != 1) {
      obj["width"] = this.width;
    }
    if (this.height != 1) {
      obj["height"] = this.height;
    }
    if (this.verticalAngle != 1) {
      obj["verticalAngle"] = this.verticalAngle;
    }
    if (this.horizontalAngle != 1) {
      obj["horizontalAngle"] = this.horizontalAngle;
    }
    if (this.cascade != false) {
      obj["cascade"] = this.cascade;
    }
    if (this.cascadeNbr != 1) {
      obj["cascadeNbr"] = this.cascadeNbr;
    }
    if (this.cascadePow != 2) {
      obj["cascadePow"] = this.cascadePow;
    }
    if (this.firstCascadeSize != 10) {
      obj["firstCascadeSize"] = this.firstCascadeSize;
    }
    if (this.minPixelSize != 1) {
      obj["minPixelSize"] = this.minPixelSize;
    }
    if (this.castingMaxDist != 0) {
      obj["castingMaxDist"] = this.castingMaxDist;
    }
    if (this.transitionFraction != 0.15) {
      obj["transitionFraction"] = this.transitionFraction;
    }
    if (this.params.length > 0) {
      if (this.params == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.params;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["params"] = target;
    }
    if (this.debugShader != false) {
      obj["debugShader"] = this.debugShader;
    }
    if (this.highPrecision != false) {
      obj["highPrecision"] = this.highPrecision;
    }
    if (this.debugDisplay != true) {
      obj["debugDisplay"] = this.debugDisplay;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.cookieTex = null;
  }
}

static function <none>(_: other, _: Bool) {
  // rebuildPrefab@13384
  _.0.rebuildPrefab(_.1);
  // rebuildInspector@13383
  _.0.rebuildInspector();
}

static function <none>(_: other, _: Bool) {
  if (_.1.params.length > _.1.cascadeNbr) {
    // resize@83
    _.1.params.resize(_.1.cascadeNbr);
  } else {
    while (_.1.cascadeNbr > _.1.params.length) {
      // push@64
    }
  }
  // rebuildInspector@13383
  _.0.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugDisplay = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Bool {
  return reg0.debugDisplay;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.isMainLight = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Bool {
  return reg0.isMainLight;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.kind = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): <none> {
  return reg0.kind;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.power = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.power;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.occlusionFactor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.occlusionFactor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.maxDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.minDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.autoShrink = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Bool {
  return reg0.autoShrink;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.autoZPlanes = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Bool {
  return reg0.autoZPlanes;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cascade = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Bool {
  return reg0.cascade;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.range = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.range;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.angle = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.angle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fallOff = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.fallOff;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cookiePath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): <none> {
  return reg0.cookiePath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.size = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.range = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.range;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.zNear = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.zNear;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.size = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.length = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.length;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.range = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.range;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.zNear = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.zNear;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.width = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.width;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.height = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.height;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.horizontalAngle = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.horizontalAngle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.verticalAngle = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.verticalAngle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fallOff = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.fallOff;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.range = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.range;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shadows.mode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): other {
  return reg0.shadows.mode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shadows.size = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Int {
  return reg0.shadows.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shadows.radius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.shadows.radius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shadows.quality = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.shadows.quality;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shadows.bias = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.shadows.bias;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shadows.samplingMode.kind = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): <none> {
  return reg0.shadows.samplingMode.kind;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0["power"] = temp.1.get_value();
}

static function <none>(_: Dynamic): Dynamic {
  return reg0["power"];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0["quality"] = temp.1.get_value();
}

static function <none>(_: Dynamic): Dynamic {
  return reg0["quality"];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0["scale"] = temp.1.get_value();
}

static function <none>(_: Dynamic): Dynamic {
  return reg0["scale"];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cascadeNbr = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Int {
  return reg0.cascadeNbr;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minPixelSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Int {
  return reg0.minPixelSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.firstCascadeSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.firstCascadeSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cascadePow = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.cascadePow;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.castingMaxDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.castingMaxDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.transitionFraction = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Float {
  return reg0.transitionFraction;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugShader = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Bool {
  return reg0.debugShader;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.highPrecision = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Light): Bool {
  return reg0.highPrecision;
}

static function <none>(temp: other, _: Bool) {
  if (temp.0.params.length <= temp.1) {
  }
  if (temp.2.length <= 0) {
  }
  // get_value@24713
  temp.0.params.array[temp.1].depthBias = temp.2.array[0].get_value();
}

static function <none>(_: other): Float {
  if (reg0.0.params.length <= reg0.1) {
  }
  return reg0.0.params.array[reg0.1].depthBias;
}

static function <none>(temp: other, _: Bool) {
  if (temp.0.params.length <= temp.1) {
  }
  if (temp.2.length <= 0) {
  }
  // get_value@24713
  temp.0.params.array[temp.1].slopeBias = temp.2.array[0].get_value();
}

static function <none>(_: other): Float {
  if (reg0.0.params.length <= reg0.1) {
  }
  return reg0.0.params.array[reg0.1].slopeBias;
}

static function <none>(_: Bool) {}

static function <none>(_: other, _: Bool) {
  if (_.1.shadows.samplingMode.kind != null) {
    if (_.1.shadows.samplingMode.kind.length == 3) {
      // string_compare@2484
    }
  }
  if (string_compare(_.1.shadows.samplingMode.kind.bytes, "ESM", _.1.shadows.samplingMode.kind.length) != 0) {
    if (_.1.shadows.samplingMode.kind != null) {
      if (_.1.shadows.samplingMode.kind.length == 4) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(_.1.shadows.samplingMode.kind.bytes, "None", _.1.shadows.samplingMode.kind.length) != 0) {
    if (_.1.shadows.samplingMode.kind != null) {
      if (_.1.shadows.samplingMode.kind.length == 3) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(_.1.shadows.samplingMode.kind.bytes, "PCF", _.1.shadows.samplingMode.kind.length) != 0) {
  } else {
    _.1.shadows.samplingMode = {bias: 0.1, kind: "ESM", power: 30};
    _.1.shadows.samplingMode = {kind: "None"};
    _.1.shadows.samplingMode = {bias: 0.1, kind: "PCF", quality: 1, scale: 1};
  }
  // rebuildInspector@13383
  _.0.rebuildInspector();
}

