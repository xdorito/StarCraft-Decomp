// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.BatchLoader {
  var inForbiddenParent: Int;
  var curBatchID: Int;
  var interior: h3d.scene.Object;
  var exterior: h3d.scene.Object;
  var batchRoot: h3d.scene.Object;
  var toBatch: hl.types.ArrayObj;
  var batchers: hl.types.ArrayObj;
  var physics: hl.types.ArrayObj;

  static function __constructor__(_: ent.BatchLoader) {
    // alloc_array@333
    // <none>@334
    this.physics = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.batchers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.toBatch = <none>(alloc_array([missing expr], 0));
    this.curBatchID = 0;
    this.inForbiddenParent = 0;
  }

  function loadPrefab(parent: hrt.prefab.Resource, _: h3d.scene.Object) {
    var sh = new hrt.prefab.ContextShared@775(res.entry.<field10>(), null, parent, null);
    this.batchRoot = parent;
    // closure : makePrefab@11635
  }

  function getBatcher(_: Int): h3d.scene.Batcher {
    var batcher = if (this.batchers.length <= batchID) {
      null;
    } else {
      this.batchers.array[batchID];
    };
    if (batcher == null) {
      switch (batchID) {
        default:
          // thrown@23
          throw thrown("assert")
          var root = this.batchRoot;
        case 1:
          root = this.interior;
        case 2:
          root = this.exterior;
      }
      batcher = new h3d.scene.Batcher@1190(root, $Game._inst.s3d.renderer, null, null);
      if (this.batchers.length <= batchID) {
      }
      this.batchers.array[batchID] = batcher;
    }
    return batcher;
  }

  function flushBatches() {
    while (this.toBatch.length > 0) {
      if (this.toBatch.length <= 0) {
      }
      reg4++;
      var batchID = 0;
      var objs = this.toBatch.array[0];
      if (objs == null) {
        continue;
      }
      while (objs.length > 0) {
        if (objs.length <= 0) {
          var obj = null;
        }
        obj = objs.array[0];
        0++;
        var hasFwdAlpha = false;
        while (obj.children(null, null).length > 0) {
          if (obj.children(null, null).length <= 0) {
            var mat = null;
          }
          mat = obj.children(null, null).array[0];
          0++;
          // set_staticShadows@4573
          if (!hasFwdAlpha) {
            if (mat.passes.name != "forwardAlpha") {
            }
          }
          hasFwdAlpha = true;
        }
        if (hasFwdAlpha) {
          continue;
        }
        // getBatcher@11628
        var batcher = this.getBatcher(batchID);
        // addInstance@5833
        var instance = batcher.addInstance(obj, null);
        // getAbsPos@3919
        // getInvPos@3902
        // multiply@4170
        new h3d.MatrixImpl@649().multiply(obj.getAbsPos(), batcher.getInvPos());
        batcher.name(instance, new h3d.MatrixImpl@649(), null, null);
        // getMeshes@3905
        var meshes = obj.getMeshes(null);
        while (meshes.length > 0) {
          if (meshes.length <= 0) {
            var m = null;
          }
          m = meshes.array[0];
          0++;
          // meshToShapes@12242
          var shapes = meshToShapes(m, null);
          if (shapes != null) {
            // getRelPos@3920
            // push@64
          }
        }
        if (obj != null) {
          if (obj.parent != null) {
            // removeChild@3915
            obj.parent.removeChild(obj);
          }
        }
      }
    }
  }

  function batchModel(_: hrt.prefab.Prefab) {
    // isOfType@387
    if (isOfType(p, hrt.prefab.fx.$Swarm)) {
      return;
    }
    var model = p;
    // isOfType@387
    if (!isOfType(model.local3d, h3d.scene.$Skin)) {
    }
    if (model.animation != null) {
      return;
    }
    var objs = if (this.toBatch.length <= this.curBatchID) {
      null;
    } else {
      objs.array[this.curBatchID];
    };
    if (objs == null) {
      // alloc_array@333
      // <none>@334
      objs = <none>(alloc_array([missing expr], 0));
      if (this.toBatch.length <= this.curBatchID) {
        // __expand@84
        this.toBatch.__expand(this.curBatchID);
      }
      this.toBatch.array[this.curBatchID] = objs;
    }
    if (model._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (model.local3d.children.length <= 0) {
      }
    }
    // push@64
  }

  function isForbiddenParent(_: hrt.prefab.Prefab): Bool {
    // isOfType@387
    if (!isOfType(p, hrt.prefab.fx.$FX)) {
      // isOfType@387
    }
    var isFx = if (!isOfType(p, hrt.prefab.fx.$SubFX)) {
      false;
    } else {
      true;
    };
    // getCdbType@4796
    var isProps = if (p.getCdbType() != null) {
      true;
    } else {
      false;
    };
    // isOfType@387
    var isLookAt = isOfType(p, hrt.prefab.fx.$LookAt);
    var isImpostor = if (p.name == "impostor") {
      true;
    } else {
      false;
    };
    // isOfType@387
    var isShip = isOfType(p, prefab.$Ship);
    if (!isImpostor) {
      if (!isLookAt) {
        if (!isFx) {
          if (!isProps) {
          }
        }
      }
    }
    if (!isShip) {
    }
    return true;
  }

  function isBatchable(_: hrt.prefab.Prefab): Bool {
    if (this.inForbiddenParent == 0) {
    }
    if (p._children() == "model") {
    }
    return false;
  }

  function getBatchID(_: <none>): Int {
    if (name != null) {
      if (name.length == 8) {
        // string_compare@2484
      }
    }
    if (string_compare(name.bytes, "exterior", name.length) != 0) {
      if (name != null) {
        if (name.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(name.bytes, "interior", name.length) != 0) {
      return 0;
      return 2;
    }
    return 1;
  }

  function maskNavmesh(_: hrt.prefab.Prefab) {
    // getCdbType@4796
    var cdbType = p.getCdbType();
    if (cdbType == "specialProps") {
      var spe = p.props;
      if (spe.kind != null) {
        if (spe.kind == 5) {
          // check@14
          if (hrt.prefab.$Object3D.check(p)) {
          }
          if (null != null) {
          }
          if (null != null) {
            null.flags = null.flags && 2 ^ -1;
          }
        }
      }
    }
  }

  function makePrefab(_: hrt.prefab.Prefab) {
    // isForbiddenParent@11631
    var isForbidden = this.isForbiddenParent(p);
    if (isForbidden) {
      this.inForbiddenParent++;
      this.inForbiddenParent = this.inForbiddenParent;
    }
    var prevBatchID = this.curBatchID;
    if (this.curBatchID == 0) {
      // getBatchID@11633
      this.curBatchID = this.getBatchID(p.name);
    }
    if (prevBatchID == 0) {
      if (this.curBatchID != 0) {
        var obj = p.local3d;
        switch (this.curBatchID) {
          default:
            // thrown@23
            throw thrown("assert")
            this.interior = obj;
          case 2:
            this.exterior = obj;
        }
      }
    }
    // isBatchable@11632
    if (this.isBatchable(p)) {
      // batchModel@11630
      this.batchModel(p);
    } else {
      // maskNavmesh@11634
      this.maskNavmesh(p);
    }
    this.curBatchID = prevBatchID;
    if (isForbidden) {
      this.inForbiddenParent--;
      this.inForbiddenParent = this.inForbiddenParent;
    }
  }
}

class ent.$BatchLoader extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.physics = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.batchers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.toBatch = <none>(alloc_array([missing expr], 0));
    this.curBatchID = 0;
    this.inForbiddenParent = 0;
  }
}

