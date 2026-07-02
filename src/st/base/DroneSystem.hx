// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.base.DroneSystem extends st.State {
  var routes: hxbit.ArrayProxyData;
  var routesDynData: hl.types.ArrayObj;
  var drones: hl.types.ArrayObj;
  var paths: hl.types.ArrayObj;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.base.DroneSystem) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
        }
        __ctx.getInt()--;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        if (__ctx.getInt() && 1 != 0) {
        }
        if (__ctx.getInt() && 2 != 0) {
          reg13++;
          __ctx.inPos = reg13;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
        }
        if (__ctx.getInt() && 4 != 0) {
        }
        // getInt@5133
        e0 = new hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1@14113(__ctx.input.getFloat(__ctx.inPos), __ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid), doUnserialize(__ctx), __ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid), __ctx.getInt());
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
          }
          e0 = new hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1@14113(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_routes@17519
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.base.DroneSystem) {
    if (__this.routes == null) {
    }
    if (__this.routes.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.routes.array.length + 1);
      while (__this.routes.array.length > 0) {
        if (__this.routes.array.length <= 0) {
        }
        0++;
        if (__this.routes.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.routes.array.array[0].from != null) {
        }
        if (__this.routes.array.array[0].item != null) {
        }
        if (__this.routes.array.array[0].to != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 || 2 || 4 + 1);
        // addFloat@5124
        __ctx.addFloat(__this.routes.array.array[0].deployTime);
        if (0 || 1 || 2 || 4 && 1 != 0) {
          if (__this.routes.array.array[0].from == null) {
          }
          if (__this.routes.array.array[0].from. == null) {
            __this.routes.array.array[0].from. = __this.routes.array.array[0].from;
          }
          __ctx.input(__this.routes.array.array[0].from);
        }
        if (0 || 1 || 2 || 4 && 2 != 0) {
          if (__this.routes.array.array[0].item == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
        }
        if (0 || 1 || 2 || 4 && 4 != 0) {
          if (__this.routes.array.array[0].to == null) {
          }
          if (__this.routes.array.array[0].to. == null) {
            __this.routes.array.array[0].to. = __this.routes.array.array[0].to;
          }
          __ctx.input(__this.routes.array.array[0].to);
        }
        // addInt@5121
        __ctx.addInt(__this.routes.array.array[0].transferIndex);
      }
    }
  }

  static function __constructor__(base: st.base.DroneSystem, _: ent.SpaceBase) {
    // alloc_array@333
    // <none>@334
    this.paths = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.drones = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.routesDynData = <none>(alloc_array([missing expr], 0));
    // __constructor__@5334
    __constructor__(this, base);
    // getClass@15771
    if (getClass(this) == st.base.$DroneSystem) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_spaceBase(): ent.SpaceBase {
    return this.parentState;
  }

  function patch(_: Function) {
    // patch@5077
    reg2.patch(afterInit);
    while (this.routes.array.length > 0) {
      reg8--;
      if (this.routes.array.length <= reg8) {
      }
      if (this.routes.array.array[reg8] != null) {
        if (this.routes.array.array[reg8].from != null) {
          // isRemoved@5414
          if (!this.routes.array.array[reg8].from.isRemoved()) {
            if (this.routes.array.array[reg8].to != null) {
              // isRemoved@5414
              if (!this.routes.array.array[reg8].to.isRemoved()) {
              }
            }
          }
        }
      }
      if (this.routes.array.array[reg8].item == null) {
      }
      if (this.routes.array.array[reg8].from.<field112>(this.routes.array.array[reg8].item, true) != [unknown enum variant]) {
        if (this.routes.array.array[reg8].to.<field112>(this.routes.array.array[reg8].item, false) != [unknown enum variant]) {
        }
      }
      if (true) {
        // remove@74
        if (this.routes.array.remove(this.routes.array.array[reg8])) {
          if (this.routes.array.array[reg8] != null) {
            // unbindHost@22258
            this.routes.array.array[reg8].unbindHost();
          }
          if (this.routes.obj != null) {
          }
        }
      }
    }
  }

  function init() {
    // init@5065
    reg1.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // resize@83
      reg1.routesDynData.resize(0);
      if (reg1.routes == null) {
      }
      while (reg1.routes.array.length > 0) {
        reg8++;
        if (reg1.routes.array.length <= 0) {
        }
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        if (reg1.routes.array.array[0].transferIndex == 0) {
        }
        // push@64
      }
    }
  }

  function postInit(): Bool {
    // postInit@5066
    if (!this.postInit()) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // closure : <none>@41880
    }
    return true;
  }

  function onRemove() {
    // onRemove@5075
    reg1.onRemove();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // alloc_array@333
      // <none>@334
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
              new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
            }
            // bindHost@22257
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_routes@17519
      // alloc_array@333
      // <none>@334
      this.routesDynData = <none>(alloc_array([missing expr], 0));
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      while (this.drones.length > 0) {
        if (this.drones.length <= 0) {
        }
        0++;
        // remove@5078
        this.drones.array[0].remove();
      }
      // alloc_array@333
      // <none>@334
      this.drones = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      this.paths = <none>(alloc_array([missing expr], 0));
    }
  }

  function isInWorld(): Bool {
    // get_mainBuilding@17123
    return this.parentState.get_mainBuilding().y();
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    return this.parentState.(op, propId, client);
  }

  function hasServerRegularUpdate(): Bool {
    if (this.routes.array.length > 0) {
    }
    return false;
  }

  function serverRegularUpdate(_: Float) {
    // isOverBuildLimit@17170
    if (this.parentState.isOverBuildLimit(null)) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var toRemove = <none>(alloc_array([missing expr], 0));
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      if (this.routes.array.length <= 0) {
        var r = null;
      }
      r = this.routes.array.array[0];
      var i = 0;
      i++;
      var fromState = r.from.<field112>(r.item, true);
      if (fromState == [unknown enum variant]) {
        // push@64
        continue;
      }
      var toState = r.to.<field112>(r.item, false);
      if (toState == [unknown enum variant]) {
        // push@64
        continue;
      }
      if (this.routesDynData.length <= i) {
        var dynData = null;
      }
      dynData = this.routesDynData.array[i];
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      var curCycle = get_value(st.$State.CURRENT_MODE).0.state.time - r.deployTime / $Const.RouteTransfertDuration;
      if (curCycle == dynData.cycle) {
        continue;
      }
      dynData.cycle = curCycle;
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = r;
      // closure capture
      <construct0>().2 = dynData;
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@41881
      var moveTransferToken = (_: other) -> {
        reg0.2.hasTransferToken = false;
        while (reg0.3.routes.array.length > 0) {
          var j = 0;
          j++;
          var idx = reg0.0 + j + 1 % reg0.3.routes.array.length;
          if (reg0.3.routes.array.length <= idx) {
            var route = null;
          }
          route = reg0.3.routes.array.array[idx];
          if (reg0.1.from == route.from) {
            if (reg0.1.item.inf(route.item)) {
              if (reg0.3.routesDynData.length <= idx) {
              }
              reg0.3.routesDynData.array[idx].hasTransferToken = true;
              break;
            }
          }
        }
      };
      if (dynData.hasTransferToken) {
        if (toState == [unknown enum variant]) {
          moveTransferToken();
          continue;
        }
      }
      if (dynData.hasTransferToken) {
        if (fromState == [unknown enum variant]) {
          if (toState == [unknown enum variant]) {
            // consume@5662
            // store@5661
            moveTransferToken();
          }
        }
      }
    }
    while (toRemove.length > 0) {
      if (toRemove.length <= 0) {
        r = null;
      }
      r = toRemove.array[0];
      0++;
      // remove@74
      if (this.routes.array.remove(r.route)) {
        if (r.route != null) {
          // unbindHost@22258
          r.route.unbindHost();
        }
        if (this.routes.obj != null) {
        }
      }
      if (this.routesDynData.length <= r.index) {
      }
      // remove@74
      // onRouteRemoved@17525
      reg2.onRouteRemoved(r.index);
    }
    if (this.routes.array.length == 0) {
      // syncServerRegularUpdate@5087
      reg2.syncServerRegularUpdate();
    }
  }

  function addRoute__impl(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, _: st.ItemBase) {
    var count = 0;
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      reg11++;
      if (this.routes.array.length <= 0) {
      }
      if (this.routes.array.array[0].from == from) {
        if (this.routes.array.array[0].item.inf(item)) {
          count++;
        }
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    if (new hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1@14113(get_value(st.$State.CURRENT_MODE).0.state.time, from, item, to, count) != null) {
      if (this.routes == null) {
      } else {
        if (this.routes. == null) {
        }
      }
    }
    // push@64
    if (this.routes.obj != null) {
    }
    if (count == 0) {
    }
    // push@64
    // syncServerRegularUpdate@5087
    this.syncServerRegularUpdate();
    // onRouteAdded@17524
    this.onRouteAdded();
  }

  function removeRoute__impl(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, _: st.ItemBase) {
    var routeIdx = -1;
    var removedTransferIdx = -1;
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      if (this.routes.array.length <= 0) {
        var r = null;
      }
      r = this.routes.array.array[0];
      var i = 0;
      i++;
      if (r.from == from) {
        if (r.to == to) {
          if (r.item.inf(item)) {
            routeIdx = i;
            removedTransferIdx = r.transferIndex;
            // remove@74
            if (this.routes.array.remove(r)) {
              if (r != null) {
                // unbindHost@22258
                r.unbindHost();
              }
              if (this.routes.obj != null) {
              }
            }
            break;
          }
        }
      }
    }
    if (routeIdx != -1) {
      if (this.routes == null) {
      }
      while (this.routes.array.length > 0) {
        reg12++;
        if (this.routes.array.length <= 0) {
          r = null;
        }
        r = this.routes.array.array[0];
        if (r.from == from) {
          if (r.item.inf(item)) {
            if (r.transferIndex > removedTransferIdx) {
              if (r.transferIndex != r.transferIndex - 1) {
                if (r.obj != null) {
                }
              }
              r.transferIndex = r.transferIndex - 1;
            }
          }
        }
      }
      if (this.routesDynData.length <= routeIdx) {
      }
      // remove@74
      // onRouteRemoved@17525
      this.onRouteRemoved(routeIdx);
    }
    // syncServerRegularUpdate@5087
    this.syncServerRegularUpdate();
  }

  function onRouteAdded__impl() {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(3)) {
      return;
    }
    // isInWorld@17492
    if (this.isInWorld()) {
      // spawnDrones@17504
      this.spawnDrones(this.routes.array.length - 1, false);
    }
  }

  function onRouteRemoved__impl(_: Int) {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(4)) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var toRemove = <none>(alloc_array([missing expr], 0));
    while (this.drones.length > 0) {
      if (this.drones.length <= 0) {
        var d = null;
      }
      d = this.drones.array[0];
      0++;
      if (d.routeIdx == routeIdx) {
        // push@64
      }
      if (d.routeIdx > routeIdx) {
        d.routeIdx--;
        d.routeIdx = d.routeIdx;
      }
    }
    while (toRemove.length > 0) {
      if (toRemove.length <= 0) {
        d = null;
      }
      d = toRemove.array[0];
      0++;
      // remove@5078
      d.remove();
      // remove@74
    }
    var path = if (this.paths.length <= routeIdx) {
      null;
    } else {
      this.paths.array[routeIdx];
    };
    // remove@74
  }

  function removeRoutes(_: ent.Building): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var removed = <none>(alloc_array([missing expr], 0));
    if (b == null) {
      return removed;
    }
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      reg12++;
      if (this.routes.array.length <= 0) {
        var r = null;
      }
      r = this.routes.array.array[0];
      if (r.from != b) {
      }
      if (r.to == b) {
        // push@64
      }
    }
    while (removed.length > 0) {
      if (removed.length <= 0) {
        r = null;
      }
      r = removed.array[0];
      0++;
      // removeRoute@17523
      this.removeRoute(r.from, r.to, r.item);
    }
    return removed;
  }

  function getRoutes(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, _: st.ItemBase): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var result = <none>(alloc_array([missing expr], 0));
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      reg12++;
      if (this.routes.array.length <= 0) {
        var r = null;
      }
      r = this.routes.array.array[0];
      if (from != null) {
        if (r.from != from) {
          continue;
        }
      }
      if (to != null) {
        if (r.to != to) {
          continue;
        }
      }
      if (item != null) {
        if (!r.item.inf(item)) {
          continue;
        }
      }
      // push@64
    }
    return result;
  }

  function getEnteringRoutes(item: ent.b.BaseBuilding, _: st.ItemBase): hl.types.ArrayObj {
    // getRoutes@17501
    return this.getRoutes(null, b, item);
  }

  function getExitingRoutes(item: ent.b.BaseBuilding, _: st.ItemBase): hl.types.ArrayObj {
    // getRoutes@17501
    return this.getRoutes(b, null, item);
  }

  function spawnDrones(alongPath: Int, _: Bool) {
    var route = if (this.routes.array.length <= routeIdx) {
      null;
    } else {
      this.routes.array.array[routeIdx];
    };
    if (route == null) {
      // thrown@23
      throw thrown("Route not found")
    }
    if (this.paths.length <= routeIdx) {
    }
    if (this.paths.array[routeIdx] == null) {
      // makePath@17507
      var path = this.makePath(route.from, route.to);
      if (this.paths.length <= routeIdx) {
        // __expand@84
        this.paths.__expand(routeIdx);
      }
      this.paths.array[routeIdx] = path;
    }
    // calcMaxDroneCount@17508
    var count = this.calcMaxDroneCount(route);
    while (count > 0) {
      var i = 0;
      i++;
      var d = new st.base.Drone@3558(this, routeIdx, i, alongPath);
      if (!alongPath) {
        if (this.paths.array[routeIdx].constructorIndex == 1) {
        }
        throw this.paths.array[routeIdx]
      }
    }
  }

  function updatePath(alongPath: Int, _: Bool) {
    var route = if (this.routes.array.length <= routeIndex) {
      null;
    } else {
      this.routes.array.array[routeIndex];
    };
    if (route == null) {
      // thrown@23
      throw thrown("Route not found")
    }
    // makePath@17507
    var path = this.makePath(route.from, route.to);
    if (this.paths.length <= routeIndex) {
      // __expand@84
      this.paths.__expand(routeIndex);
    }
    this.paths.array[routeIndex] = path;
    // alloc_array@333
    // <none>@334
    while (this.drones.length > 0) {
      if (this.drones.length <= 0) {
      }
      0++;
      if (this.drones.array[0].routeIdx == routeIndex) {
        // push@64
      }
    }
    var prevDronesOnRoute = <none>(alloc_array([missing expr], 0));
    // calcMaxDroneCount@17508
    var count = this.calcMaxDroneCount(route);
    while (count > prevDronesOnRoute.length) {
      var i = prevDronesOnRoute.length;
      i++;
      var d = new st.base.Drone@3558(this, routeIndex, i, alongPath);
      if (!alongPath) {
        if (this.drones.array[0].constructorIndex == 1) {
        }
        throw this.drones.array[0]
      }
    }
    while (prevDronesOnRoute.length > reg21) {
      i = reg21;
      i++;
      if (prevDronesOnRoute.length <= i) {
        var drone = null;
      }
      drone = prevDronesOnRoute.array[i];
      d = new st.base.Drone@3558();
    }
  }

  function onBuildingMoved(_: ent.b.BaseBuilding) {
    // isInWorld@17492
    if (!this.isInWorld()) {
      return;
    }
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      if (this.routes.array.length <= 0) {
        var route = null;
      }
      route = this.routes.array.array[0];
      var routeIndex = 0;
      routeIndex++;
      if (route.from != building) {
      }
      if (route.to == building) {
        // updatePath@17505
        this.updatePath(routeIndex, true);
      }
    }
  }

  function makePath(to: ent.b.BaseBuilding, _: ent.b.BaseBuilding): other {
    // closure : <none>@41882
    var entryInOut = (b: ent.b.BaseBuilding, ref: h3d.VectorImpl) -> {
      if (b.setup == null) {
        // initPrefab@5375
      }
      // getSystemPositions@11741
      var entries = b.setup.getSystemPositions(16, null, null);
      while (entries.length > 0) {
        if (entries.length <= 0) {
        }
        0++;
        if (null != null) {
          if (!null(entries.array[0])) {
            continue;
          }
        }
        if (entries.array[0].props != null) {
        }
        if (null != null) {
        }
        if (null != null) {
          if (null == 2) {
          }
        }
        if (false != null) {
          if (false) {
          }
        }
        if (false) {
        }
        // getAbsPos@4870
        new h3d.VectorImpl@664(0, 0, 0).x = entries.array[0].getAbsPos(null)._41;
        new h3d.VectorImpl@664(0, 0, 0).y = entries.array[0].getAbsPos(null)._42;
        new h3d.VectorImpl@664(0, 0, 0).z = entries.array[0].getAbsPos(null)._43;
        // getGlobalPosition@5412
      }
      var entryInput = entries.array[0];
      var entryOutput = null;
      while (reg13.length > 0) {
        if (reg13.length <= 0) {
        }
        0++;
        if (null != null) {
          if (!null(reg13.array[0])) {
            continue;
          }
        }
        if (reg13.array[0].props != null) {
        }
        if (null != null) {
        }
        if (null != null) {
          if (null == 1) {
          }
        }
        if (false != null) {
          if (false) {
          }
        }
        if (false) {
        }
        // getAbsPos@4870
        new h3d.VectorImpl@664(0, 0, 0).x = reg13.array[0].getAbsPos(null)._41;
        new h3d.VectorImpl@664(0, 0, 0).y = reg13.array[0].getAbsPos(null)._42;
        new h3d.VectorImpl@664(0, 0, 0).z = reg13.array[0].getAbsPos(null)._43;
        // getGlobalPosition@5412
      }
      if (entryInput != null) {
        // getAbsPos@4870
        var inputPos = new h3d.VectorImpl@664(0, 0, 0);
        inputPos.x = entryInput.getAbsPos(null)._41;
        inputPos.y = entryInput.getAbsPos(null)._42;
        inputPos.z = entryInput.getAbsPos(null)._43;
      } else {
        inputPos = null;
      }
      if (inputPos != null) {
      } else {
        inputPos = new h3d.VectorImpl@664(b.x, b.y, b.z);
      }
      if (entryInput != null) {
        // getAbsPos@4870
        // getDirection@4186
      }
      var inputDir = if (null != null) {
        null;
      } else {
        new h3d.VectorImpl@664(0, 0, 0);
      };
      if (reg13.array[0] != null) {
        // getAbsPos@4870
        var outputPos = new h3d.VectorImpl@664(0, 0, 0);
        outputPos.x = reg13.array[0].getAbsPos(null)._41;
        outputPos.y = reg13.array[0].getAbsPos(null)._42;
        outputPos.z = reg13.array[0].getAbsPos(null)._43;
      } else {
        outputPos = null;
      }
      if (outputPos != null) {
      } else {
        outputPos = new h3d.VectorImpl@664(b.x, b.y, b.z);
      }
      if (reg13.array[0] != null) {
        // getAbsPos@4870
        // getDirection@4186
      }
      var outputDir = if (null != null) {
        null;
      } else {
        new h3d.VectorImpl@664(0, 0, 0);
      };
      // getGlobalPosition@5412
      var inputInPos = b.getGlobalPosition(new h3d.VectorImpl@664(inputPos.x - inputDir.x * $Const.DroneEntryInDistance, inputPos.y - inputDir.y * $Const.DroneEntryInDistance, inputPos.z - inputDir.z * $Const.DroneEntryInDistance));
      // getGlobalPosition@5412
      var inputOutPos = b.getGlobalPosition(new h3d.VectorImpl@664(inputPos.x + inputDir.x * $Const.DroneEntryOutDistance, inputPos.y + inputDir.y * $Const.DroneEntryOutDistance, inputPos.z + inputDir.z * $Const.DroneEntryOutDistance));
      // getGlobalPosition@5412
      var outputInPos = b.getGlobalPosition(new h3d.VectorImpl@664(outputPos.x - outputDir.x * $Const.DroneEntryInDistance, outputPos.y - outputDir.y * $Const.DroneEntryInDistance, outputPos.z - outputDir.z * $Const.DroneEntryInDistance));
      // getGlobalPosition@5412
      var outputOutPos = b.getGlobalPosition(new h3d.VectorImpl@664(outputPos.x + outputDir.x * $Const.DroneEntryOutDistance, outputPos.y + outputDir.y * $Const.DroneEntryOutDistance, outputPos.z + outputDir.z * $Const.DroneEntryOutDistance));
      return {inputInPos: inputInPos, inputOutPos: inputOutPos, outputInPos: outputInPos, outputOutPos: outputOutPos};
    };
    var fromInOut = entryInOut(from, new h3d.VectorImpl@664(to.x, to.y, to.z));
    var toInOut = entryInOut(to, fromInOut.outputOutPos);
    var path = new lib.FlightPath@1200(null);
    // addPoint@9427
    addPoint(path, fromInOut.outputOutPos, new h3d.VectorImpl@664(0, 0, 0), null, null, null, null);
    // addPoint@9427
    addPoint(path, toInOut.inputOutPos, new h3d.VectorImpl@664(0, 0, 0), null, null, null, null);
    // isEnabled@22117
    if (isEnabled(8)) {
      // For@22501
      // Permanent@22487
      new dynobj@10325()["dirScale"] = 100;
      // draw@28390
      draw("path", FlightPath(path, new dynobj@10325()), For(8).Permanent());
      // For@22501
      // Blue@22492
      // Permanent@22487
      var inputOptions = For(8).Blue().Permanent();
      // For@22501
      // Red@22490
      // Permanent@22487
      var outputOptions = For(8).Red().Permanent();
      // draw@28390
      draw("fromInputIn", Sphere(fromInOut.inputInPos, 2, null), inputOptions);
      // draw@28390
      draw("fromInputOut", Box(fromInOut.inputOutPos, 2), inputOptions);
      // draw@28390
      draw("fromOutputIn", Sphere(fromInOut.outputInPos, 2, null), outputOptions);
      // draw@28390
      draw("fromOutputOut", Box(fromInOut.outputOutPos, 2), outputOptions);
      // draw@28390
      draw("toInputIn", Box(toInOut.inputInPos, 2), inputOptions);
      // draw@28390
      draw("toInputOut", Sphere(toInOut.inputOutPos, 2, null), inputOptions);
      // draw@28390
      draw("toOutputIn", Box(toInOut.outputInPos, 2), outputOptions);
      // draw@28390
      draw("toOutputOut", Sphere(toInOut.outputOutPos, 2, null), outputOptions);
    }
    return {fromInputIn: fromInOut.inputInPos, fromInputOut: fromInOut.inputOutPos, fromOutputIn: fromInOut.outputInPos, fromOutputOut: fromInOut.outputOutPos, path: path, toInputIn: toInOut.inputInPos, toInputOut: toInOut.inputOutPos, toOutputIn: toInOut.outputInPos, toOutputOut: toInOut.outputOutPos};
  }

  function calcMaxDroneCount(_: other): Int {
    var dist = route.from.rawDistance(route.to);
    // math_ceil@621
    return math_ceil(dist / $Const.DistancePerDrone);
  }

  function routeEquals(r2: hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1, _: hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1): Bool {
    if (r1.from == r2.from) {
      if (r1.to == r2.to) {
      }
    }
    if (r1.item.inf(r2.item)) {
    }
    return false;
  }

  function getRouteStatus(_: hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1): other {
    if (route.to.enabled) {
    }
    if (!route.to.<field118>()) {
      // canStore@5660
      if (!canStore(route.to, route.item, 1, null, true)) {
        return [unknown enum variant];
      }
    }
    // canConsume@5658
    var canConsume = canConsume(route.from, route.item, 1, null, true);
    var canWork = route.from.<field117>();
    if (!canConsume) {
    }
    if (canWork) {
      return [unknown enum variant];
    }
    if (!canConsume) {
      if (canWork) {
        return [unknown enum variant];
      }
    }
    if (canConsume) {
      if (!canWork) {
        return [unknown enum variant];
      }
    }
    return [unknown enum variant];
  }

  function getCLID(): Int {
    return st.base.$DroneSystem.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@17574
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = {name: "deployTime", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 5)[1] = {name: "from", opt: false, type: PSerializable("ent.b.BaseBuilding")};
    alloc_array([missing expr], 5)[2] = {name: "item", opt: false, type: PStruct("st.ItemBase")};
    alloc_array([missing expr], 5)[3] = {name: "to", opt: false, type: PSerializable("ent.b.BaseBuilding")};
    alloc_array([missing expr], 5)[4] = {name: "transferIndex", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.base.$DroneSystem.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.routes != null) {
      if (this.routes == null) {
      }
      while (this.routes.array.length > 0) {
        reg5++;
        if (this.routes.array.length <= 0) {
          var __val = null;
        }
        __val = this.routes.array.array[0];
        if (__val != null) {
          if (__val.from != null) {
            __val.from.__bits1(mark, from);
          }
          if (__val.item != null) {
            __val.item.<field19>(mark, from);
          }
          if (__val.to != null) {
            __val.to.__bits1(mark, from);
          }
        }
      }
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
    var __arr = this.routes;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          if (__val.from != null) {
            if (__val.from.__mark && -2147483648 != 0) {
              if (__val.obj != null) {
              }
              __val.from = null;
            }
            __val.from.__bits2(mark);
          }
          if (__val.item != null) {
            __val.item.<field20>(mark);
          }
          if (__val.to != null) {
            if (__val.to.__mark && -2147483648 != 0) {
              if (__val.obj != null) {
              }
              __val.to = null;
            }
            __val.to.__bits2(mark);
          }
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@22257
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_routes@17519
    // alloc_array@333
    // <none>@334
    this.routesDynData = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.drones = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.paths = <none>(alloc_array([missing expr], 0));
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@17575
    doUnserialize(__ctx, this);
  }

  function __net_mark_routes(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.routes != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 1;
      }
    }
    return v;
  }

  function set_routes(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.routes != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 1;
      }
    }
    this.routes = v;
    return v;
  }

  function get_networkPropRoutes(): Int {
    return 1;
  }

  function networkSetBitCond(_: Int) {
    if (b == 1) {
      // networkSetBit@5031
      this.networkSetBit(1);
    } else {
      // networkSetBitCond@5046
      this.networkSetBitCond(b);
    }
  }

  function addRoute(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, _: st.ItemBase) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17493
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@17532
        var fieldName = this.networkGetName(1, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 1);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
          continue;
        }
        if (from == null) {
        }
        if (from. == null) {
          from. = from;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(from);
        if (to == null) {
        }
        if (to. == null) {
          to. = to;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(to);
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      return;
    }
    // addRoute__impl@17496
    this.addRoute__impl(from, to, item);
  }

  function removeRoute(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, _: st.ItemBase) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17493
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@17532
        var fieldName = this.networkGetName(2, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 2);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null)) {
          continue;
        }
        if (from == null) {
        }
        if (from. == null) {
          from. = from;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(from);
        if (to == null) {
        }
        if (to. == null) {
          to. = to;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(to);
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
      }
      return;
    }
    // removeRoute__impl@17497
    this.removeRoute__impl(from, to, item);
  }

  function onRouteAdded() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 3);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null));
        }
        return;
      }
    }
    // onRouteAdded__impl@17498
    this.onRouteAdded__impl();
  }

  function onRouteRemoved(_: Int) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 4);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null)) {
            continue;
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(routeIdx);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null));
        }
        return;
      }
    }
    // onRouteRemoved__impl@17499
    this.onRouteRemoved__impl(routeIdx);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.routes == null) {
      }
      if (this.routes.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.routes.array.length + 1);
        while (this.routes.array.length > 0) {
          if (this.routes.array.length <= 0) {
          }
          0++;
          if (this.routes.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          if (this.routes.array.array[0].from != null) {
          }
          if (this.routes.array.array[0].item != null) {
          }
          if (this.routes.array.array[0].to != null) {
          }
          // addInt@5121
          ctx.addInt(0 || 1 || 2 || 4 + 1);
          // addFloat@5124
          ctx.addFloat(this.routes.array.array[0].deployTime);
          if (0 || 1 || 2 || 4 && 1 != 0) {
            if (this.routes.array.array[0].from == null) {
            }
            if (this.routes.array.array[0].from. == null) {
              this.routes.array.array[0].from. = this.routes.array.array[0].from;
            }
            ctx.input(this.routes.array.array[0].from);
          }
          if (0 || 1 || 2 || 4 && 2 != 0) {
            if (this.routes.array.array[0].item == null) {
              // addByte@5118
              ctx.addByte(0);
            }
          }
          if (0 || 1 || 2 || 4 && 4 != 0) {
            if (this.routes.array.array[0].to == null) {
            }
            if (this.routes.array.array[0].to. == null) {
              this.routes.array.array[0].to. = this.routes.array.array[0].to;
            }
            ctx.input(this.routes.array.array[0].to);
          }
          // addInt@5121
          ctx.addInt(this.routes.array.array[0].transferIndex);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg11++;
          // getInt@5133
          if (ctx.getInt() == 0) {
            var e0 = null;
          }
          ctx.getInt()--;
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          if (ctx.getInt() && 1 != 0) {
          }
          if (ctx.getInt() && 2 != 0) {
            reg14++;
            ctx.inPos = reg14;
            // get@351
            if (ctx.input.get(ctx.inPos) == 0) {
            }
            ctx.inPos--;
            ctx.inPos = ctx.inPos;
            // doUnserialize@6700
          }
          if (ctx.getInt() && 4 != 0) {
          }
          // getInt@5133
          e0 = new hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1@14113(ctx.input.getFloat(ctx.inPos), ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid), doUnserialize(ctx), ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid), ctx.getInt());
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            }
            e0 = new hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1@14113(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_routes@17519
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 2;
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@22257
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_routes@17519
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var from = null;
        var to = null;
        var item = null;
        // getRef@5162
        from = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        // getRef@5162
        to = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@17493
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // addRoute__impl@17496
        this.addRoute__impl(from, to, v0);
      case 2:
        from = null;
        to = null;
        item = null;
        // getRef@5162
        from = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        // getRef@5162
        to = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@17493
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // removeRoute__impl@17497
        this.removeRoute__impl(from, to, v0);
      case 3:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onRouteAdded__impl@17498
        this.onRouteAdded__impl();
      case 4:
        var routeIdx = null;
        // getInt@5133
        routeIdx = __ctx.getInt();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onRouteRemoved__impl@17499
        this.onRouteRemoved__impl(routeIdx);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[1] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[2] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[1] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[2] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "routes";
        return "addRoute";
        return "removeRoute";
        return "onRouteAdded";
        return "onRouteRemoved";
    }
  }
}

class st.base.$CarryItem extends hl.Enum {
  var Crate: other;
  var None: other;

  dynamic function Item(): other {
    return Item(reg0);
  }
}

class st.base.Drone extends ent.ux.UXObject {
  var routeIdx: Int;
  var place: Int;
  var endSpawnTime: Float;
  var carryItem: other;
  var carryItemAnchor: h3d.scene.Object;
  var crate: h3d.scene.Object;
  var forceHideCarryItem: Bool;
  var currentStep: other;
  var currentRouteStatus: other;
  var localUpDir: h3d.VectorImpl;
  var groundDist: Float;
  var lastGroundCheckTime: Float;
  var currentSpeed: Float;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.base.Drone) {}

  static function __constructor__(handler: st.base.Drone, routeIdx: st.base.DroneSystem, place: Int, spawnAlongPath: Int, _: Bool) {
    this.currentSpeed = 0;
    this.localUpDir = new h3d.VectorImpl@664(0, 0, 0);
    this.forceHideCarryItem = false;
    // __constructor__@17540
    __constructor__(this, handler.parentState);
    this.databaseFlags = this.databaseFlags || 2;
    this.databaseFlags = this.databaseFlags || 1;
    this.routeIdx = routeIdx;
    this.place = place;
    // set_planet@5511
    // setPositionOnPath@17557
    this.setPositionOnPath(spawnAlongPath);
    // getClass@15771
    if (getClass(this) == st.base.$Drone) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_handler(): st.base.DroneSystem {
    return this.parentState.droneSystem;
  }

  function getRoute(): hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1 {
    if (this.parentState.droneSystem.routes.array.length <= this.routeIdx) {
    }
    return this.parentState.droneSystem.routes.array.array[this.routeIdx];
  }

  function getPath(): other {
    if (this.parentState.droneSystem.paths.length <= this.routeIdx) {
    }
    return this.parentState.droneSystem.paths.array[this.routeIdx];
  }

  function get_maxSteerSpeed(): Float {
    return this.currentSpeed;
  }

  function get_maxSteerForce(): Float {
    return $Const.DroneMaxSteerForce;
  }

  function getModel(): hxd.res.Resource {
    // get@532
    var inf = $Data.item.byId.get("Drone0");
    if (inf.visual.model == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown(string(this) + " is missing model")
    }
    // load@14468
    return load(inf.visual.model);
  }

  function initObject() {
    // initObject@8724
    this.initObject();
    this.carryItemAnchor = this.obj.cullingCollider("ItemAnchor");
    this.crate = this.obj.cullingCollider("Crate");
  }

  function canMove(): Bool {
    if (this.currentStep != [unknown enum variant]) {
      // isOverBuildLimit@17170
    }
    if (!this.parentState.droneSystem.parentState.isOverBuildLimit(null)) {
    }
    return false;
  }

  function update(_: Float) {
    // isInWorld@17492
    if (!this.parentState.droneSystem.isInWorld()) {
      // remove@5078
      this.remove();
      return;
    }
    // calcTargetSpeed@17551
    var targetSpeed = this.calcTargetSpeed();
    // math_pow@620
    this.currentSpeed = this.currentSpeed + 1 - math_pow(1 - $Const.DroneSpeedAdjust, dt * hxd.$Timer.wantedFPS) * targetSpeed - this.currentSpeed;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // math_sin@16701
    // math_sin@16701
    if (this.tiltX != math_sin(2 * 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time) + math_sin(3.141592653589793 * 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time) / 2 * this.currentSpeed + 3.5 * 0.02) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.tiltX = math_sin(2 * 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time) + math_sin(3.141592653589793 * 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time) / 2 * this.currentSpeed + 3.5 * 0.02;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // math_sin@16701
    // math_sin@16701
    if (this.tiltY != math_sin(5 * 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time) + math_sin(3.141592653589793 * 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time) / 2 * this.currentSpeed + 3.5 * 0.02) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.tiltY = math_sin(5 * 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time) + math_sin(3.141592653589793 * 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time) / 2 * this.currentSpeed + 3.5 * 0.02;
    // updateStep@17552
    this.updateStep();
    // updateCarryItem@17558
    this.updateCarryItem();
    // getTargetPos@17553
    var move = new h3d.VectorImpl@664(this.getTargetPos(this.currentStep).x - this.x, this.getTargetPos(this.currentStep).y - this.y, this.getTargetPos(this.currentStep).z - this.z);
    // steerTowards@8769
    var acceleration = new h3d.VectorImpl@664(this.steerTowards(move).x * $Const.DroneTargetWeight, this.steerTowards(move).y * $Const.DroneTargetWeight, this.steerTowards(move).z * $Const.DroneTargetWeight);
    // collisionDistance@17554
    var colDist = this.collisionDistance(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), null);
    // findUnobstructedDirection@17555
    var avoidDir = this.findUnobstructedDirection();
    // steerTowards@8769
    acceleration = new h3d.VectorImpl@664(acceleration.x + this.steerTowards(avoidDir).x * $Const.DroneAvoidWeight, acceleration.y + this.steerTowards(avoidDir).y * $Const.DroneAvoidWeight, acceleration.z + this.steerTowards(avoidDir).z * $Const.DroneAvoidWeight);
    // updateSteering@8768
    this.updateSteering(acceleration, dt);
    // updateGroundDist@17556
    this.updateGroundDist(dt);
    // updateVisibility@17563
    this.updateVisibility();
  }

  function noise1D(_: Float): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var x = 0.7 * this.place * 100 + get_value(st.$State.CURRENT_MODE).0.state.time;
    // math_sin@16701
    // math_sin@16701
    return math_sin(val * x) + math_sin(3.141592653589793 * x) / 2;
  }

  function calcTargetSpeed(): Float {
    // canMove@17548
    if (!this.canMove()) {
      return 0;
    }
    var r = if (this.parentState.droneSystem.routes.array.length <= this.routeIdx) {
      null;
    } else {
      this.parentState.droneSystem.routes.array.array[this.routeIdx];
    };
    if (r != null) {
      if (r.from != null) {
        if (r.to != null) {
        }
      }
    }
    if (r.item == null) {
      return 0;
    }
    // getRouteStatus@17510
    this.currentRouteStatus = this.parentState.droneSystem.getRouteStatus(r);
    switch (this.currentRouteStatus.constructorIndex) {
      case 0:
        return $Const.DroneBaseSpeed;
        return $Const.DroneSlowSpeed;
        return 0;
    }
    return 0;
  }

  function updateStep() {
    if (this.currentStep == [unknown enum variant]) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      this.currentStep = [unknown enum variant];
    }
    var _this.x = this.x;
    var _this.y = this.y;
    var _this.z = this.z;
    // getTargetPos@17553
    var targetPos = this.getTargetPos(this.currentStep);
    var step = this.currentStep;
    if (this.currentRouteStatus != [unknown enum variant]) {
    }
    var isWarning = if (this.currentRouteStatus != [unknown enum variant]) {
      false;
    } else {
      true;
    };
    switch (this.currentStep.constructorIndex) {
      case 1:
        step = [unknown enum variant];
      case 2:
        step = [unknown enum variant];
      case 3:
        step = [unknown enum variant];
        if (isWarning) {
          this.forceHideCarryItem = true;
        }
      case 4:
        step = [unknown enum variant];
      case 5:
        step = [unknown enum variant];
      case 6:
        step = [unknown enum variant];
        if (!isWarning) {
          if (this.forceHideCarryItem) {
            this.forceHideCarryItem = false;
          }
        }
    }
    this.currentStep = step;
  }

  function getTargetPos(_: other): h3d.VectorImpl {
    var path = if (this.parentState.droneSystem.paths.length <= this.routeIdx) {
      null;
    } else {
      this.parentState.droneSystem.paths.array[this.routeIdx];
    };
    switch (step.constructorIndex) {
      case 0:
        return path.fromOutputOut;
        return path.toInputOut;
        return path.toInputIn;
        return path.toOutputOut;
        return path.fromInputOut;
        return path.fromInputIn;
    }
    return null;
  }

  function collisionDistance(ignorePlanet: h3d.VectorImpl, _: other): Float {
    ignorePlanet = if (ignorePlanet == null) {
      true;
    } else {
      ignorePlanet;
    };
    switch (this.currentStep.constructorIndex) {
      case 0:
        return -1;
    }
    var ray = new h3d.col.Ray@1406();
    ray.px = this.x;
    ray.py = this.y;
    ray.pz = this.z;
    ray.lx = dir.x;
    ray.ly = dir.y;
    ray.lz = dir.z;
    // normalize@7425
    ray.normalize();
    var dist = $Const.DroneCollisionAvoidDistance;
    var found = false;
    var flags = if (ignorePlanet) {
      // from@19646
      from([unknown enum variant]);
    } else {
      0;
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == null) {
    } else {
      // closure : <none>@41879
    }
    // rayIntersectionEx@5347
    var d = rayIntersectionEx(get_value(st.$State.CURRENT_MODE).0.physics, ray, $Const.DroneCollisionAvoidDistance, flags, null.<none>);
    dist = d;
    found = true;
    if (found) {
      return dist;
    }
    return -1;
  }

  function findUnobstructedDirection(): h3d.VectorImpl {
    var bestDir = new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ);
    var furthestUnobstructedDist = 0;
    var directions = get_directions();
    while (directions.length > 0) {
      if (directions.length <= 0) {
        var dir = null;
      }
      dir = directions.array[0];
      0++;
      // getAbsPos@3919
      var transformed = new h3d.VectorImpl@664(dir.x * this.obj.getAbsPos()._11 + dir.y * this.obj.getAbsPos()._21 + dir.z * this.obj.getAbsPos()._31, dir.x * this.obj.getAbsPos()._12 + dir.y * this.obj.getAbsPos()._22 + dir.z * this.obj.getAbsPos()._32, dir.x * this.obj.getAbsPos()._13 + dir.y * this.obj.getAbsPos()._23 + dir.z * this.obj.getAbsPos()._33);
      // collisionDistance@17554
      var dist = this.collisionDistance(transformed, null);
      bestDir = transformed;
      furthestUnobstructedDist = dist;
      return bestDir;
    }
    return bestDir;
  }

  function updateGroundDist(_: Float) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    this.lastGroundCheckTime = get_value(st.$State.CURRENT_MODE).0.state.time;
    // getLocalUp@5499
    this.localUpDir.x = this.getLocalUp().x;
    this.localUpDir.y = this.getLocalUp().y;
    this.localUpDir.z = this.getLocalUp().z;
    // collisionDistance@17554
    this.groundDist = this.collisionDistance(new h3d.VectorImpl@664(this.localUpDir.x * -1, this.localUpDir.y * -1, this.localUpDir.z * -1), null);
    var diff = 0;
    diff = $Const.DroneMinGroundDistance - this.groundDist;
    diff = $Const.DroneMaxGroundDistance - this.groundDist;
    var force.x = this.localUpDir.x * diff;
    var force.y = this.localUpDir.y * diff;
    var force.z = this.localUpDir.z * diff;
    // set_x@8754
    // set_y@8755
    // set_z@8756
  }

  function setPositionOnPath(_: Bool) {
    var p = if (this.parentState.droneSystem.paths.length <= this.routeIdx) {
      null;
    } else {
      this.parentState.droneSystem.paths.array[this.routeIdx];
    };
    if (spawnAlongPath) {
      if (this.parentState.droneSystem.routes.array.length <= this.routeIdx) {
      }
      // calcMaxDroneCount@17508
      var count = this.parentState.droneSystem.calcMaxDroneCount(this.parentState.droneSystem.routes.array.array[this.routeIdx]);
      var offset = this.place / count;
      var progress = offset * 2 % 1;
    }
    var ratio = 1 - 2 * progress - 1;
    this.currentStep = [unknown enum variant];
    if (p.path.changed) {
      // computeData@9429
      p.path.computeData();
    }
    if (p.path.samples.length <= p.path.samples.length - 1) {
    }
    // getPosition@9435
    // setPosition@5423
    this.setPosition(p.path.getPosition(ratio * p.path.samples.array[p.path.samples.length - 1].length));
    // calcTargetSpeed@17551
    this.currentSpeed = this.calcTargetSpeed();
    this.currentStep = [unknown enum variant];
    // setPosition@5423
    this.setPosition(p.fromOutputIn);
    this.currentSpeed = 0;
    // getTargetPos@17553
    var targetPos = this.getTargetPos(this.currentStep);
    if (0.0001 == null) {
    }
    if (0.0000000001 != null) {
    }
    if (0.0000000001 != null) {
    }
    if (false) {
    }
    if (0.0000000001 != null) {
    }
    if (!false) {
      // isNearlyZero@17607
      if (isNearlyZero(1 - 2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y + new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z - this.rotateX, 0.0001)) {
        // isNearlyZero@17607
        if (isNearlyZero(2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y + new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).w - this.rotateY, reg60)) {
          // isNearlyZero@17607
          if (isNearlyZero(2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z - new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).w - this.rotateZ, reg61)) {
            // isNearlyZero@17607
            if (isNearlyZero(2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z + new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).w - this.rotateUpX, reg62)) {
              // isNearlyZero@17607
              if (isNearlyZero(2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z - new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).w - this.rotateUpY, reg63)) {
                // isNearlyZero@17607
                if (isNearlyZero(1 - 2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x + new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y - this.rotateUpZ, reg64)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(0 - this.tiltX, reg65)) {
                    // isNearlyZero@17607
                  }
                }
              }
            }
          }
        }
      }
      if (!isNearlyZero(0 - this.tiltY, reg66)) {
        // _orientTo@8810
        _orientTo(this, this.locationId, 1 - 2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y + new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z, 2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y + new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).w, 2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z - new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).w, 2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z + new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).w, 2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).z - new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).w, 1 - 2 * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).x + new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y * new h3d.Quat@656(new h3d.VectorImpl@664(targetPos.x - this.x, targetPos.y - this.y, targetPos.z - this.z), null).y, 0, 0);
      }
    }
  }

  function updateCarryItem() {
    if (this.forceHideCarryItem) {
      // set_carryItem@17559
      return;
    }
    switch (this.currentStep.constructorIndex) {
      case 0:
        if (this.parentState.droneSystem.routes.array.length <= this.routeIdx) {
        }
        var item = if (this.parentState.droneSystem.routes.array.array[this.routeIdx] != null) {
          this.parentState.droneSystem.routes.array.array[this.routeIdx].item;
        } else {
          null;
        };
        if (item == null) {
          // set_carryItem@17559
        } else {
          // get_type@1433
          if (get_type(item.inf).props.flags && 1 << 11 != 0) {
          }
          // set_carryItem@17559
        }
      case 3:
        // set_carryItem@17559
    }
  }

  function set_carryItem(_: other): other {
    // type_enum_eq@16377
    if (type_enum_eq(it, this.carryItem)) {
      return this.carryItem;
    }
    switch (it.constructorIndex) {
      case 0:
        // hideCarryItem@17562
        this.hideCarryItem();
      case 1:
        var i = it.0;
        // showCarryItem@17560
        this.showCarryItem(i);
      case 2:
        // showCrate@17561
        this.showCrate();
    }
    this.carryItem = it;
    return it;
  }

  function showCarryItem(_: st.ItemBase) {
    var itemObj = new gfx.ItemObject@16082(item, null, null, null);
    if (itemObj.scaleX != itemObj.scaleX * $Const.DroneCarryItemScale) {
      if (true) {
      }
      if (true) {
        if (itemObj.flags && 131072 != 0) {
        }
      }
    }
    if (itemObj.scaleY != itemObj.scaleY * $Const.DroneCarryItemScale) {
      if (true) {
      }
      if (true) {
        if (itemObj.flags && 131072 != 0) {
        }
      }
    }
    if (itemObj.scaleZ != itemObj.scaleZ * $Const.DroneCarryItemScale) {
      if (true) {
      }
      if (true) {
        if (itemObj.flags && 131072 != 0) {
        }
      }
    }
    if (true) {
    }
    if (true) {
      if (itemObj.flags && 131072 != 0) {
      }
    }
    itemObj = new gfx.ItemObject@16082(random() * 6.283185307179586, random() * 6.283185307179586, random() * 6.283185307179586, null);
  }

  function showCrate() {
    // removeChildren@3916
    this.carryItemAnchor.removeChildren();
    this.crate.flags = this.crate.flags || 2;
  }

  function hideCarryItem() {
    // removeChildren@3916
    this.carryItemAnchor.removeChildren();
    this.crate.flags = this.crate.flags && 2 ^ -1;
  }

  function updateVisibility() {
    if (this.currentStep != [unknown enum variant]) {
    }
    if (false) {
      this.obj.flags = this.obj.flags || 2;
    } else {
      this.obj.flags = this.obj.flags && 2 ^ -1;
    }
  }

  function getCLID(): Int {
    return st.base.$Drone.__clid;
  }

  function unserializeInit() {
    // unserializeInit@8777
    this.unserializeInit();
    this.forceHideCarryItem = false;
    this.localUpDir = new h3d.VectorImpl@664(0, 0, 0);
    this.currentSpeed = 0;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@8778
    this.unserialize(__ctx);
    // doUnserialize@17572
    doUnserialize(__ctx, this);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@17536
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@17537
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@17538
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@17539
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

class st.base.$DroneSystem extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.base.DroneSystem) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
        }
        __ctx.getInt()--;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        if (__ctx.getInt() && 1 != 0) {
        }
        if (__ctx.getInt() && 2 != 0) {
          reg13++;
          __ctx.inPos = reg13;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
        }
        if (__ctx.getInt() && 4 != 0) {
        }
        // getInt@5133
        e0 = new hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1@14113(__ctx.input.getFloat(__ctx.inPos), __ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid), doUnserialize(__ctx), __ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid), __ctx.getInt());
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
          }
          e0 = new hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1@14113(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_routes@17519
  }

  dynamic function doSerialize(__this: st.base.DroneSystem) {
    if (__this.routes == null) {
    }
    if (__this.routes.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.routes.array.length + 1);
      while (__this.routes.array.length > 0) {
        if (__this.routes.array.length <= 0) {
        }
        0++;
        if (__this.routes.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.routes.array.array[0].from != null) {
        }
        if (__this.routes.array.array[0].item != null) {
        }
        if (__this.routes.array.array[0].to != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 || 2 || 4 + 1);
        // addFloat@5124
        __ctx.addFloat(__this.routes.array.array[0].deployTime);
        if (0 || 1 || 2 || 4 && 1 != 0) {
          if (__this.routes.array.array[0].from == null) {
          }
          if (__this.routes.array.array[0].from. == null) {
            __this.routes.array.array[0].from. = __this.routes.array.array[0].from;
          }
          __ctx.input(__this.routes.array.array[0].from);
        }
        if (0 || 1 || 2 || 4 && 2 != 0) {
          if (__this.routes.array.array[0].item == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
        }
        if (0 || 1 || 2 || 4 && 4 != 0) {
          if (__this.routes.array.array[0].to == null) {
          }
          if (__this.routes.array.array[0].to. == null) {
            __this.routes.array.array[0].to. = __this.routes.array.array[0].to;
          }
          __ctx.input(__this.routes.array.array[0].to);
        }
        // addInt@5121
        __ctx.addInt(__this.routes.array.array[0].transferIndex);
      }
    }
  }

  dynamic function __constructor__(_: ent.SpaceBase) {
    // alloc_array@333
    // <none>@334
    this.paths = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.drones = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.routesDynData = <none>(alloc_array([missing expr], 0));
    // __constructor__@5334
    __constructor__(this, base);
    // getClass@15771
    if (getClass(this) == st.base.$DroneSystem) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(_: st.base.DroneSystem): Bool {
  // isInWorld@17492
  if (!reg0.isInWorld()) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Assert: DroneSystem not in world");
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
    logError("spacecraft", getVersion(), "Assert: DroneSystem not in world", false, new dynobj@10325(), null, null);
    return true;
  }
  if (reg0.routes == null) {
  }
  while (reg0.routes.array.length > 0) {
    reg22++;
    if (reg0.routes.array.length <= 0) {
      var r = null;
    }
    r = reg0.routes.array.array[0];
    if (r.from.y()) {
    }
    if (!r.to.y()) {
      if (r.from.inf.id == null) {
      }
      // __add__@21
      // __add__@21
      if (r.to.inf.id == null) {
      }
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Assert: Route building not in world from " + r.from.inf.id + " to " + r.to.inf.id + " From in world: " + string(r.from.y()) + " To in world: " + string(r.to.y()));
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
      logError("spacecraft", getVersion(), "Assert: Route building not in world from " + r.from.inf.id + " to " + r.to.inf.id + " From in world: " + string(r.from.y()) + " To in world: " + string(r.to.y()), false, new dynobj@10325(), null, null);
      return true;
    }
    // isRemoved@5414
    if (!r.from.isRemoved()) {
      // isRemoved@5414
    }
    if (r.to.isRemoved()) {
      if (r.from.inf.id == null) {
      }
      // __add__@21
      // __add__@21
      if (r.to.inf.id == null) {
      }
      // __add__@21
      // __add__@21
      // isRemoved@5414
      // string@388
      // __add__@21
      // __add__@21
      // isRemoved@5414
      // string@388
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Assert: Route building is removed from " + r.from.inf.id + " to " + r.to.inf.id + " From removed: " + string(r.from.isRemoved()) + " To removed: " + string(r.to.isRemoved()));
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
      logError("spacecraft", getVersion(), "Assert: Route building is removed from " + r.from.inf.id + " to " + r.to.inf.id + " From removed: " + string(r.from.isRemoved()) + " To removed: " + string(r.to.isRemoved()), false, new dynobj@10325(), null, null);
      return true;
    }
    if (r.from.obj != null) {
    }
    if (r.to.obj == null) {
      if (r.from.inf.id == null) {
      }
      // __add__@21
      // __add__@21
      if (r.to.inf.id == null) {
      }
      // __add__@21
      if (r.from.obj == null) {
      }
      // __add__@21
      if (r.to.obj == null) {
      }
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Assert: Route no building obj from " + r.from.inf.id + " to " + r.to.inf.id + "" + "");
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
      logError("spacecraft", getVersion(), "Assert: Route no building obj from " + r.from.inf.id + " to " + r.to.inf.id + "" + "", false, new dynobj@10325(), null, null);
      return true;
    }
  }
  if (reg0.routes == null) {
  }
  while (reg0.routes.array.length > 0) {
    if (reg0.routes.array.length <= 0) {
      r = null;
    }
    r = reg0.routes.array.array[0];
    var i = 0;
    i++;
    // spawnDrones@17504
    reg0.spawnDrones(i, true);
  }
  return true;
}

static function <none>(_: other) {
  reg0.2.hasTransferToken = false;
  while (reg0.3.routes.array.length > 0) {
    var j = 0;
    j++;
    var idx = reg0.0 + j + 1 % reg0.3.routes.array.length;
    if (reg0.3.routes.array.length <= idx) {
      var route = null;
    }
    route = reg0.3.routes.array.array[idx];
    if (reg0.1.from == route.from) {
      if (reg0.1.item.inf(route.item)) {
        if (reg0.3.routesDynData.length <= idx) {
        }
        reg0.3.routesDynData.array[idx].hasTransferToken = true;
        break;
      }
    }
  }
}

static function <none>(b: ent.b.BaseBuilding, ref: h3d.VectorImpl): other {
  if (b.setup == null) {
    // initPrefab@5375
  }
  // getSystemPositions@11741
  var entries = b.setup.getSystemPositions(16, null, null);
  while (entries.length > 0) {
    if (entries.length <= 0) {
    }
    0++;
    if (null != null) {
      if (!null(entries.array[0])) {
        continue;
      }
    }
    if (entries.array[0].props != null) {
    }
    if (null != null) {
    }
    if (null != null) {
      if (null == 2) {
      }
    }
    if (false != null) {
      if (false) {
      }
    }
    if (false) {
    }
    // getAbsPos@4870
    new h3d.VectorImpl@664(0, 0, 0).x = entries.array[0].getAbsPos(null)._41;
    new h3d.VectorImpl@664(0, 0, 0).y = entries.array[0].getAbsPos(null)._42;
    new h3d.VectorImpl@664(0, 0, 0).z = entries.array[0].getAbsPos(null)._43;
    // getGlobalPosition@5412
  }
  var entryInput = entries.array[0];
  var entryOutput = null;
  while (reg13.length > 0) {
    if (reg13.length <= 0) {
    }
    0++;
    if (null != null) {
      if (!null(reg13.array[0])) {
        continue;
      }
    }
    if (reg13.array[0].props != null) {
    }
    if (null != null) {
    }
    if (null != null) {
      if (null == 1) {
      }
    }
    if (false != null) {
      if (false) {
      }
    }
    if (false) {
    }
    // getAbsPos@4870
    new h3d.VectorImpl@664(0, 0, 0).x = reg13.array[0].getAbsPos(null)._41;
    new h3d.VectorImpl@664(0, 0, 0).y = reg13.array[0].getAbsPos(null)._42;
    new h3d.VectorImpl@664(0, 0, 0).z = reg13.array[0].getAbsPos(null)._43;
    // getGlobalPosition@5412
  }
  if (entryInput != null) {
    // getAbsPos@4870
    var inputPos = new h3d.VectorImpl@664(0, 0, 0);
    inputPos.x = entryInput.getAbsPos(null)._41;
    inputPos.y = entryInput.getAbsPos(null)._42;
    inputPos.z = entryInput.getAbsPos(null)._43;
  } else {
    inputPos = null;
  }
  if (inputPos != null) {
  } else {
    inputPos = new h3d.VectorImpl@664(b.x, b.y, b.z);
  }
  if (entryInput != null) {
    // getAbsPos@4870
    // getDirection@4186
  }
  var inputDir = if (null != null) {
    null;
  } else {
    new h3d.VectorImpl@664(0, 0, 0);
  };
  if (reg13.array[0] != null) {
    // getAbsPos@4870
    var outputPos = new h3d.VectorImpl@664(0, 0, 0);
    outputPos.x = reg13.array[0].getAbsPos(null)._41;
    outputPos.y = reg13.array[0].getAbsPos(null)._42;
    outputPos.z = reg13.array[0].getAbsPos(null)._43;
  } else {
    outputPos = null;
  }
  if (outputPos != null) {
  } else {
    outputPos = new h3d.VectorImpl@664(b.x, b.y, b.z);
  }
  if (reg13.array[0] != null) {
    // getAbsPos@4870
    // getDirection@4186
  }
  var outputDir = if (null != null) {
    null;
  } else {
    new h3d.VectorImpl@664(0, 0, 0);
  };
  // getGlobalPosition@5412
  var inputInPos = b.getGlobalPosition(new h3d.VectorImpl@664(inputPos.x - inputDir.x * $Const.DroneEntryInDistance, inputPos.y - inputDir.y * $Const.DroneEntryInDistance, inputPos.z - inputDir.z * $Const.DroneEntryInDistance));
  // getGlobalPosition@5412
  var inputOutPos = b.getGlobalPosition(new h3d.VectorImpl@664(inputPos.x + inputDir.x * $Const.DroneEntryOutDistance, inputPos.y + inputDir.y * $Const.DroneEntryOutDistance, inputPos.z + inputDir.z * $Const.DroneEntryOutDistance));
  // getGlobalPosition@5412
  var outputInPos = b.getGlobalPosition(new h3d.VectorImpl@664(outputPos.x - outputDir.x * $Const.DroneEntryInDistance, outputPos.y - outputDir.y * $Const.DroneEntryInDistance, outputPos.z - outputDir.z * $Const.DroneEntryInDistance));
  // getGlobalPosition@5412
  var outputOutPos = b.getGlobalPosition(new h3d.VectorImpl@664(outputPos.x + outputDir.x * $Const.DroneEntryOutDistance, outputPos.y + outputDir.y * $Const.DroneEntryOutDistance, outputPos.z + outputDir.z * $Const.DroneEntryOutDistance));
  return {inputInPos: inputInPos, inputOutPos: inputOutPos, outputInPos: outputInPos, outputOutPos: outputOutPos};
}

