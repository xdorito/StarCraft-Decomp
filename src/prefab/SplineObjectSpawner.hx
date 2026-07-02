// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$SplineObjectSpawnerObject extends hl.Class {

  dynamic function __constructor__(parent: prefab.SplineObjectSpawner, _: h3d.scene.Object) {
    this.accumulator = 0;
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, parent);
    this.prefab = prefab;
    this.prefab.samples = null;
  }
}

class prefab.SplineObjectSpawnerObject extends h3d.scene.Object {
  var prefab: prefab.SplineObjectSpawner;
  var objects: hl.types.ArrayObj;
  var accumulator: Float;

  static function __constructor__(prefab: prefab.SplineObjectSpawnerObject, parent: prefab.SplineObjectSpawner, _: h3d.scene.Object) {
    this.accumulator = 0;
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, parent);
    this.prefab = prefab;
    this.prefab.samples = null;
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    var dt = ctx.elapsedTime;
    if (this.prefab.maxObjects > this.objects.length) {
      this.accumulator = this.accumulator + dt;
    }
    this.accumulator = this.accumulator - this.prefab.cooldown + random() * this.prefab.cooldownRandom;
    // math_floor@619
    var p = if (this.prefab.paths.length <= math_floor(random() * this.prefab.paths.length)) {
      null;
    } else {
      this.prefab.paths.array[math_floor(random() * this.prefab.paths.length)];
    };
    var o = null;
    // indexOf@5
    o = if (0 > p.indexOf(".prefab", null)) {
      // loadModel@4828
      this.prefab.shared.loadModel(p, null);
    } else {
      // load@11797
      var res = hxd.res.$Loader.currentInstance.load(p);
      // toPrefab@11790
      var prefabRes = res.toPrefab();
      var prefab = prefabRes.reloadedVersion().<field23>(null);
      // findFirstLocal3d@4781
      prefab.findFirstLocal3d(null);
    };
    // addChild@3909
    this.addChild(o);
    // push@64
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        o = null;
      }
      o = this.objects.array[0];
      0++;
      // getSplineLength@28230
      o.t = o.t + this.prefab.speed / this.prefab.getSplineLength() * dt;
      // remove@74
      if (o.obj != null) {
        if (o.obj.parent != null) {
          // removeChild@3915
          o.obj.parent.removeChild(o.obj);
        }
      }
      continue;
      // get_samples@28205
      if (this.prefab.get_samples().length <= 1) {
      }
      // get_samples@28205
      break;
      while (1 > this.prefab.get_samples().array[math_floor(0 + reg6 / 2) + 1].t) {
        // math_floor@619
        if (reg6 == -1) {
          break;
        }
        // get_samples@28205
        if (this.prefab.get_samples().length <= reg6) {
        }
        // get_samples@28205
        if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
        }
        // get_samples@28205
        if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2) + 1) {
        }
      }
      // get_samples@28205
      if (0 > math_floor(0 + reg6 / 2) + 1) {
      }
      if (0 > this.prefab.get_samples().length - 1) {
      }
      if (null == null) {
      }
      if (math_floor(0 + reg6 / 2) == -1) {
      }
      if (math_floor(0 + reg6 / 2) == this.prefab.get_samples().length - 1) {
        // get_samples@28205
        if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
        }
        new h3d.VectorImpl@664(0, 0, 0).x = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x;
        new h3d.VectorImpl@664(0, 0, 0).y = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y;
        new h3d.VectorImpl@664(0, 0, 0).z = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z;
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= this.prefab.get_samples().length - 1) {
      }
      // math_sqrt@15808
      if (math_sqrt(this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.x - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.x - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x + this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.y - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.y - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y + this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.z - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.z - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z) == 0) {
        // get_samples@28205
        if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
        }
        new h3d.VectorImpl@664(0, 0, 0).x = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x;
        new h3d.VectorImpl@664(0, 0, 0).y = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y;
        new h3d.VectorImpl@664(0, 0, 0).z = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z;
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= this.prefab.get_samples().length - 1) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= this.prefab.get_samples().length - 1) {
      }
      new h3d.VectorImpl@664(0, 0, 0).x = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x + 1 - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t / this.prefab.get_samples().array[this.prefab.get_samples().length - 1].t - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.x - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x;
      new h3d.VectorImpl@664(0, 0, 0).y = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y + 1 - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t / this.prefab.get_samples().array[this.prefab.get_samples().length - 1].t - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.y - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y;
      new h3d.VectorImpl@664(0, 0, 0).z = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z + 1 - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t / this.prefab.get_samples().array[this.prefab.get_samples().length - 1].t - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.z - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z;
      // globalToLocal@28221
      var pos = this.prefab.globalToLocal(new h3d.VectorImpl@664(0, 0, 0));
      // get_samples@28205
      if (this.prefab.get_samples().length <= 1) {
      }
      // get_samples@28205
      break;
      while (1 > this.prefab.get_samples().array[math_floor(0 + reg6 / 2) + 1].t) {
        // math_floor@619
        if (reg6 == -1) {
          break;
        }
        // get_samples@28205
        if (this.prefab.get_samples().length <= reg6) {
        }
        // get_samples@28205
        if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
        }
        // get_samples@28205
        if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2) + 1) {
        }
      }
      // get_samples@28205
      if (0 > math_floor(0 + reg6 / 2) + 1) {
      }
      if (0 > this.prefab.get_samples().length - 1) {
      }
      if (null == null) {
      }
      if (math_floor(0 + reg6 / 2) == -1) {
      }
      if (math_floor(0 + reg6 / 2) == this.prefab.get_samples().length - 1) {
        // get_samples@28205
        if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
        }
        new h3d.VectorImpl@664(0, 0, 0).x = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x;
        new h3d.VectorImpl@664(0, 0, 0).y = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y;
        new h3d.VectorImpl@664(0, 0, 0).z = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z;
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= this.prefab.get_samples().length - 1) {
      }
      // math_sqrt@15808
      if (math_sqrt(this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.x - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.x - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x + this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.y - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.y - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y + this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.z - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.z - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z) == 0) {
        // get_samples@28205
        if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
        }
        new h3d.VectorImpl@664(0, 0, 0).x = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x;
        new h3d.VectorImpl@664(0, 0, 0).y = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y;
        new h3d.VectorImpl@664(0, 0, 0).z = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z;
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= this.prefab.get_samples().length - 1) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= math_floor(0 + reg6 / 2)) {
      }
      // get_samples@28205
      if (this.prefab.get_samples().length <= this.prefab.get_samples().length - 1) {
      }
      new h3d.VectorImpl@664(0, 0, 0).x = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x + 1 - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t / this.prefab.get_samples().array[this.prefab.get_samples().length - 1].t - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.x - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.x;
      new h3d.VectorImpl@664(0, 0, 0).y = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y + 1 - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t / this.prefab.get_samples().array[this.prefab.get_samples().length - 1].t - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.y - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.y;
      new h3d.VectorImpl@664(0, 0, 0).z = this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z + 1 - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t / this.prefab.get_samples().array[this.prefab.get_samples().length - 1].t - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].t * this.prefab.get_samples().array[this.prefab.get_samples().length - 1].pos.z - this.prefab.get_samples().array[math_floor(0 + reg6 / 2)].pos.z;
      // globalToLocal@28221
      // math_sqrt@15808
      var dir = new h3d.VectorImpl@664(this.prefab.globalToLocal(new h3d.VectorImpl@664(0, 0, 0)).x - pos.x * 1 / math_sqrt(0), this.prefab.globalToLocal(new h3d.VectorImpl@664(0, 0, 0)).y - pos.y * 1 / math_sqrt(0), this.prefab.globalToLocal(new h3d.VectorImpl@664(0, 0, 0)).z - pos.z * 1 / math_sqrt(0));
      if (o.obj.x != pos.x) {
        if (true) {
          o.obj.flags = o.obj.flags || 1;
        }
        o.obj.flags = o.obj.flags && 1 ^ -1;
        if (true) {
          if (o.obj.flags && 131072 != 0) {
            o.obj.flags = o.obj.flags || 262144;
          }
        }
      }
      o.obj.x = pos.x;
      if (o.obj.y != pos.y) {
        if (true) {
          o.obj.flags = o.obj.flags || 1;
        }
        o.obj.flags = o.obj.flags && 1 ^ -1;
        if (true) {
          if (o.obj.flags && 131072 != 0) {
            o.obj.flags = o.obj.flags || 262144;
          }
        }
      }
      o.obj.y = pos.y;
      if (o.obj.z != pos.z) {
        if (true) {
          o.obj.flags = o.obj.flags || 1;
        }
        o.obj.flags = o.obj.flags && 1 ^ -1;
        if (true) {
          if (o.obj.flags && 131072 != 0) {
            o.obj.flags = o.obj.flags || 262144;
          }
        }
      }
      o.obj.z = pos.z;
      // setDirection@3950
      o.obj.setDirection(dir, null);
    }
  }
}

class prefab.SplineObjectSpawner extends hrt.prefab.l3d.Spline {
  var paths: hl.types.ArrayObj;
  var maxObjects: Int;
  var speed: Float;
  var cooldown: Float;
  var cooldownRandom: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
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

  static function __constructor__(parent: prefab.SplineObjectSpawner, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maxObjects = 0;
    // alloc_array@333
    // <none>@334
    this.paths = <none>(alloc_array([missing expr], 0));
    // __constructor__@28252
    __constructor__(this, parent, contextShared);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new prefab.SplineObjectSpawnerObject@33731(this, parent3d);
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
    // copyFromDynamic@28243
    this.copyFromDynamic(obj);
    if (obj["paths"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["paths"];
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
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = _elem;
      }
    }
    this.paths = target;
    if (obj["maxObjects"] != null) {
    }
    this.maxObjects = 0;
    if (obj["speed"] != null) {
    }
    this.speed = 0;
    if (obj["cooldown"] != null) {
    }
    this.cooldown = 0;
    if (obj["cooldownRandom"] != null) {
    }
    this.cooldownRandom = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@28244
    this.copyFromOther(obj);
    obj = obj;
    this.paths = obj.paths;
    this.maxObjects = obj.maxObjects;
    this.speed = obj.speed;
    this.cooldown = obj.cooldown;
    this.cooldownRandom = obj.cooldownRandom;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@28245
    obj = this.copyToDynamic(obj);
    if (this.paths.length > 0) {
      if (this.paths == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.paths;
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
      obj["paths"] = target;
    }
    if (this.maxObjects != 0) {
      obj["maxObjects"] = this.maxObjects;
    }
    if (this.speed != 0) {
      obj["speed"] = this.speed;
    }
    if (this.cooldown != 0) {
      obj["cooldown"] = this.cooldown;
    }
    if (this.cooldownRandom != 0) {
      obj["cooldownRandom"] = this.cooldownRandom;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@28246
    this.postCloneInit();
  }
}

