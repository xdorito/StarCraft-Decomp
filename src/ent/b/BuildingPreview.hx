// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$BuildingPreview extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(planet: ent.SpaceBase, kind: ent.Planet, localPersona: <none>, _: ent.Persona) {
    this.databaseFlags = this.databaseFlags || 2;
    this.databaseFlags = this.databaseFlags || 1;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // set_planet@5511
    // get_system@5483
    this._system = planet.get_system();
    if (localPersona != null) {
      // closure : <none>@28172
      // rpcCreateBuildingPreview@10190
      localPersona.rpcCreateBuildingPreview(base, kind, this.<none>);
    }
    // getClass@15771
    if (getClass(this) == ent.b.$BuildingPreview) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.BuildingPreview extends ent.b.BaseBuilding {
  var replicator: ent.b.BuildingPreviewReplicator;
  var validityFx: gfx.FxHandler;
  static var __clid: Int;

  static function __constructor__(base: ent.b.BuildingPreview, planet: ent.SpaceBase, kind: ent.Planet, localPersona: <none>, _: ent.Persona) {
    this.databaseFlags = this.databaseFlags || 2;
    this.databaseFlags = this.databaseFlags || 1;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // set_planet@5511
    // get_system@5483
    this._system = planet.get_system();
    if (localPersona != null) {
      // closure : <none>@28172
      // rpcCreateBuildingPreview@10190
      localPersona.rpcCreateBuildingPreview(base, kind, this.<none>);
    }
    // getClass@15771
    if (getClass(this) == ent.b.$BuildingPreview) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function hasPhysics(): Bool {
    return false;
  }

  function initElements() {}

  function canBatch(): Bool {
    return false;
  }

  function update(_: Float) {
    // update@5643
    this.update(dt);
    if (this.replicator != null) {
      // updateFromPreview@17326
      this.replicator.updateFromPreview(this);
    }
  }

  function onRemove() {
    // onRemove@5723
    this.onRemove();
    if (this.replicator != null) {
      // rpcRemove@17356
      this.replicator.rpcRemove();
      this.replicator = null;
    }
  }

  function initObject() {
    // initObject@5640
    this.initObject();
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    this.validityFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Validity.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // setValidFx@17295
    this.setValidFx(this.enabled);
    while (this.obj.children(null, null).length > 0) {
      if (this.obj.children(null, null).length <= 0) {
        var m = null;
      }
      m = this.obj.children(null, null).array[0];
      0++;
      // set_castShadows@4571
    }
    // closure : <none>@28173
    if ((o: h3d.scene.Object) -> {
      if (o.name == "Collide") {
        o.flags = o.flags && 2 ^ -1;
      }
      if (o.name == "Interactive") {
        o.flags = o.flags && 2 ^ -1;
      }
    } == null) {
    } else {
      // closure : <none>@28174
    }
    // find@3897
    this.dirtyBounds = true;
  }

  function setValidFx(_: Bool) {
    if (valid) {
    }
    // setParameter@6019
    this.validityFx.setParameter("validity", 0);
  }

  function makeHud(): h2d.Object {
    return null;
  }

  function initInteractive() {}

  function isValid(): Bool {
    if (this.enabled) {
      if (this.obj != null) {
        if (this.obj.flags && 2 != 0) {
        }
      }
      if (null != null) {
      }
      if (null) {
      }
      return false;
    }
    return false;
  }

  function isInWorld(): Bool {
    return true;
  }

  function show(enabled: Bool, _: other) {
    enabled = if (enabled == null) {
      false;
    } else {
      enabled;
    };
    if (this.obj != null) {
      if (this.obj.flags && 2 != 0) {
      }
    }
    if (null != null) {
    }
    var wasVisible = if (null) {
      true;
    } else {
      false;
    };
    if (this.obj != null) {
      if (b) {
        this.obj.flags = this.obj.flags || 2;
      } else {
        this.obj.flags = this.obj.flags && 2 ^ -1;
      }
    }
    if (!b) {
      return;
    }
    if (wasVisible) {
    }
    if (this.enabled != enabled) {
      // setValidFx@17295
      this.setValidFx(enabled);
      // set_enabled@5784
    }
  }

  function getCLID(): Int {
    return ent.b.$BuildingPreview.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

static function <none>(r: ent.b.BuildingPreview, _: ent.b.BuildingPreviewReplicator) {
  if (r.obj != null) {
    r.replicator = reg1;
  } else {
    // rpcRemove@17356
    reg1.rpcRemove();
  }
}

static function <none>(o: h3d.scene.Object) {
  if (o.name == "Collide") {
    o.flags = o.flags && 2 ^ -1;
  }
  if (o.name == "Interactive") {
    o.flags = o.flags && 2 ^ -1;
  }
}

static function <none>(_: Function, _: h3d.scene.Object): Dynamic {
  reg0(reg1);
  return null;
}

