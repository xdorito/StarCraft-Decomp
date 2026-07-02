// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$SplineMeshSpawnerObject extends hl.Class {

  dynamic function __constructor__(parent: hrt.prefab.l3d.Spline, _: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, parent);
    this.spline = spline;
  }
}

class hrt.prefab.l3d.SplineMeshSpawnerObject extends h3d.scene.Object {
  var spline: hrt.prefab.l3d.Spline;
  var batches: hl.types.ArrayObj;

  static function __constructor__(spline: hrt.prefab.l3d.SplineMeshSpawnerObject, parent: hrt.prefab.l3d.Spline, _: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, parent);
    this.spline = spline;
  }

  function getInstances(): hl.types.ArrayObj {
    if (this.spline == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    var points = this.spline.points;
    if (points != null) {
    }
    if (2 > points.length) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // closure : <none>@33546
    // findAll@3898
    var meshes = this.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (h3d.scene.$Mesh.check(o)) {
      }
      return null;
    }, null);
    // alloc_array@333
    // <none>@334
    var instances = <none>(alloc_array([missing expr], 0));
    while (meshes.length > 0) {
      if (meshes.length <= 0) {
        var mesh = null;
      }
      mesh = meshes.array[0];
      0++;
      // check@14
      if (h3d.prim.$HMDModel.check(mesh.primitive)) {
        var prim = mesh.primitive;
      }
      prim = null;
      if (prim != null) {
      }
      if (false) {
        mesh.flags = mesh.flags || 4;
      }
      mesh.flags = mesh.flags && 4 ^ -1;
      if (prim == null) {
        continue;
      }
      // alloc_array@333
      // <none>@334
      var positions = <none>(alloc_array([missing expr], 0));
      // push@64
      var meshRelPos = new h3d.MatrixImpl@649();
      // getAbsPos@3919
      // getAbsPos@3919
      // getInverse@4173
      meshRelPos._11 = mesh.getAbsPos()._11 * this.getAbsPos().getInverse(null)._11 + mesh.getAbsPos()._12 * this.getAbsPos().getInverse(null)._21 + mesh.getAbsPos()._13 * this.getAbsPos().getInverse(null)._31;
      meshRelPos._12 = mesh.getAbsPos()._11 * this.getAbsPos().getInverse(null)._12 + mesh.getAbsPos()._12 * this.getAbsPos().getInverse(null)._22 + mesh.getAbsPos()._13 * this.getAbsPos().getInverse(null)._32;
      meshRelPos._13 = mesh.getAbsPos()._11 * this.getAbsPos().getInverse(null)._13 + mesh.getAbsPos()._12 * this.getAbsPos().getInverse(null)._23 + mesh.getAbsPos()._13 * this.getAbsPos().getInverse(null)._33;
      meshRelPos._14 = 0;
      meshRelPos._21 = mesh.getAbsPos()._21 * this.getAbsPos().getInverse(null)._11 + mesh.getAbsPos()._22 * this.getAbsPos().getInverse(null)._21 + mesh.getAbsPos()._23 * this.getAbsPos().getInverse(null)._31;
      meshRelPos._22 = mesh.getAbsPos()._21 * this.getAbsPos().getInverse(null)._12 + mesh.getAbsPos()._22 * this.getAbsPos().getInverse(null)._22 + mesh.getAbsPos()._23 * this.getAbsPos().getInverse(null)._32;
      meshRelPos._23 = mesh.getAbsPos()._21 * this.getAbsPos().getInverse(null)._13 + mesh.getAbsPos()._22 * this.getAbsPos().getInverse(null)._23 + mesh.getAbsPos()._23 * this.getAbsPos().getInverse(null)._33;
      meshRelPos._24 = 0;
      meshRelPos._31 = mesh.getAbsPos()._31 * this.getAbsPos().getInverse(null)._11 + mesh.getAbsPos()._32 * this.getAbsPos().getInverse(null)._21 + mesh.getAbsPos()._33 * this.getAbsPos().getInverse(null)._31;
      meshRelPos._32 = mesh.getAbsPos()._31 * this.getAbsPos().getInverse(null)._12 + mesh.getAbsPos()._32 * this.getAbsPos().getInverse(null)._22 + mesh.getAbsPos()._33 * this.getAbsPos().getInverse(null)._32;
      meshRelPos._33 = mesh.getAbsPos()._31 * this.getAbsPos().getInverse(null)._13 + mesh.getAbsPos()._32 * this.getAbsPos().getInverse(null)._23 + mesh.getAbsPos()._33 * this.getAbsPos().getInverse(null)._33;
      meshRelPos._34 = 0;
      meshRelPos._41 = mesh.getAbsPos()._41 * this.getAbsPos().getInverse(null)._11 + mesh.getAbsPos()._42 * this.getAbsPos().getInverse(null)._21 + mesh.getAbsPos()._43 * this.getAbsPos().getInverse(null)._31 + this.getAbsPos().getInverse(null)._41;
      meshRelPos._42 = mesh.getAbsPos()._41 * this.getAbsPos().getInverse(null)._12 + mesh.getAbsPos()._42 * this.getAbsPos().getInverse(null)._22 + mesh.getAbsPos()._43 * this.getAbsPos().getInverse(null)._32 + this.getAbsPos().getInverse(null)._42;
      meshRelPos._43 = mesh.getAbsPos()._41 * this.getAbsPos().getInverse(null)._13 + mesh.getAbsPos()._42 * this.getAbsPos().getInverse(null)._23 + mesh.getAbsPos()._43 * this.getAbsPos().getInverse(null)._33 + this.getAbsPos().getInverse(null)._43;
      meshRelPos._44 = 1;
      // getBounds@4690
      var primBounds = prim.getBounds();
      var primMin.x = primBounds.xMin;
      var primMin.y = primBounds.yMin;
      var primMin.z = primBounds.zMin;
      var primMax.x = primBounds.xMax;
      var primMax.y = primBounds.yMax;
      var primMax.z = primBounds.zMax;
      var primSize.x = primBounds.xMax - primBounds.xMin;
      var primSize.y = primBounds.yMax - primBounds.yMin;
      var primSize.z = primBounds.zMax - primBounds.zMin;
      // getSplineLength@28230
      var splineLength = this.spline.getSplineLength();
      // math_floor@619
      if (1 > math_floor(splineLength / primSize.x)) {
        var count = 1;
      }
      count = math_floor(splineLength / primSize.x);
      // get_samples@28205
      if (this.spline.get_samples().length <= 1) {
        var prevPoint = null;
      }
      // get_samples@28205
      break;
      while (1 > this.spline.get_samples().array[math_floor(0 + reg22 / 2) + 1].t) {
        // math_floor@619
        if (reg22 == -1) {
          break;
        }
        // get_samples@28205
        if (this.spline.get_samples().length <= reg22) {
        }
        // get_samples@28205
        if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
        }
        // get_samples@28205
        if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2) + 1) {
        }
      }
      // get_samples@28205
      if (0 > math_floor(0 + reg22 / 2) + 1) {
      }
      if (0 > this.spline.get_samples().length - 1) {
      }
      if (null == null) {
      }
      if (math_floor(0 + reg22 / 2) == -1) {
        prevPoint = null;
      }
      if (math_floor(0 + reg22 / 2) == this.spline.get_samples().length - 1) {
        if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
        }
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
      }
      if (this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.x - this.spline.get_samples().array[math_floor(0 + reg22 / 2)].pos.x * this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.x - this.spline.get_samples().array[math_floor(0 + reg22 / 2)].pos.x + this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.y - this.spline.get_samples().array[math_floor(0 + reg22 / 2)].pos.y * this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.y - this.spline.get_samples().array[math_floor(0 + reg22 / 2)].pos.y + this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.z - this.spline.get_samples().array[math_floor(0 + reg22 / 2)].pos.z * this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.z - this.spline.get_samples().array[math_floor(0 + reg22 / 2)].pos.z == 0) {
        if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
        }
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
      }
      if (this.spline.get_samples().length <= math_floor(0 + reg22 / 2)) {
      }
      if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
      }
      prevPoint = new hrt.prefab.l3d.SplinePoint@6501(null, null, null, null);
      while (count > 0) {
        var i = 0;
        i++;
        var t = i + 1 / reg23;
        if (this.spline.get_samples().length <= 1) {
          var nextPoint = null;
        }
        break;
        while (1 > this.spline.get_samples().array[0 + reg69 + 1].t) {
          if (reg69 == -1) {
            break;
          }
          if (this.spline.get_samples().length <= reg69) {
          }
          if (this.spline.get_samples().length <= 0 + reg69) {
          }
          if (this.spline.get_samples().length <= 0 + reg69 + 1) {
          }
        }
        if (0 > 0 + reg69 + 1) {
        }
        if (0 > this.spline.get_samples().length - 1) {
        }
        if (null == null) {
        }
        if (0 + reg69 == -1) {
          nextPoint = null;
        }
        if (0 + reg69 == this.spline.get_samples().length - 1) {
          if (this.spline.get_samples().length <= 0 + reg69) {
          }
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
        }
        if (this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.x - this.spline.get_samples().array[0 + reg69].pos.x * this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.x - this.spline.get_samples().array[0 + reg69].pos.x + this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.y - this.spline.get_samples().array[0 + reg69].pos.y * this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.y - this.spline.get_samples().array[0 + reg69].pos.y + this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.z - this.spline.get_samples().array[0 + reg69].pos.z * this.spline.get_samples().array[this.spline.get_samples().length - 1].pos.z - this.spline.get_samples().array[0 + reg69].pos.z == 0) {
          if (this.spline.get_samples().length <= 0 + reg69) {
          }
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
        }
        if (this.spline.get_samples().length <= 0 + reg69) {
        }
        if (this.spline.get_samples().length <= this.spline.get_samples().length - 1) {
        }
        nextPoint = new hrt.prefab.l3d.SplinePoint@6501(null, null, null, null);
        var dir = new h3d.VectorImpl@664(nextPoint.pos.x - prevPoint.pos.x * 1 / 0.00000000000000000001, nextPoint.pos.y - prevPoint.pos.y * 1 / 0.00000000000000000001, nextPoint.pos.z - prevPoint.pos.z * 1 / 0.00000000000000000001);
        var q = new h3d.Quat@656(null, null, null, null);
        q = new h3d.Quat@656(dir, prevPoint.up);
        var instanceAbsPos = I();
        var scale = nextPoint.pos.x - prevPoint.pos.x * nextPoint.pos.x - prevPoint.pos.x + nextPoint.pos.y - prevPoint.pos.y * nextPoint.pos.y - prevPoint.pos.y + nextPoint.pos.z - prevPoint.pos.z * nextPoint.pos.z - prevPoint.pos.z / primSize.x;
        prevPoint = nextPoint;
      }
    }
    return instances;
  }

  function init() {
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      if (b != null) {
        if (b.parent != null) {
          // removeChild@3915
          b.parent.removeChild(b);
        }
      }
    }
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // getInstances@28203
    var instances = this.getInstances();
    if (instances == null) {
      return;
    }
    while (instances.length > 0) {
      if (instances.length <= 0) {
        var meshInstances = null;
      }
      meshInstances = instances.array[0];
      0++;
      var mesh = meshInstances.mesh;
      var prim = mesh.primitive;
      // check@14
      if (h3d.scene.$MultiMaterial.check(mesh)) {
        var multi = mesh;
      }
      multi = null;
      var batch = new h3d.scene.MeshBatch@2302(prim, null, this);
      // push@64
      if (multi != null) {
        // alloc_array@333
        // <none>@334
        while (multi.materials.length > 0) {
          if (multi.materials.length <= 0) {
            var m = null;
          }
          m = multi.materials.array[0];
          0++;
          // push@64
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = mesh.material;
      // <none>@334
      batch.materials = <none>(alloc_array([missing expr], 1));
      batch.worldPosition = new h3d.MatrixImpl@649();
      while (meshInstances.positions.length > 0) {
        if (meshInstances.positions.length <= 0) {
          var pos = null;
        }
        pos = meshInstances.positions.array[0];
        0++;
        // load@4183
        batch.worldPosition.load(pos);
        // emitInstance@6329
        batch.emitInstance();
      }
    }
  }
}

class hrt.prefab.l3d.SplineMeshSpawner extends hrt.prefab.Object3D {
  var spline: hrt.prefab.l3d.Spline;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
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

  static function __constructor__(parent: hrt.prefab.l3d.SplineMeshSpawner, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.spline = null;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function get_spline(): hrt.prefab.l3d.Spline {
    if (this.spline == null) {
      if (null == null) {
      } else {
        // closure : <none>@33545
      }
      // findParent@4791
      this.spline = findParent(this, hrt.prefab.l3d.$Spline, null.<none>, false, true);
    }
    return this.spline;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new hrt.prefab.l3d.SplineMeshSpawnerObject@20561([missing expr], parent3d);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    // get_spline@33515
    if (this.get_spline() != null) {
      // get_spline@33515
      // get_samples@28205
      if (this.get_spline().get_samples() != null) {
        // init@33519
        this.init();
      }
    }
  }

  function postMakeInstance() {
    // postMakeInstance@4772
    this.postMakeInstance();
    // init@33519
    this.init();
  }

  function init() {
    if (this.local3d != null) {
      // init@28204
      this.local3d.init();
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
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.spline = null;
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.Mesh {
  // check@14
  if (h3d.scene.$Mesh.check(o)) {
  }
  return null;
}

