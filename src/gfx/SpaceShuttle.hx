// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$ShuttlePadSlot extends hl.Class {

  dynamic function __constructor__(pad: h3d.scene.Object, _: ent.b.ShuttlePad) {
    this.lastSecond = -1;
    this.lastMinute = -1;
    this.lastHour = -1;
    this.obj = obj;
    // closure : <none>@28976
    // find@3897
    this.textMesh = obj.find((o: h3d.scene.Object) -> {
      // check@14
      if (hrt.prefab.l3d.$Text3DMesh.check(o)) {
      }
      return null;
    });
    var iconObj = obj.cullingCollider("Icon");
    // check@14
    if (h3d.scene.$Mesh.check(iconObj)) {
    }
    this.icon = null;
    this.icon.flags = this.icon.flags && 2 ^ -1;
    var shuttleAnchorObj = obj.cullingCollider("ShuttleAnchor");
    if (shuttleAnchorObj != null) {
      // getRelPos@3920
      new h3d.VectorImpl@664(0, 0, 0).x = shuttleAnchorObj.getRelPos(pad.obj)._41;
      new h3d.VectorImpl@664(0, 0, 0).y = shuttleAnchorObj.getRelPos(pad.obj)._42;
      new h3d.VectorImpl@664(0, 0, 0).z = shuttleAnchorObj.getRelPos(pad.obj)._43;
    }
    this.localPosition = new h3d.VectorImpl@664(0, 0, 2);
  }
}

class gfx.$Path extends hl.Class {

  dynamic function __constructor__() {
    // alloc_bytes@14396
    // allocF64@57
    this.times = allocF64(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.points = <none>(alloc_array([missing expr], 0));
  }
}

class gfx.$SpaceShuttle extends hl.Class {

  dynamic function __constructor__(slot: gfx.SpaceShuttleManager, shuttleItem: Int, _: st.ItemBase) {
    this.dstDirLocal = new h3d.VectorImpl@664(1, 0, 0);
    this.mgr = mgr;
    this.slotIndex = slot;
    this.shuttleItem = shuttleItem;
    var b = mgr.building;
    // computePath@26391
    this.computePath();
  }

  dynamic function setObjPos(p: h3d.VectorImpl) {
    if (o.x != p.x) {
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
    o.x = p.x;
    if (o.y != p.y) {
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
    o.y = p.y;
    if (o.z != p.z) {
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
    o.z = p.z;
  }

  dynamic function smoothstep(b: Float, t: Float): Float {
    var x = 0;
    x = 1;
    x = t - a / b - a;
    return x * x * 3 - 2 * x;
  }

  dynamic function vecLerpTime(b: h3d.VectorImpl, out: h3d.VectorImpl, k: Float, dt: Float) {
    // math_pow@620
    out.x = a.x + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * b.x - a.x;
    // math_pow@620
    out.y = a.y + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * b.y - a.y;
    // math_pow@620
    out.z = a.z + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * b.z - a.z;
  }
}

class gfx.$SpaceShuttleManager extends hl.Class {

  dynamic function __constructor__(_: ent.b.ShuttlePad) {
    // alloc_array@333
    // <none>@334
    this.slots = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.shuttles = <none>(alloc_array([missing expr], 0));
    this.building = b;
    // closure : <none>@28975
    // findAll@3898
    var slotObjs = b.obj.findAll((o: h3d.scene.Object) -> {
      if (o.name == "slot") {
        return o;
      }
      return null;
    }, null);
    // getMaxSlots@26347
    var numSlots = b.getMaxSlots();
    while (numSlots > 0) {
      var i = 0;
      i++;
      if (slotObjs.length <= i) {
        var so = null;
      }
      so = slotObjs.array[i];
      var s = new gfx.ShuttlePadSlot@21756(so, b);
      // setActive@26378
      s.setActive(false);
      // push@64
    }
  }
}

class gfx.SpaceShuttleManager {
  var building: ent.b.ShuttlePad;
  var shuttles: hl.types.ArrayObj;
  var slots: hl.types.ArrayObj;

  static function __constructor__(b: gfx.SpaceShuttleManager, _: ent.b.ShuttlePad) {
    // alloc_array@333
    // <none>@334
    this.slots = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.shuttles = <none>(alloc_array([missing expr], 0));
    this.building = b;
    // closure : <none>@28975
    // findAll@3898
    var slotObjs = b.obj.findAll((o: h3d.scene.Object) -> {
      if (o.name == "slot") {
        return o;
      }
      return null;
    }, null);
    // getMaxSlots@26347
    var numSlots = b.getMaxSlots();
    while (numSlots > 0) {
      var i = 0;
      i++;
      if (slotObjs.length <= i) {
        var so = null;
      }
      so = slotObjs.array[i];
      var s = new gfx.ShuttlePadSlot@21756(so, b);
      // setActive@26378
      s.setActive(false);
      // push@64
    }
  }

  function remove() {
    while (this.shuttles.length > 0) {
      if (this.shuttles.length <= 0) {
        var s = null;
      }
      s = this.shuttles.array[0];
      0++;
      // remove@26386
      s.remove();
    }
    // alloc_array@333
    // <none>@334
    this.shuttles = <none>(alloc_array([missing expr], 0));
  }

  function get_spaceBase(): ent.SpaceBase {
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    return null;
  }

  function regularUpdate() {
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    var hub = null.spaceRoutes;
    while (this.shuttles.length > 0) {
      if (this.shuttles.length <= 0) {
        var s = null;
      }
      s = this.shuttles.array[0];
      0++;
      s.used = false;
    }
    // getRoutesWithBuilding@17432
    var routes = hub.getRoutesWithBuilding(this.building, false);
    while (routes.length > 0) {
      if (routes.length <= 0) {
        var route = null;
      }
      route = routes.array[0];
      0++;
      var shuttle = null;
      if (route.src != null) {
      }
      if (null == this.building) {
        var i = route.src.slotIndex;
        if (0 > i) {
          // decodeUnusedSlotIndex@26972
          i = decodeUnusedSlotIndex(i);
        }
        // getOrCreateShuttle@26374
        shuttle = this.getOrCreateShuttle(i, route.shuttle);
      }
      if (route.dst.building == this.building) {
        // getOrCreateShuttle@26374
        shuttle = this.getOrCreateShuttle(route.dst.slotIndex, route.shuttle);
      }
      if (shuttle == null) {
        continue;
      }
      shuttle.used = true;
      // regularUpdate@26394
      shuttle.regularUpdate(route);
      if (this.slots.length <= shuttle.slotIndex) {
        var slot = null;
      }
      slot = this.slots.array[shuttle.slotIndex];
      // regularUpdate@26375
      slot.regularUpdate(shuttle, route);
    }
    while (this.shuttles.length > 0) {
      if (this.shuttles.length <= 0) {
        shuttle = null;
      }
      shuttle = this.shuttles.array[0];
      0++;
      if (!shuttle.used) {
        // remove@26386
        shuttle.remove();
        if (this.slots.length <= shuttle.slotIndex) {
          slot = null;
        }
        slot = this.slots.array[shuttle.slotIndex];
        // setActive@26378
        slot.setActive(false);
      }
    }
    while (this.shuttles.length > 0) {
      reg10--;
      if (this.shuttles.length <= reg10) {
      }
      if (!this.shuttles.array[reg10].used) {
        // remove@74
      }
    }
  }

  function update(_: Float) {
    while (this.shuttles.length > 0) {
      if (this.shuttles.length <= 0) {
        var s = null;
      }
      s = this.shuttles.array[0];
      0++;
      // update@26395
      s.update(dt);
    }
  }

  function getOrCreateShuttle(item: Int, _: st.ItemBase): gfx.SpaceShuttle {
    while (this.shuttles.length > 0) {
      if (this.shuttles.length <= 0) {
        var s = null;
      }
      s = this.shuttles.array[0];
      0++;
      if (s.slotIndex == slotIndex) {
        return s;
      }
    }
    s = new gfx.SpaceShuttle@21758(this, slotIndex, item);
    // push@64
    return s;
  }
}

// <failed to decompile class gfx.ShuttlePadSlot>

class gfx.SpaceShuttle extends lib.GameAccess {
  var slotIndex: Int;
  var beginTime: Float;
  var endTime: Float;
  var state: other;
  var used: Bool;
  var dstDirLocal: h3d.VectorImpl;
  var mgr: gfx.SpaceShuttleManager;
  var outPath: gfx.Path;
  var shuttleItem: st.ItemBase;
  var obj: h3d.scene.Object;
  var crateObj: h3d.scene.Object;

  static function __constructor__(mgr: gfx.SpaceShuttle, slot: gfx.SpaceShuttleManager, shuttleItem: Int, _: st.ItemBase) {
    this.dstDirLocal = new h3d.VectorImpl@664(1, 0, 0);
    this.mgr = mgr;
    this.slotIndex = slot;
    this.shuttleItem = shuttleItem;
    var b = mgr.building;
    // computePath@26391
    this.computePath();
  }

  static function setObjPos(o: h3d.scene.Object, p: h3d.VectorImpl) {
    if (o.x != p.x) {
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
    o.x = p.x;
    if (o.y != p.y) {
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
    o.y = p.y;
    if (o.z != p.z) {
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
    o.z = p.z;
  }

  static function smoothstep(a: Float, b: Float, t: Float): Float {
    var x = 0;
    x = 1;
    x = t - a / b - a;
    return x * x * 3 - 2 * x;
  }

  static function vecLerpTime(a: h3d.VectorImpl, b: h3d.VectorImpl, out: h3d.VectorImpl, k: Float, dt: Float) {
    // math_pow@620
    out.x = a.x + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * b.x - a.x;
    // math_pow@620
    out.y = a.y + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * b.y - a.y;
    // math_pow@620
    out.z = a.z + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * b.z - a.z;
  }

  function remove() {
    // removeObject@26387
    this.removeObject();
  }

  function removeObject() {
    if (this.obj != null) {
      if (this.obj != null) {
        if (this.obj.parent != null) {
          // removeChild@3915
          this.obj.parent.removeChild(this.obj);
        }
      }
      this.obj = null;
    }
  }

  function initObject() {
    // removeObject@26387
    this.removeObject();
    // getInfo@6670
    var inf = this.shuttleItem.getInfo();
    var path = inf.visual.model;
    if (path == null) {
      // loadCache@11798
      path = get_loader().loadCache("prefabs/MissingModelPlaceholder.prefab", hrt.prefab.$Resource).entry.<field10>();
    }
    // load@14468
    var model = load(path);
    // createObjectFromModel@11780
    this.obj = createObjectFromModel(model);
    // addChild@3909
    $Game._inst.s3d.addChild(this.obj);
    this.crateObj = this.obj.cullingCollider("CargoCrate_Big");
    if (this.crateObj != null) {
      this.crateObj.flags = this.crateObj.flags && 2 ^ -1;
    } else {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Crate object not found");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Crate object not found", false, new dynobj@10325(), null, null);
    }
  }

  function setHasCargo(_: Bool) {
    if (this.crateObj != null) {
      if (b) {
        this.crateObj.flags = this.crateObj.flags || 2;
      } else {
        this.crateObj.flags = this.crateObj.flags && 2 ^ -1;
      }
    }
  }

  function requireObject(): Bool {
    if (this.obj == null) {
      // initObject@26388
      this.initObject();
      return true;
    }
    return false;
  }

  function computePath() {
    var front.x = 1;
    var front.y = 0;
    var front.z = 0;
    var up.x = 0;
    var up.y = 0;
    var up.z = 1;
    var ascendHeight = 50;
    var stage1Distance = 500;
    var stage2Distance = 2000;
    this.outPath = new gfx.Path@21759();
    var p0 = new h3d.VectorImpl@664(0, 0, 0);
    var p1 = new h3d.VectorImpl@664(0, 0, ascendHeight);
    var p2 = new h3d.VectorImpl@664(p1.x + front.x + up.x * stage1Distance, p1.y + front.y + up.y * stage1Distance, p1.z + front.z + up.z * stage1Distance);
    var p3 = new h3d.VectorImpl@664(p2.x + front.x * stage2Distance, p2.y + front.y * stage2Distance, p2.z + front.z * stage2Distance);
    // addPoint@26397
    this.outPath.addPoint(p0, 0);
    // addPoint@26397
    this.outPath.addPoint(p0, 5);
    // addPoint@26397
    this.outPath.addPoint(p1, 15);
    // addPoint@26397
    this.outPath.addPoint(p2, 25);
    // addPoint@26397
    this.outPath.addPoint(p3, 30);
  }

  function updateDirLocal(_: st.SpaceRoute) {
    var building = this.mgr.building;
    var dst = if (route.dst.building == building) {
      if (route.src != null) {
        route.src.building;
      } else {
        null;
      };
    } else {
      route.dst.building;
    };
    if (dst != null) {
      // isOfType@387
      if (isOfType(dst, ent.$System)) {
      } else {
        // get_system@5483
      }
      // isOfType@387
      if (isOfType(building, ent.$System)) {
      } else {
        // get_system@5483
      }
    } else {
      // math_sqrt@15808
    }
    var dir.x = new h3d.VectorImpl@664(dst.x + dst.get_system().x, dst.y + dst.get_system().y, dst.z + dst.get_system().z).x - new h3d.VectorImpl@664(building.x + building.get_system().x, building.y + building.get_system().y, building.z + building.get_system().z).x * 1 / math_sqrt(0);
    var dir.y = new h3d.VectorImpl@664(dst.x + dst.get_system().x, dst.y + dst.get_system().y, dst.z + dst.get_system().z).y - new h3d.VectorImpl@664(building.x + building.get_system().x, building.y + building.get_system().y, building.z + building.get_system().z).y * 1 / math_sqrt(0);
    var dir.z = new h3d.VectorImpl@664(dst.x + dst.get_system().x, dst.y + dst.get_system().y, dst.z + dst.get_system().z).z - new h3d.VectorImpl@664(building.x + building.get_system().x, building.y + building.get_system().y, building.z + building.get_system().z).z * 1 / math_sqrt(0);
    // getRotation@5721
    // toMatrix@4363
    var trans = building.getRotation().toMatrix(null);
    trans._41 = building.x;
    trans._42 = building.y;
    trans._43 = building.z;
    var _this.x = trans._11;
    var _this.y = trans._12;
    var _this.z = trans._13;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    _this.x = trans._21;
    _this.y = trans._22;
    _this.z = trans._23;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    var flatDir.x = _this.x * dir.x + _this.y * dir.y + _this.z * dir.z * 1 / math_sqrt(0);
    var flatDir.y = _this.x * dir.x + _this.y * dir.y + _this.z * dir.z * 1 / math_sqrt(0);
    var flatDir.z = 0 * 1 / math_sqrt(0);
    this.dstDirLocal.x = flatDir.x;
    this.dstDirLocal.y = flatDir.y;
    this.dstDirLocal.z = flatDir.z;
  }

  function rotateByDirLocal(_: h3d.VectorImpl): h3d.VectorImpl {
    var bx = this.dstDirLocal;
    var bz.x = 0;
    var bz.y = 0;
    var bz.z = 1;
    var by.x = bx.y * bz.z - bx.z * bz.y;
    var by.y = bx.z * bz.x - bx.x * bz.z;
    var by.z = bx.x * bz.y - bx.y * bz.x;
    return new h3d.VectorImpl@664(bx.x * posLocal.x + by.x * posLocal.y + bz.x * posLocal.z, bx.y * posLocal.x + by.y * posLocal.y + bz.y * posLocal.z, bx.z * posLocal.x + by.z * posLocal.y + bz.z * posLocal.z);
  }

  function regularUpdate(_: st.SpaceRoute) {
    // isEmpty@21686
    // setHasCargo@26389
    this.setHasCargo(!isEmpty(route.cargo));
    switch (route.state.constructorIndex) {
      case 0:
        this.state = [unknown enum variant];
      case 1:
        var prevState = this.state;
        if (route.dst.building == this.mgr.building) {
        }
        this.state = [unknown enum variant];
        this.beginTime = route.startTime;
        this.endTime = route.endTime;
        if (prevState != this.state) {
          // updateDirLocal@26392
          this.updateDirLocal(route);
        }
    }
  }

  function update(_: Float) {
    var now = $Game._inst.state.time;
    switch (this.state.constructorIndex) {
      case 0:
        var building = this.mgr.building;
        var slot = if (this.mgr.slots.length <= this.slotIndex) {
          null;
        } else {
          this.mgr.slots.array[this.slotIndex];
        };
        // getRotation@5721
        // toMatrix@4363
        var bTrans = building.getRotation().toMatrix(null);
        bTrans._41 = building.x;
        bTrans._42 = building.y;
        bTrans._43 = building.z;
        var posSys.x = slot.localPosition.x;
        var posSys.y = slot.localPosition.y;
        var posSys.z = slot.localPosition.z;
        // math_sin@16701
        posSys.z = posSys.z + math_sin(now * 2) * 0.1;
        posSys.x = posSys.x * bTrans._11 + posSys.y * bTrans._21 + posSys.z * bTrans._31 + bTrans._41;
        posSys.y = posSys.x * bTrans._12 + posSys.y * bTrans._22 + posSys.z * bTrans._32 + bTrans._42;
        posSys.z = posSys.x * bTrans._13 + posSys.y * bTrans._23 + posSys.z * bTrans._33 + bTrans._43;
        // requireObject@26390
        if (!this.requireObject()) {
          // math_pow@620
          posSys.x = this.obj.x + 1 - math_pow(0.99, dt * hxd.$Timer.wantedFPS) * posSys.x - this.obj.x;
          // math_pow@620
          posSys.y = this.obj.y + 1 - math_pow(0.99, dt * hxd.$Timer.wantedFPS) * posSys.y - this.obj.y;
          // math_pow@620
          posSys.z = this.obj.z + 1 - math_pow(0.99, dt * hxd.$Timer.wantedFPS) * posSys.z - this.obj.z;
        }
        if (this.obj.x != posSys.x) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.x = posSys.x;
        if (this.obj.y != posSys.y) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.y = posSys.y;
        if (this.obj.z != posSys.z) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.z = posSys.z;
        // getRotationQuat@3952
        // getRotation@5721
        this.obj.getRotationQuat().x = building.getRotation().x;
        this.obj.getRotationQuat().y = building.getRotation().y;
        this.obj.getRotationQuat().z = building.getRotation().z;
        this.obj.getRotationQuat().w = building.getRotation().w;
      case 1:
        // updateMoving@26396
        this.updateMoving(this.endTime - now, dt, -1);
      case 2:
        // updateMoving@26396
        this.updateMoving(now - this.beginTime, dt, 1);
    }
  }

  function updateMoving(dt: Float, dstScale: Float, _: Float) {
    // getDuration@26398
    // removeObject@26387
    this.removeObject();
    var building = this.mgr.building;
    var slot = if (this.mgr.slots.length <= this.slotIndex) {
      null;
    } else {
      this.mgr.slots.array[this.slotIndex];
    };
    // getRotation@5721
    // toMatrix@4363
    var bTrans = building.getRotation().toMatrix(null);
    bTrans._41 = building.x;
    bTrans._42 = building.y;
    bTrans._43 = building.z;
    // getRotation@5721
    var bRot = building.getRotation();
    var dRot = new h3d.Quat@656(null, null, null, null);
    dRot = new h3d.Quat@656(new h3d.VectorImpl@664(this.dstDirLocal.x * dstScale, this.dstDirLocal.y * dstScale, this.dstDirLocal.z * dstScale), new h3d.VectorImpl@664(0, 0, 1));
    // multiply@4352
    dRot.multiply(bRot, dRot);
    // indexOf@26399
    if (this.outPath.indexOf(t) + 1 == this.outPath.times.length) {
      if (this.outPath.points.length <= this.outPath.indexOf(t)) {
      }
    } else {
      if (this.outPath.times.length <= this.outPath.indexOf(t) + 1) {
      }
      if (this.outPath.times.length <= this.outPath.indexOf(t)) {
      }
      if (this.outPath.times.length <= this.outPath.indexOf(t)) {
      }
      if (this.outPath.points.length <= this.outPath.indexOf(t)) {
      }
      if (this.outPath.points.length <= this.outPath.indexOf(t) + 1) {
      }
      new h3d.VectorImpl@664(0, 0, 0).x = this.outPath.points.array[this.outPath.indexOf(t)].x + t - this.outPath.times.bytes[this.outPath.indexOf(t) << 3] / this.outPath.times.bytes[this.outPath.indexOf(t) + 1 << 3] - this.outPath.times.bytes[this.outPath.indexOf(t) << 3] * this.outPath.points.array[this.outPath.indexOf(t) + 1].x - this.outPath.points.array[this.outPath.indexOf(t)].x;
      new h3d.VectorImpl@664(0, 0, 0).y = this.outPath.points.array[this.outPath.indexOf(t)].y + t - this.outPath.times.bytes[this.outPath.indexOf(t) << 3] / this.outPath.times.bytes[this.outPath.indexOf(t) + 1 << 3] - this.outPath.times.bytes[this.outPath.indexOf(t) << 3] * this.outPath.points.array[this.outPath.indexOf(t) + 1].y - this.outPath.points.array[this.outPath.indexOf(t)].y;
      new h3d.VectorImpl@664(0, 0, 0).z = this.outPath.points.array[this.outPath.indexOf(t)].z + t - this.outPath.times.bytes[this.outPath.indexOf(t) << 3] / this.outPath.times.bytes[this.outPath.indexOf(t) + 1 << 3] - this.outPath.times.bytes[this.outPath.indexOf(t) << 3] * this.outPath.points.array[this.outPath.indexOf(t) + 1].z - this.outPath.points.array[this.outPath.indexOf(t)].z;
    }
    var posSys.x = this.dstDirLocal.x * new h3d.VectorImpl@664(0, 0, 0).x + this.dstDirLocal.y * 1 - this.dstDirLocal.z * 0 * new h3d.VectorImpl@664(0, 0, 0).y + 0 * new h3d.VectorImpl@664(0, 0, 0).z + slot.localPosition.x;
    var posSys.y = this.dstDirLocal.y * new h3d.VectorImpl@664(0, 0, 0).x + this.dstDirLocal.z * 0 - this.dstDirLocal.x * 1 * new h3d.VectorImpl@664(0, 0, 0).y + 0 * new h3d.VectorImpl@664(0, 0, 0).z + slot.localPosition.y;
    var posSys.z = this.dstDirLocal.z * new h3d.VectorImpl@664(0, 0, 0).x + this.dstDirLocal.x * 0 - this.dstDirLocal.y * 0 * new h3d.VectorImpl@664(0, 0, 0).y + 1 * new h3d.VectorImpl@664(0, 0, 0).z + slot.localPosition.z;
    posSys.x = posSys.x * bTrans._11 + posSys.y * bTrans._21 + posSys.z * bTrans._31 + bTrans._41;
    posSys.y = posSys.x * bTrans._12 + posSys.y * bTrans._22 + posSys.z * bTrans._32 + bTrans._42;
    posSys.z = posSys.x * bTrans._13 + posSys.y * bTrans._23 + posSys.z * bTrans._33 + bTrans._43;
    // requireObject@26390
    if (!this.requireObject()) {
      // math_pow@620
      posSys.x = this.obj.x + 1 - math_pow(0.99, dt * hxd.$Timer.wantedFPS) * posSys.x - this.obj.x;
      // math_pow@620
      posSys.y = this.obj.y + 1 - math_pow(0.99, dt * hxd.$Timer.wantedFPS) * posSys.y - this.obj.y;
      // math_pow@620
      posSys.z = this.obj.z + 1 - math_pow(0.99, dt * hxd.$Timer.wantedFPS) * posSys.z - this.obj.z;
    }
    if (this.obj.x != posSys.x) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = posSys.x;
    if (this.obj.y != posSys.y) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = posSys.y;
    if (this.obj.z != posSys.z) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = posSys.z;
    var dstFacingAmount = t - 5 / 10 * t - 5 / 10 * 3 - 2 * t - 5 / 10;
    var rot = new h3d.Quat@656(null, null, null, null);
    rot = new h3d.Quat@656(bRot, dRot, dstFacingAmount);
    // getRotationQuat@3952
    this.obj.getRotationQuat().x = rot.x;
    this.obj.getRotationQuat().y = rot.y;
    this.obj.getRotationQuat().z = rot.z;
    this.obj.getRotationQuat().w = rot.w;
  }
}

class gfx.Path {
  var points: hl.types.ArrayObj;
  var times: hl.types.ArrayBytes_Float;

  static function __constructor__(_: gfx.Path) {
    // alloc_bytes@14396
    // allocF64@57
    this.times = allocF64(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.points = <none>(alloc_array([missing expr], 0));
  }

  function addPoint(t: h3d.VectorImpl, _: Float) {
    // push@64
    if (0 <= t) {
    }
    if (this.times.length > 0) {
      if (this.times.length <= this.times.length - 1) {
      }
      // thrown@23
      throw thrown("Invalid time")
    }
    // push@166
  }

  function getDuration(): Float {
    if (this.times.length == 0) {
      return 0;
    }
    if (this.times.length <= this.times.length - 1) {
    }
    return this.times.bytes[this.times.length - 1 << 3];
  }

  function indexOf(_: Float): Int {
    while (this.times.length > 0) {
      if (this.times.length <= 0) {
        var kt = 0;
      }
      kt = this.times.bytes[0 << 3];
      var i = 0;
      i++;
      if (i - 1 > 0) {
        return i - 1;
      }
      return 0;
    }
    return this.times.length - 1;
  }

  function sampleLinear(_: Float): h3d.VectorImpl {
    // indexOf@26399
    var i0 = this.indexOf(t);
    var i1 = i0 + 1;
    if (i1 == this.times.length) {
      if (this.points.length <= i0) {
      }
      return new h3d.VectorImpl@664(this.points.array[i0].x, this.points.array[i0].y, this.points.array[i0].z);
    }
    if (this.times.length <= i1) {
    }
    if (this.times.length <= i0) {
    }
    var den = this.times.bytes[i1 << 3] - this.times.bytes[i0 << 3];
    if (this.times.length <= i0) {
    }
    var f = 0;
    f = 1;
    f = t - this.times.bytes[i0 << 3] / den;
    var p0 = if (this.points.length <= i0) {
      null;
    } else {
      this.points.array[i0];
    };
    var p1 = if (this.points.length <= i1) {
      null;
    } else {
      this.points.array[i1];
    };
    var p = new h3d.VectorImpl@664(0, 0, 0);
    p.x = p0.x + f * p1.x - p0.x;
    p.y = p0.y + f * p1.y - p0.y;
    p.z = p0.z + f * p1.z - p0.z;
    return p;
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.Object {
  if (o.name == "slot") {
    return o;
  }
  return null;
}

static function <none>(o: h3d.scene.Object): hrt.prefab.l3d.Text3DMesh {
  // check@14
  if (hrt.prefab.l3d.$Text3DMesh.check(o)) {
  }
  return null;
}

