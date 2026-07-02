// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$LookAtObject extends hl.Class {
  var tmpMat: h3d.MatrixImpl;
  var deltaVec: h3d.VectorImpl;
  var lookAtUp: h3d.VectorImpl;
  var tempQ: h3d.Quat;

  dynamic function __constructor__(def: h3d.scene.Object, _: hrt.prefab.fx.LookAt) {
    this.guard = 0;
    // __constructor__@3962
    __constructor__(this, parent);
    this.definition = def;
  }
}

class hrt.prefab.fx.$LookAt extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_bytes@14396
    alloc_bytes(24)[0 << 3] = 0;
    0++;
    alloc_bytes(24)[0 << 3] = 0;
    0++;
    alloc_bytes(24)[0 << 3] = 0;
    0++;
    // allocF64@57
    this.lockAxis = allocF64(alloc_bytes(24), 3);
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$LookAt.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "target", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "faceTargetForward", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "constantScreenSize", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "lockAxis", type: PArray([unknown enum variant])};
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
      hrt.prefab.fx.$LookAt.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return hrt.prefab.fx.$LookAt.serializablePropsFields;
  }
}

class hrt.prefab.fx.LookAtObject extends h3d.scene.Object {
  var target: h3d.scene.Object;
  var definition: hrt.prefab.fx.LookAt;
  var guard: Int;
  static var tmpMat: h3d.MatrixImpl;
  static var deltaVec: h3d.VectorImpl;
  static var lookAtUp: h3d.VectorImpl;
  static var tempQ: h3d.Quat;

  static function __constructor__(parent: hrt.prefab.fx.LookAtObject, def: h3d.scene.Object, _: hrt.prefab.fx.LookAt) {
    this.guard = 0;
    // __constructor__@3962
    __constructor__(this, parent);
    this.definition = def;
  }

  function syncRec(_: h3d.scene.RenderContext) {
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
    // syncRec@3932
    this.syncRec(ctx);
  }

  function syncPos() {
    if (this.guard != 0) {
      return;
    }
    this.guard++;
    this.guard = this.guard;
    if (this.parent != null) {
      this.parent.follow();
    }
    if (this.flags && 1 != 0) {
      if (this.follow != null) {
      }
      if (false) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (false) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
      // calcAbsPos@31987
      this.calcAbsPos();
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var c = null;
        }
        c = this.children.array[0];
        0++;
        if (true) {
          c.flags = c.flags || 1;
        }
        c.flags = c.flags && 1 ^ -1;
        if (true) {
          if (c.flags && 131072 != 0) {
            c.flags = c.flags || 262144;
          }
        }
      }
    }
    this.guard--;
    this.guard = this.guard;
  }

  function calcAbsPos() {
    // calcAbsPos@3930
    this.calcAbsPos();
    // getScene@3918
    var scene = this.getScene();
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    _this.x = this.absPos._41;
    _this.y = this.absPos._42;
    _this.z = this.absPos._43;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    if (this.target != null) {
      // getAbsPos@3919
      var abs = this.target.getAbsPos();
      _this.x = abs._41;
      _this.y = abs._42;
      _this.z = abs._43;
    } else {
      // math_sqrt@15808
    }
    hrt.prefab.fx.$LookAtObject.lookAtUp.x = abs._31 * 1 / math_sqrt(0);
    hrt.prefab.fx.$LookAtObject.lookAtUp.y = abs._32 * 1 / math_sqrt(0);
    hrt.prefab.fx.$LookAtObject.lookAtUp.z = abs._33 * 1 / math_sqrt(0);
    if (scene != null) {
    }
    if (scene.camera == null) {
      // calcAbsPos@3930
      this.calcAbsPos();
      return;
    }
    var cam = scene.camera;
    _this.z = if (this.definition.faceTargetForward) {
      _this.x = _this.x - cam.target.x - cam.pos.x;
      _this.y = _this.y - cam.target.y - cam.pos.y;
      _this.z - cam.target.z - cam.pos.z;
    } else {
      _this.x = cam.pos.x;
      _this.y = cam.pos.y;
      cam.pos.z;
    };
    hrt.prefab.fx.$LookAtObject.lookAtUp.x = cam.up.x;
    hrt.prefab.fx.$LookAtObject.lookAtUp.y = cam.up.y;
    hrt.prefab.fx.$LookAtObject.lookAtUp.z = cam.up.z;
    hrt.prefab.fx.$LookAtObject.deltaVec.x = _this.x - _this.x;
    hrt.prefab.fx.$LookAtObject.deltaVec.y = _this.y - _this.y;
    hrt.prefab.fx.$LookAtObject.deltaVec.z = _this.z - _this.z;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    if (this.definition.lockAxis != null) {
      if (this.definition.lockAxis.length <= 0) {
      }
      _this.x = this.definition.lockAxis.bytes[0 << 3];
      if (this.definition.lockAxis.length <= 1) {
      }
      _this.y = this.definition.lockAxis.bytes[1 << 3];
      if (this.definition.lockAxis.length <= 2) {
      }
      _this.z = this.definition.lockAxis.bytes[2 << 3];
    }
    // getAbsPos@3919
    // load@4183
    hrt.prefab.fx.$LookAtObject.tmpMat.load(this.parent.getAbsPos());
    // initInverse@4176
    hrt.prefab.fx.$LookAtObject.tmpMat.initInverse(hrt.prefab.fx.$LookAtObject.tmpMat);
    _this.x = _this.x * hrt.prefab.fx.$LookAtObject.tmpMat._11 + _this.y * hrt.prefab.fx.$LookAtObject.tmpMat._21 + _this.z * hrt.prefab.fx.$LookAtObject.tmpMat._31 + hrt.prefab.fx.$LookAtObject.tmpMat._41;
    _this.z = _this.x * hrt.prefab.fx.$LookAtObject.tmpMat._13 + _this.y * hrt.prefab.fx.$LookAtObject.tmpMat._23 + _this.z * hrt.prefab.fx.$LookAtObject.tmpMat._33 + hrt.prefab.fx.$LookAtObject.tmpMat._43;
    _this.y = _this.x * hrt.prefab.fx.$LookAtObject.tmpMat._12 + _this.y * hrt.prefab.fx.$LookAtObject.tmpMat._22 + _this.z * hrt.prefab.fx.$LookAtObject.tmpMat._32 + hrt.prefab.fx.$LookAtObject.tmpMat._42;
    hrt.prefab.fx.$LookAtObject.deltaVec.x = _this.x - this.x;
    hrt.prefab.fx.$LookAtObject.deltaVec.y = _this.y - this.y;
    hrt.prefab.fx.$LookAtObject.deltaVec.z = _this.z - this.z;
    var invParentQ = hrt.prefab.fx.$LookAtObject.tempQ;
    // initRotateMatrix@4349
    invParentQ.initRotateMatrix(hrt.prefab.fx.$LookAtObject.tmpMat);
    _this.x = hrt.prefab.fx.$LookAtObject.deltaVec.x - _this.x * hrt.prefab.fx.$LookAtObject.deltaVec.x + _this.y * hrt.prefab.fx.$LookAtObject.deltaVec.y + _this.z * hrt.prefab.fx.$LookAtObject.deltaVec.z - _this.x * 0 + _this.y * 0 + _this.z * 0 * _this.x;
    _this.y = hrt.prefab.fx.$LookAtObject.deltaVec.y - _this.x * hrt.prefab.fx.$LookAtObject.deltaVec.x + _this.y * hrt.prefab.fx.$LookAtObject.deltaVec.y + _this.z * hrt.prefab.fx.$LookAtObject.deltaVec.z - _this.x * 0 + _this.y * 0 + _this.z * 0 * _this.y;
    _this.z = hrt.prefab.fx.$LookAtObject.deltaVec.z - _this.x * hrt.prefab.fx.$LookAtObject.deltaVec.x + _this.y * hrt.prefab.fx.$LookAtObject.deltaVec.y + _this.z * hrt.prefab.fx.$LookAtObject.deltaVec.z - _this.x * 0 + _this.y * 0 + _this.z * 0 * _this.z;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    _this.x = if (_this.x != 0) {
      1;
    } else {
      0;
    };
    _this.y = if (_this.x != 0) {
      0;
    } else {
      1;
    };
    _this.z = 0;
    // math_acos@16705
    var angle = math_acos(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    var cross.x = _this.y * hrt.prefab.fx.$LookAtObject.deltaVec.z - _this.z * hrt.prefab.fx.$LookAtObject.deltaVec.y;
    var cross.y = _this.z * hrt.prefab.fx.$LookAtObject.deltaVec.x - _this.x * hrt.prefab.fx.$LookAtObject.deltaVec.z;
    var cross.z = _this.x * hrt.prefab.fx.$LookAtObject.deltaVec.y - _this.y * hrt.prefab.fx.$LookAtObject.deltaVec.x;
    angle = -angle;
    // getRotationQuat@3952
    var q = this.getRotationQuat();
    // initRotateAxis@4348
    initRotateAxis(q, _this.x, _this.y, _this.z, angle);
    // normalize@4350
    q.normalize();
    // setRotationQuat@3953
    this.setRotationQuat(q);
    // calcAbsPos@3930
    this.calcAbsPos();
    _this.x = this.absPos._41;
    _this.y = this.absPos._42;
    _this.z = this.absPos._43;
    if (this.definition.constantScreenSize) {
      _this.x = _this.x - scene.camera.pos.x;
      _this.y = _this.y - scene.camera.pos.y;
      _this.z = _this.z - scene.camera.pos.z;
      // math_sqrt@15808
      var scaleFactor = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
      this.absPos._11 = this.absPos._11 * scaleFactor;
      this.absPos._12 = this.absPos._12 * scaleFactor;
      this.absPos._13 = this.absPos._13 * scaleFactor;
      this.absPos._21 = this.absPos._21 * scaleFactor;
      this.absPos._22 = this.absPos._22 * scaleFactor;
      this.absPos._23 = this.absPos._23 * scaleFactor;
      this.absPos._31 = this.absPos._31 * scaleFactor;
      this.absPos._32 = this.absPos._32 * scaleFactor;
      this.absPos._33 = this.absPos._33 * scaleFactor;
    }
    // load@4183
    hrt.prefab.fx.$LookAtObject.tmpMat.load(this.absPos);
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(hrt.prefab.fx.$LookAtObject.tmpMat._11 * hrt.prefab.fx.$LookAtObject.tmpMat._11 + hrt.prefab.fx.$LookAtObject.tmpMat._12 * hrt.prefab.fx.$LookAtObject.tmpMat._12 + hrt.prefab.fx.$LookAtObject.tmpMat._13 * hrt.prefab.fx.$LookAtObject.tmpMat._13);
    // math_sqrt@15808
    scale.y = math_sqrt(hrt.prefab.fx.$LookAtObject.tmpMat._21 * hrt.prefab.fx.$LookAtObject.tmpMat._21 + hrt.prefab.fx.$LookAtObject.tmpMat._22 * hrt.prefab.fx.$LookAtObject.tmpMat._22 + hrt.prefab.fx.$LookAtObject.tmpMat._23 * hrt.prefab.fx.$LookAtObject.tmpMat._23);
    // math_sqrt@15808
    scale.z = math_sqrt(hrt.prefab.fx.$LookAtObject.tmpMat._31 * hrt.prefab.fx.$LookAtObject.tmpMat._31 + hrt.prefab.fx.$LookAtObject.tmpMat._32 * hrt.prefab.fx.$LookAtObject.tmpMat._32 + hrt.prefab.fx.$LookAtObject.tmpMat._33 * hrt.prefab.fx.$LookAtObject.tmpMat._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    if (this.definition.constantScreenSize) {
      _this.x = _this.x - scene.camera.pos.x;
      _this.y = _this.y - scene.camera.pos.y;
      _this.z = _this.z - scene.camera.pos.z;
      // math_sqrt@15808
      scale.x = scale.x * math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
      scale.y = scale.y * math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
      scale.z = scale.z * math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    }
    // initDirection@4347
    this.qRot.initDirection(hrt.prefab.fx.$LookAtObject.deltaVec, hrt.prefab.fx.$LookAtObject.lookAtUp);
    // toMatrix@4363
    this.absPos._11 = this.absPos._11 * scale.x;
    this.absPos._12 = this.absPos._12 * scale.x;
    this.absPos._13 = this.absPos._13 * scale.x;
    this.absPos._21 = this.absPos._21 * scale.y;
    this.absPos._22 = this.absPos._22 * scale.y;
    this.absPos._23 = this.absPos._23 * scale.y;
    this.absPos._31 = this.absPos._31 * scale.z;
    this.absPos._32 = this.absPos._32 * scale.z;
    this.absPos._33 = this.absPos._33 * scale.z;
    this.absPos._41 = hrt.prefab.fx.$LookAtObject.tmpMat._41;
    this.absPos._42 = hrt.prefab.fx.$LookAtObject.tmpMat._42;
    this.absPos._43 = hrt.prefab.fx.$LookAtObject.tmpMat._43;
  }
}

class hrt.prefab.fx.LookAt extends hrt.prefab.Object3D {
  var target: <none>;
  var faceTargetForward: Bool;
  var constantScreenSize: Bool;
  var lockAxis: hl.types.ArrayBytes_Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.LookAt, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_bytes@14396
    alloc_bytes(24)[0 << 3] = 0;
    0++;
    alloc_bytes(24)[0 << 3] = 0;
    0++;
    alloc_bytes(24)[0 << 3] = 0;
    0++;
    // allocF64@57
    this.lockAxis = allocF64(alloc_bytes(24), 3);
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$LookAt.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "target", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "faceTargetForward", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "constantScreenSize", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "lockAxis", type: PArray([unknown enum variant])};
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
      hrt.prefab.fx.$LookAt.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return hrt.prefab.fx.$LookAt.serializablePropsFields;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    var targetObj = null;
    if (this.target != "camera") {
      // locateObject@4806
      targetObj = this.locateObject(this.target);
    }
    // check@14
    var lookAt = if (hrt.prefab.fx.$LookAtObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (lookAt != null) {
      lookAt.target = targetObj;
    }
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var obj = new hrt.prefab.fx.LookAtObject@26261(parent3d, this);
    obj.name = this.name;
    return obj;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var lockAxisX = null;
    var lockAxisY = null;
    var lockAxisZ = null;
    var element = new hide.kit.Category@16470(ctx.root, null, "Look At");
    element = new hide.kit.Object3dRef@25021(element, "target");
    // set_label@24711
    element.fieldName = "target";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31996
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.target = temp.0.get_value();
    };
    // closure : <none>@31997
    element.getFieldValue = this.<none>;
    element = new hide.kit.Line@16459(element, "Lock Axis");
    element.label = "Lock Axis";
    lockAxisX = new hide.kit.Slider@16839(element, "lockAxisX");
    // set_label@24711
    lockAxisX.fieldName = "lockAxis";
    if (this.lockAxis.length <= 0) {
    }
    // set_value@24714
    // closure capture
    <construct0>().0 = lockAxisX;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31998
    lockAxisX.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      if (temp.1.lockAxis.length <= 0) {
        // __expand@196
        temp.1.lockAxis.__expand(0);
      }
      temp.1.lockAxis.bytes[0 << 3] = temp.0.get_value();
    };
    // closure : <none>@31999
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    lockAxisX.getFieldValue = this.<none>.<none>;
    lockAxisY = new hide.kit.Slider@16839(element, "lockAxisY");
    // set_label@24711
    lockAxisY.fieldName = "lockAxis";
    if (this.lockAxis.length <= 1) {
    }
    // set_value@24714
    // closure capture
    <construct0>().0 = lockAxisY;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32000
    lockAxisY.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      if (temp.1.lockAxis.length <= 1) {
        // __expand@196
        temp.1.lockAxis.__expand(1);
      }
      temp.1.lockAxis.bytes[1 << 3] = temp.0.get_value();
    };
    // closure : <none>@32001
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    lockAxisY.getFieldValue = this.<none>.<none>;
    lockAxisZ = new hide.kit.Slider@16839(element, "lockAxisZ");
    // set_label@24711
    lockAxisZ.fieldName = "lockAxis";
    if (this.lockAxis.length <= 2) {
    }
    // set_value@24714
    // closure capture
    <construct0>().0 = lockAxisZ;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32002
    lockAxisZ.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      if (temp.1.lockAxis.length <= 2) {
        // __expand@196
        temp.1.lockAxis.__expand(2);
      }
      temp.1.lockAxis.bytes[2 << 3] = temp.0.get_value();
    };
    // closure : <none>@32003
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    lockAxisZ.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "faceTargetForward");
    // set_label@24711
    element.fieldName = "faceTargetForward";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32004
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.faceTargetForward = temp.1.get_value();
    };
    // closure : <none>@32005
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "constantScreenSize");
    // set_label@24711
    element.fieldName = "constantScreenSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32006
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.constantScreenSize = temp.1.get_value();
    };
    // closure : <none>@32007
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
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
    this.target = obj["target"];
    if (obj["faceTargetForward"] != null) {
    }
    if (obj["faceTargetForward"]) {
    }
    this.faceTargetForward = false;
    if (obj["constantScreenSize"] != null) {
    }
    if (obj["constantScreenSize"]) {
    }
    this.constantScreenSize = false;
    if (obj["lockAxis"] == null) {
      // alloc_bytes@14396
      alloc_bytes(24)[0 << 3] = 0;
      0++;
      alloc_bytes(24)[0 << 3] = 0;
      0++;
      alloc_bytes(24)[0 << 3] = 0;
      0++;
      // allocF64@57
    } else {
      var _a = obj["lockAxis"];
      // alloc_bytes@14396
      // allocF64@57
      var target = allocF64(alloc_bytes(0), 0);
      // get_length@552
      // resize@185
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (target.length <= idx) {
          // __expand@196
          target.__expand(idx);
        }
        target.bytes[idx << 3] = _elem;
      }
    }
    this.lockAxis = target;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.target = obj.target;
    this.faceTargetForward = obj.faceTargetForward;
    this.constantScreenSize = obj.constantScreenSize;
    this.lockAxis = obj.lockAxis;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.target != null) {
      obj["target"] = this.target;
    }
    if (this.faceTargetForward != false) {
      obj["faceTargetForward"] = this.faceTargetForward;
    }
    if (this.constantScreenSize != false) {
      obj["constantScreenSize"] = this.constantScreenSize;
    }
    if (this.lockAxis.length > 0) {
      if (this.lockAxis == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.lockAxis;
        // alloc_array@333
        // <none>@334
        // alloc@626
        var target = alloc(<none>(alloc_array([missing expr], 0)), true);
        // get_length@552
        // resize@561
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          target.allowReinterpret(idx, _elem);
        }
      }
      obj["lockAxis"] = target;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.target = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.LookAt): <none> {
  return reg0.target;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.1.lockAxis.length <= 0) {
    // __expand@196
    temp.1.lockAxis.__expand(0);
  }
  temp.1.lockAxis.bytes[0 << 3] = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.LookAt): Float {
  if (reg0.lockAxis.length <= 0) {
  }
  return reg0.lockAxis.bytes[0 << 3];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.1.lockAxis.length <= 1) {
    // __expand@196
    temp.1.lockAxis.__expand(1);
  }
  temp.1.lockAxis.bytes[1 << 3] = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.LookAt): Float {
  if (reg0.lockAxis.length <= 1) {
  }
  return reg0.lockAxis.bytes[1 << 3];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.1.lockAxis.length <= 2) {
    // __expand@196
    temp.1.lockAxis.__expand(2);
  }
  temp.1.lockAxis.bytes[2 << 3] = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.LookAt): Float {
  if (reg0.lockAxis.length <= 2) {
  }
  return reg0.lockAxis.bytes[2 << 3];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.faceTargetForward = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.LookAt): Bool {
  return reg0.faceTargetForward;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.constantScreenSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.LookAt): Bool {
  return reg0.constantScreenSize;
}

