// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.SpaceRouteHub extends st.State {
  var lastCorpo: st.Corpo;
  var routes: hxbit.ArrayProxyData;
  var references: hxbit.ArrayProxyData;
  var nextCheck: Float;
  var needsServerRegularUpdate: Bool;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.SpaceRouteHub) {
    if (__this.lastCorpo == null) {
    } else {
      if (__this.lastCorpo. == null) {
        __this.lastCorpo. = __this.lastCorpo;
      }
    }
    __ctx.input(__this.lastCorpo);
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
        // serialize@26952
        __this.routes.array.array[0].serialize(__ctx);
      }
    }
    if (__this.references == null) {
    }
    if (__this.references.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.references.array.length + 1);
      while (__this.references.array.length > 0) {
        if (__this.references.array.length <= 0) {
        }
        0++;
        if (__this.references.array.array[0] == null) {
        }
        if (__this.references.array.array[0]. == null) {
          __this.references.array.array[0]. = __this.references.array.array[0];
        }
        __ctx.input(__this.references.array.array[0]);
      }
    }
  }

  static function calcRouteDuration(b1: ent.Building, b2: ent.Building): Float {
    var minDuration = $Const.InterplanetaryLogistics_RouteDuration_Min;
    var c1 = $Const.InterplanetaryLogistics_RouteDuration_C1 * $Const.DISTANCE_TO_NANOPARSEC;
    // get_system@5483
    // get_system@5483
    if (b1.get_system() == b2.get_system()) {
      // rawDistance@5420
      return c1 * b1.rawDistance(b2);
      return minDuration;
    }
    var c2 = $Const.InterplanetaryLogistics_RouteDuration_C2 * $Const.DISTANCE_TO_NANOPARSEC;
    var c3 = $Const.InterplanetaryLogistics_RouteDuration_C3 * $Const.DISTANCE_TO_NANOPARSEC;
    var systemRadius = 1;
    var systemDiameter = 2 * systemRadius;
    // get_system@5483
    // get_system@5483
    // getMinDistanceBetweenSectors@17480
    var minSectorDist = getMinDistanceBetweenSectors(b1.get_system().sector, b2.get_system().sector);
    // get_system@5483
    // get_system@5483
    // rawDistance@5420
    return c1 * systemDiameter + c2 * b1.get_system().rawDistance(b2.get_system()) - systemDiameter - minSectorDist + c3 * minSectorDist;
    return minDuration;
  }

  static function canCorposBeConnected(c1: st.Corpo, c2: st.Corpo): Bool {
    if (c1 != null) {
    }
    if (c2 == null) {
      return false;
    }
    if (c1 == c2) {
      return true;
    }
    if (c1.singlePlayer != null) {
      if (c2.singlePlayer != null) {
        return false;
      }
    }
    if (c1.singlePlayer == null) {
      if (c2.singlePlayer == null) {
        return false;
      }
    }
    if (c1.singlePlayer != null) {
    }
    if (c1.singlePlayer.nameRef.corpo != c2) {
    }
    if (c2.singlePlayer != null) {
      if (c2.singlePlayer.nameRef.corpo == c1) {
        return true;
      }
    }
    return false;
  }

  static function canSpaceBasesBeConnected(sb1: ent.SpaceBase, sb2: ent.SpaceBase): Bool {
    if (sb1 != sb2) {
      if (sb1.abandonedTime <= 0) {
      }
    }
    return false;
    // get_owner@17122
    // get_owner@17122
    // canCorposBeConnected@17482
    return canCorposBeConnected(sb1.get_owner(), sb2.get_owner());
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.SpaceRouteHub) {
    // set_lastCorpo@17459
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        reg17++;
        __ctx.inPos = reg17;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@26975
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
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
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_routes@17423
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        e0 = __ctx.usedStructs(st.$SpaceRouteHub, st.$SpaceRouteHub.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_references@17424
  }

  static function getMinDistanceBetweenSectors(sector1: st.Sector, sector2: st.Sector): Float {
    if (sector1 == sector2) {
      return 0;
    }
    var minSectorDistSq = $Math.POSITIVE_INFINITY;
    if (sector1.systems == null) {
    }
    while (sector1.systems.array.length > 0) {
      reg10++;
      if (sector1.systems.array.length <= 0) {
        var sys1 = null;
      }
      sys1 = sector1.systems.array.array[0];
      if (sector2.systems == null) {
      }
      while (sector2.systems.array.length > 0) {
        reg11++;
        if (sector2.systems.array.length <= 0) {
          var sys2 = null;
        }
        sys2 = sector2.systems.array.array[0];
        // rawDistanceSq@5537
        var ds = sys1.rawDistanceSq(sys2);
        minSectorDistSq = ds;
      }
    }
    // math_sqrt@15808
    var minSectorDist = math_sqrt(minSectorDistSq);
    return minSectorDist;
  }

  static function getFromBuilding(b: ent.Building): st.SpaceRouteHub {
    // check@14
    var sp = if (ent.b.$ShuttlePad.check(b)) {
      b;
    } else {
      null;
    };
    if (sp != null) {
      // check@14
      if (ent.$SpaceBase.check(sp.parentState)) {
      }
      return null.spaceRoutes;
    }
    return null;
  }

  static function __constructor__(parent: st.SpaceRouteHub, _: ent.SpaceBase) {
    this.needsServerRegularUpdate = true;
    // __constructor__@5334
    __constructor__(this, parent);
    // getClass@15771
    if (getClass(this) == st.$SpaceRouteHub) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function hasTransaction(): Bool {
    return true;
  }

  function patch(_: Function) {
    // patch@5077
    this.patch(afterInit);
    // fixNullRefs@17422
    this.fixNullRefs();
  }

  function serverResetData() {
    // fixNullRefs@17422
    this.fixNullRefs();
  }

  function fixNullRefs() {
    this.__host = null;
    while (reg1.references.array.length > 0) {
      reg10--;
      if (reg1.references.array.length <= reg10) {
      }
      if (reg1.references.array.array[reg10] == null) {
        new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
        new dynobj@10325()["lineNumber"] = 50;
        new dynobj@10325()["className"] = "st.SpaceRouteHub";
        new dynobj@10325()["methodName"] = "fixNullRefs";
        trace("Removing null ref in references");
      }
      if (reg1.references.array.array[reg10] == null) {
        // remove@74
        if (reg1.references.array.remove(reg1.references.array.array[reg10])) {
          if (reg1.references.obj != null) {
          }
        }
      }
    }
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      reg10++;
      if (this.routes.array.length <= 0) {
      }
      if (this.routes.array.array[0].state == [unknown enum variant]) {
        if (this.routes.array.array[0].src != null) {
          if (this.routes.array.array[0].src.building == null) {
            new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
            new dynobj@10325()["lineNumber"] = 55;
            new dynobj@10325()["className"] = "st.SpaceRouteHub";
            new dynobj@10325()["methodName"] = "fixNullRefs";
            trace("Removing null ref in route src");
            if (this.routes.array.array[0].obj != null) {
            }
            if (this.routes.array.array[0].src != null) {
              // unbindHost@26962
              this.routes.array.array[0].src.unbindHost();
            }
            this.routes.array.array[0].src = null;
            if (null != null) {
              if (this.routes.array.array[0] == null) {
              }
              if (this.routes.array.array[0]. == null) {
                this.routes.array.array[0]. = this.routes.array.array[0];
              }
              // bindHost@26961
              null.bindHost(this.routes.array.array[0], 0);
            }
          }
        }
      }
    }
    this.__host = this.__host;
  }

  function set_routes(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.routes != r) {
      // networkSetBit@5031
      this.networkSetBit(2);
      if (r != null) {
        if (this. == null) {
          this. = this;
        }
        r.obj = this;
        r.bit = 2;
      }
    }
    this.routes = r;
    if (!this.needsServerRegularUpdate) {
      this.needsServerRegularUpdate = true;
      this.nextCheck = 0;
      // syncServerRegularUpdate@5087
      this.syncServerRegularUpdate();
    }
    return r;
  }

  function set_references(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.references != r) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (r != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        r.bindHost(this, 3);
      }
    }
    this.references = r;
    if (!this.needsServerRegularUpdate) {
      this.needsServerRegularUpdate = true;
      this.nextCheck = 0;
      // syncServerRegularUpdate@5087
      this.syncServerRegularUpdate();
    }
    return r;
  }

  function get_spaceBase(): ent.SpaceBase {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    return null;
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    return this.parentState.(op, propId, client);
  }

  function hasServerRegularUpdate(): Bool {
    return this.needsServerRegularUpdate;
  }

  function isCurrentServer(): Bool {
    return true;
  }

  function serverRegularUpdate(_: Float) {
    // serverRegularUpdate@5089
    this.serverRegularUpdate(dt);
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    var now = get_value(st.$State.CURRENT_MODE).0.state.time;
    var updatePeriod = 10;
    this.nextCheck = now + updatePeriod;
    this.needsServerRegularUpdate = false;
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      reg20++;
      if (this.routes.array.length <= 0) {
        var r = null;
      }
      r = this.routes.array.array[0];
      // canUpdate@26927
      if (r.canUpdate()) {
        // updateRoutes@17430
        this.updateRoutes();
        break;
        this.nextCheck = this.nextCheck;
        this.needsServerRegularUpdate = true;
      }
    }
  }

  function updateRoutes() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = reg1;
    // <none>@334
    var states = <none>(alloc_array([missing expr], 1));
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    var now = get_value(st.$State.CURRENT_MODE).0.state.time;
    var timeMargin = 1;
    if (this.routes == null) {
    }
    while (this.routes.array.length > 0) {
      reg21++;
      if (this.routes.array.length <= 0) {
        var r = null;
      }
      r = this.routes.array.array[0];
      if (r.state != [unknown enum variant]) {
        // getDestinationCorpo@26942
        var corpo = r.getDestinationCorpo();
        if (corpo != null) {
          // indexOf@75
          if (0 > states.indexOf(corpo, null)) {
            // push@64
          }
        }
      }
      if (r.state == [unknown enum variant]) {
        if (r.dst.building.setup()) {
          // check@14
          if (ent.b.$ShuttlePad.check(r.dst.building)) {
            var dstPad = r.dst.building;
          }
          dstPad = null;
          if (dstPad != null) {
            // check@14
            if (ent.$SpaceBase.check(dstPad.parentState)) {
            }
            // indexOf@75
            if (0 > states.indexOf(null.spaceRoutes, null)) {
              // push@64
            }
          }
          // check@14
          if (ent.b.$ShuttlePad.check(r.src.building)) {
            var srcPad = r.src.building;
          }
          srcPad = null;
          if (srcPad != null) {
            // check@14
            if (ent.$SpaceBase.check(srcPad.parentState)) {
            }
            // indexOf@75
            if (0 > states.indexOf(null.spaceRoutes, null)) {
              // push@64
            }
          }
        }
      }
    }
    // closure capture
    <construct0>().0 = states;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41840
    // transactions@5333
    transactions(states, (_: other) -> {
      if (reg0.1.routes == null) {
      }
      while (reg0.1.routes.array.length > 0) {
        reg7++;
        if (reg0.1.routes.array.length <= 0) {
          var r = null;
        }
        r = reg0.1.routes.array.array[0];
        // tryUpdateRoute@17431
      }
    }, null);
  }

  function tryUpdateRoute(lockedStates: st.SpaceRoute, _: hl.types.ArrayObj): other {
    if (r.state == [unknown enum variant]) {
      return [unknown enum variant];
    }
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    var now = get_value(st.$State.CURRENT_MODE).0.state.time;
    return [unknown enum variant];
    if (!r.dst.building.setup()) {
      return [unknown enum variant];
    }
    var dstStorage = null;
    // check@14
    var pad = if (ent.b.$ShuttlePad.check(r.dst.building)) {
      r.dst.building;
    } else {
      null;
    };
    if (pad != null) {
      // getStorageAccess@26319
      dstStorage = pad.getStorageAccess();
    }
    // check@14
    var station = if (ent.b.$Station.check(r.dst.building)) {
      r.dst.building;
    } else {
      null;
    };
    if (station != null) {
      // getDestinationCorpo@26942
      var corpo = r.getDestinationCorpo();
      if (corpo != null) {
        if (corpo == this.lastCorpo) {
          if (lockedStates != null) {
            // contains@73
            if (!lockedStates.contains(corpo)) {
              new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
              new dynobj@10325()["lineNumber"] = 209;
              new dynobj@10325()["className"] = "st.SpaceRouteHub";
              new dynobj@10325()["methodName"] = "tryUpdateRoute";
              trace("Postponing corpo arrival");
              return [unknown enum variant];
            }
          }
          // getStorage@6714
          if (corpo.getStorage(station) == null) {
          } else {
            if (corpo.getStorage(station). == null) {
              corpo.getStorage(station). = corpo.getStorage(station);
            }
          }
          dstStorage = corpo.getStorage(station);
        }
      }
    }
    if (dstStorage == null) {
      new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
      new dynobj@10325()["lineNumber"] = 222;
      new dynobj@10325()["className"] = "st.SpaceRouteHub";
      new dynobj@10325()["methodName"] = "tryUpdateRoute";
      trace("Route destination no longer valid, turning around without exchange");
    } else {
      var lim = if (0 > r.dst.exportLimit) {
        10000000;
      } else {
        r.dst.exportLimit;
      };
      // getShuttleCapacity@26940
      var shuttleCapacity = r.getShuttleCapacity();
      // getWeight@21680
      var cargoSU = getWeight(r.cargo, null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Shuttle cargo is over capacity: " + __alloc__(ftos(cargoSU, 0), 0) + " > " + __alloc__(ftos(shuttleCapacity, 0), 0) + ": " + string(r.cargo));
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
      logError("spacecraft", getVersion(), "Shuttle cargo is over capacity: " + __alloc__(ftos(cargoSU, 0), 0) + " > " + __alloc__(ftos(shuttleCapacity, 0), 0) + ": " + string(r.cargo), false, new dynobj@10325(), null, null);
      // eraseItemsOverCapacity@41827
      eraseItemsOverCapacity(r.cargo, shuttleCapacity);
      // getWeight@21680
      var w = getWeight(r.cargo, null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
      new dynobj@10325()["lineNumber"] = 235;
      new dynobj@10325()["className"] = "st.SpaceRouteHub";
      new dynobj@10325()["methodName"] = "tryUpdateRoute";
      trace("Cargo after trimming: " + __alloc__(ftos(w, 10), 10) + " / " + __alloc__(ftos(shuttleCapacity, 10), 10) + " (" + __alloc__(ftos(shuttleCapacity - w, 10), 10) + " free): " + string(r.cargo));
      if (r.src != null) {
      }
      // exchangeWithSwap@41822
      exchangeWithSwap(r.cargo, shuttleCapacity, null, dstStorage, r.dst.exportItem, lim);
      if (r.obj != null) {
      }
    }
    switch (r.state.constructorIndex) {
      case 0:
      case 2:
        if (r.obj != null) {
        }
        r.state = [unknown enum variant];
        if (r.obj != null) {
        }
        if (r.src != null) {
          // unbindHost@26962
          r.src.unbindHost();
        }
        r.src = null;
        if (null != null) {
          if (r == null) {
          } else {
            if (r. == null) {
              r. = r;
            }
          }
          // bindHost@26961
          null.bindHost(r, 0);
        }
        // rebuildReferences@17435
        this.rebuildReferences();
      case 1:
        // swap@26939
        r.swap();
        // calcRouteDuration@17479
        var routeDuration = calcRouteDuration(r.src.building, r.dst.building);
        if (r.obj != null) {
        }
        r.startTime = now;
        if (r.obj != null) {
        }
        r.endTime = now + routeDuration;
        if (r.state == [unknown enum variant]) {
          // check@14
          var returnPad = if (ent.b.$ShuttlePad.check(r.dst.building)) {
            r.dst.building;
          } else {
            null;
          };
          if (returnPad == null) {
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Destination is supposed to be a ShuttlePad");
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
            logError("spacecraft", getVersion(), "Destination is supposed to be a ShuttlePad", false, new dynobj@10325(), null, null);
          } else {
            // cancelRoute@17470
            cancelRoute(this, returnPad, r.dst.slotIndex, null, null);
          }
        }
    }
    return [unknown enum variant];
  }

  function getRoutesWithBuilding(occupyingOnly: ent.Building, _: Bool): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var all = <none>(alloc_array([missing expr], 0));
    if (this.references == null) {
    }
    while (this.references.array.length > 0) {
      reg12++;
      if (this.references.array.length <= 0) {
        var ref = null;
      }
      ref = this.references.array.array[0];
      if (ref.routes == null) {
      }
      while (ref.routes.array.length > 0) {
        reg13++;
        if (ref.routes.array.length <= 0) {
          var r = null;
        }
        r = ref.routes.array.array[0];
        if (r.src != null) {
          if (r.src.building == b) {
            if (0 > r.src.slotIndex) {
            }
            if (!occupyingOnly) {
              // push@64
            }
          }
        }
        if (r.dst.building == b) {
          // push@64
        }
      }
    }
    return all;
  }

  function getHubsRelatedToBuilding(_: ent.Building): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var hubs = <none>(alloc_array([missing expr], 0));
    if (this.references == null) {
    }
    while (this.references.array.length > 0) {
      reg11++;
      if (this.references.array.length <= 0) {
        var ref = null;
      }
      ref = this.references.array.array[0];
      if (ref.routes == null) {
      }
      while (ref.routes.array.length > 0) {
        reg12++;
        if (ref.routes.array.length <= 0) {
          var route = null;
        }
        route = ref.routes.array.array[0];
        if (route.src != null) {
        }
        if (null != b) {
        }
        if (route.dst.building == b) {
          if (route.src != null) {
            // getFromBuilding@17481
            var srcHub = getFromBuilding(route.src.building);
            if (srcHub != null) {
              // indexOf@75
              if (0 > hubs.indexOf(srcHub, null)) {
                // push@64
              }
            }
          }
          // getFromBuilding@17481
          var dstHub = getFromBuilding(route.dst.building);
          if (dstHub != null) {
            // indexOf@75
            if (0 > hubs.indexOf(dstHub, null)) {
              // push@64
            }
          }
        }
      }
    }
    return hubs;
  }

  function getRouteFromSlot(slotIndex: ent.Building, _: Int): st.SpaceRoute {
    if (this.references == null) {
    }
    while (this.references.array.length > 0) {
      reg8++;
      if (this.references.array.length <= 0) {
        var ref = null;
      }
      ref = this.references.array.array[0];
      if (ref.routes == null) {
      }
      while (ref.routes.array.length > 0) {
        reg9++;
        if (ref.routes.array.length <= 0) {
          var r = null;
        }
        r = ref.routes.array.array[0];
        if (r.src != null) {
        }
        if (null == b) {
          if (r.src.slotIndex == slotIndex) {
            return r;
          }
        }
        if (r.dst.building == b) {
          if (r.dst.slotIndex == slotIndex) {
            return r;
          }
        }
      }
    }
    return null;
  }

  function rebuildReferences() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this;
    // <none>@334
    var refs = <none>(alloc_array([missing expr], 1));
    if (this.references == null) {
    }
    while (this.references.array.length > 0) {
      reg11++;
      if (this.references.array.length <= 0) {
        var ref = null;
      }
      ref = this.references.array.array[0];
      if (ref == null) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Found a null in hub references, skipping");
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
        logError("spacecraft", getVersion(), "Found a null in hub references, skipping", false, new dynobj@10325(), null, null);
        continue;
      }
      if (ref.routes == null) {
      }
      while (ref.routes.array.length > 0) {
        reg12++;
        if (ref.routes.array.length <= 0) {
          var r = null;
        }
        r = ref.routes.array.array[0];
        if (r.src != null) {
          // getFromBuilding@17481
          var srcHub = getFromBuilding(r.src.building);
        }
        srcHub = null;
        // getFromBuilding@17481
        var dstHub = getFromBuilding(r.dst.building);
        if (srcHub == this) {
          if (dstHub != null) {
            // indexOf@75
            if (0 > refs.indexOf(dstHub, null)) {
              // push@64
            }
          }
        }
        if (dstHub == this) {
          if (srcHub != null) {
            // indexOf@75
            if (0 > refs.indexOf(srcHub, null)) {
              // push@64
            }
          }
        }
      }
    }
    if (refs == null) {
    }
    // set_references@17424
  }

  function getAvailableSlots(_: ent.b.ShuttlePad): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    var slots = allocI32(alloc_bytes(0), 0);
    // getMaxSlots@26347
    var maxSlots = b.getMaxSlots();
    while (maxSlots > 0) {
      var i = 0;
      i++;
      // push@302
    }
    // getRoutesWithBuilding@17432
    while (this.getRoutesWithBuilding(b, true).length > 0) {
      if (this.getRoutesWithBuilding(b, true).length <= 0) {
        var r = null;
      }
      r = this.getRoutesWithBuilding(b, true).array[0];
      0++;
      if (r.src != null) {
      }
      if (null == b) {
        // remove@313
      }
      if (r.dst.building == b) {
        // remove@313
      }
    }
    return slots;
  }

  function getAvailableSlotCount(_: ent.b.ShuttlePad): Int {
    // getAvailableSlots@17436
    return this.getAvailableSlots(b).length;
  }

  function findFreeSlot(_: ent.b.ShuttlePad): Int {
    // getAvailableSlots@17436
    var slots = this.getAvailableSlots(b);
    if (slots.length == 0) {
      return -1;
    }
    if (slots.length <= 0) {
    }
    return slots.bytes[0 << 2];
  }

  function addInactiveShuttle__impl(shuttle: ent.b.ShuttlePad, __return: st.ItemBase, _: Function) {
    // isType@6650
    if (!shuttle.isType("Shuttle")) {
      __return(false);
      return;
    }
    // get_spaceBase@17425
    // isCurrentServer@17120
    if (!this.get_spaceBase().isCurrentServer()) {
      __return(false);
      return;
    }
    // check@14
    if (ent.$SpaceBase.check(b.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
      if (null) {
        __return(false);
        return;
      }
    }
    // getPlayer@5073
    var player = this.getPlayer();
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = shuttle;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = player;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@41841
    // transaction@5082
    this.transaction((_: other) -> {
      if (reg0.3.storage == null) {
      } else {
        if (reg0.3.storage. == null) {
          reg0.3.storage. = reg0.3.storage;
        }
      }
      // contains@27573
      if (!contains(reg0.3.storage, reg0.1, null)) {
        reg0.2(false);
        return;
      }
      // findFreeSlot@17438
      var slotIndex = reg0.4.findFreeSlot(reg0.0);
      if (slotIndex == -1) {
        reg0.2(false);
        return;
      }
      // consume@7145
      reg0.3.storage.consume(reg0.1, 1);
      // createInactive@26971
      var route = createInactive(reg0.0, slotIndex, reg0.1);
      if (route != null) {
        if (reg0.4.routes == null) {
        } else {
          if (reg0.4.routes. == null) {
            reg0.4.routes. = reg0.4.routes;
          }
        }
        // bindHost@6884
        route.bindHost(reg0.4.routes, 0);
      }
      // push@64
      if (reg0.4.routes.obj != null) {
      }
      // toDebugString@26943
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
      new dynobj@10325()["lineNumber"] = 466;
      new dynobj@10325()["className"] = "st.SpaceRouteHub";
      new dynobj@10325()["methodName"] = "addInactiveShuttle__impl";
      trace("Added " + route.toDebugString());
      reg0.2(true);
    }, null);
  }

  function removeInactiveShuttle__impl(slotIndex: ent.b.ShuttlePad, __return: Int, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    // closure capture
    <construct0>().0 = pad;
    // closure capture
    <construct0>().1 = slotIndex;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = player;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@41842
    // transaction@5082
    this.transaction((_: other) -> {
      // getRouteFromSlot@17434
      var route = reg0.4.getRouteFromSlot(reg0.0, reg0.1);
      if (route != null) {
      }
      if (route.state != [unknown enum variant]) {
        reg0.2(false);
        return;
      }
      // remove@74
      if (reg0.4.routes.array.remove(route)) {
        if (route != null) {
          // unbindHost@6885
          route.unbindHost();
        }
        if (reg0.4.routes.obj != null) {
        }
      }
      if (!reg0.4.routes.array.remove(route)) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Can't remove inactive route, not owned");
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
        logError("spacecraft", getVersion(), "Can't remove inactive route, not owned", false, new dynobj@10325(), null, null);
        reg0.2(false);
        return;
      }
      // store@7144
      reg0.3.storage.store(route.shuttle, 1);
      if (reg0.3.storage == null) {
      } else {
        if (reg0.3.storage. == null) {
          reg0.3.storage. = reg0.3.storage;
        }
      }
      // storeAll@22109
      // toDebugString@26943
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
      new dynobj@10325()["lineNumber"] = 491;
      new dynobj@10325()["className"] = "st.SpaceRouteHub";
      new dynobj@10325()["methodName"] = "removeInactiveShuttle__impl";
      trace("Removed " + route.toDebugString());
      reg0.2(true);
    }, null);
  }

  function ownsRoute(_: st.SpaceRoute): Bool {
    // contains@73
    return this.routes.array.contains(r);
  }

  function checkRoute(slot: ent.b.ShuttlePad, dst: Int, importItem: ent.Building, exportItem: st.ItemBase, ways: st.ItemBase, _: Int): <none> {
    if (pad != null) {
    }
    if (dst == null) {
      return "Unspecified endpoint";
    }
    if (pad == dst) {
      return "Invalid endpoint";
    }
    // getRouteFromSlot@17434
    var route = this.getRouteFromSlot(pad, slot);
    if (route == null) {
      return "Route not found";
    }
    if (ways != 1) {
      if (importItem == null) {
        if (exportItem == null) {
          return $Texts.logistics_cannot_create_route_with_no_items;
        }
      }
    }
    var dstSP = null;
    if (dst != null) {
      // check@14
      if (ent.b.$ShuttlePad.check(dst)) {
      }
      dstSP = null;
      if (dstSP != null) {
        // check@14
        if (ent.$SpaceBase.check(dstSP.parentState)) {
        }
        if (null != null) {
        }
      }
      if (null != null) {
        if (null) {
          return "Destination is abandoned";
        }
      }
    } else {
      if (ways == 1) {
        return "One-way trips to a station are not allowed";
      }
      // getCorpoFromBuilding@26974
      var corpo = getCorpoFromBuilding(pad);
      if (corpo == null) {
        return "Corpo not found";
      }
      // check@14
      var st = if (ent.b.$Station.check(dst)) {
        dst;
      } else {
        null;
      };
      // getStorage@6714
      var cs = corpo.getStorage(st);
      if (cs == null) {
        return "No corpo storage";
      }
    }
    switch (route.state.constructorIndex) {
      case 0:
        if (dstSP != null) {
          // check@14
          if (ent.$SpaceBase.check(dstSP.parentState)) {
          }
          var dstHub = null.spaceRoutes;
          // findFreeSlot@17438
          var dstSlot = dstHub.findFreeSlot(dstSP);
          if (dstSlot == -1) {
            return "No free slots at destination";
          }
        }
        if (exportItem != null) {
          // canConsume@5658
          if (!canConsume(pad, exportItem, 1, null, null)) {
            // formatItem@20770
            return $Texts.logistics_export_item_unavailable({item: formatItem(exportItem)});
          }
        }
      case 2:
        return "Can't change route endpoints when the shuttle is cancelling";
        var rdst = if (route.dst.building == pad) {
          if (route.src != null) {
          }
          null;
        } else {
          route.dst.building;
        };
        if (dst != rdst) {
          return "Can't change route endpoints when the shuttle is in flight";
        }
    }
    return null;
  }

  function configureInactiveRoute__impl(srcSlot: ent.b.ShuttlePad, dst: Int, ways: ent.Building, exportItem: Int, exportAmount: st.ItemBase, importItem: Int, importAmount: st.ItemBase, __return: Int, _: Function) {
    if (src == dst) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Source and destination must not be the same");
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
      logError("spacecraft", getVersion(), "Source and destination must not be the same", false, new dynobj@10325(), null, null);
      __return(false);
      return;
    }
    if (src != null) {
    }
    if (dst == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Source and destination must not be null");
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
      logError("spacecraft", getVersion(), "Source and destination must not be null", false, new dynobj@10325(), null, null);
      __return(false);
      return;
    }
    // check@14
    var dstSP = if (ent.b.$ShuttlePad.check(dst)) {
      dst;
    } else {
      null;
    };
    if (ways == 1) {
      if (dstSP == null) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Can't send a shuttle to a one-way trip to a station");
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
        logError("spacecraft", getVersion(), "Can't send a shuttle to a one-way trip to a station", false, new dynobj@10325(), null, null);
        __return(false);
        return;
      }
    }
    var dstHub = if (dstSP != null) {
      // check@14
      if (ent.$SpaceBase.check(dstSP.parentState)) {
      }
      null.spaceRoutes;
    } else {
      null;
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this;
    // <none>@334
    var states = <none>(alloc_array([missing expr], 1));
    if (dstHub != null) {
      // push@64
    }
    // closure capture
    <construct0>().0 = src;
    // closure capture
    <construct0>().1 = srcSlot;
    // closure capture
    <construct0>().2 = dst;
    // closure capture
    <construct0>().3 = ways;
    // closure capture
    <construct0>().4 = exportItem;
    // closure capture
    <construct0>().5 = exportAmount;
    // closure capture
    <construct0>().6 = importItem;
    // closure capture
    <construct0>().7 = importAmount;
    // closure capture
    <construct0>().8 = __return;
    // closure capture
    <construct0>().9 = dstSP;
    // closure capture
    <construct0>().10 = dstHub;
    // closure capture
    <construct0>().11 = states;
    // closure capture
    <construct0>().12 = this;
    // closure : <none>@41843
    // transactions@5333
    transactions(states, (_: other) -> {
      // getRouteFromSlot@17434
      var route = reg0.12.getRouteFromSlot(reg0.0, reg0.1);
      if (route != null) {
      }
      if (route.state != [unknown enum variant]) {
        reg0.8(false);
        return;
      }
      if (reg0.9 != null) {
        // check@14
        if (ent.$SpaceBase.check(reg0.9.parentState)) {
        }
        if (null != null) {
        }
      }
      if (null != null) {
      }
      if (null) {
      }
      if (false) {
        reg0.8(false);
        return;
      }
      // get_system@5483
      // get_system@5483
      if (reg0.0.get_system() != reg0.2.get_system()) {
        var maxDistanceNP = route.shuttle.<field9>("ShuttleRange", null, null);
        // get_system@5483
        // get_system@5483
        // rawDistance@5420
        var d = $Const.DISTANCE_TO_NANOPARSEC * reg0.0.get_system().rawDistance(reg0.2.get_system());
        reg0.8(false);
        return;
      }
      var dstSlot = 0;
      if (reg0.9 != null) {
        // findFreeSlot@17438
        dstSlot = reg0.10.findFreeSlot(reg0.9);
        if (dstSlot == -1) {
          reg0.8(false);
          return;
        }
      } else {
        // check@14
        var st = if (ent.b.$Station.check(reg0.2)) {
          reg0.2;
        } else {
          null;
        };
        if (st == null) {
          // getName@5656
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Invalid destination " + st.getName());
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
          logError("spacecraft", getVersion(), "Invalid destination " + st.getName(), false, new dynobj@10325(), null, null);
          reg0.8(false);
          return;
        }
        // getCorpoFromBuilding@26974
        var corpo = getCorpoFromBuilding(reg0.0);
        if (corpo == null) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "No corpo found for destination station");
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
          logError("spacecraft", getVersion(), "No corpo found for destination station", false, new dynobj@10325(), null, null);
          reg0.8(false);
          return;
        }
        // getStorage@6714
        var cs = corpo.getStorage(st);
        if (cs == null) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "No corpo storage at destination");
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
          logError("spacecraft", getVersion(), "No corpo storage at destination", false, new dynobj@10325(), null, null);
          reg0.8(false);
          return;
        }
        // set_lastCorpo@17459
      }
      if (route.obj != null) {
      }
      if (route.dst != null) {
      }
      if (new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(reg0.0, reg0.4, reg0.5, reg0.1) != null) {
        if (route == null) {
        } else {
          if (route. == null) {
          }
        }
      }
      if (route.obj != null) {
      }
      if (route.src != null) {
      }
      if (new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(reg0.2, reg0.6, reg0.7, dstSlot) != null) {
        if (route == null) {
        } else {
          if (route. == null) {
          }
        }
      }
      if (reg0.10 != null) {
        // contains@73
        if (!reg0.10.references.array.contains(reg0.12)) {
          // push@64
          if (reg0.10.references.obj != null) {
          }
        }
        // contains@73
        if (!reg0.12.references.array.contains(reg0.10)) {
          // push@64
          if (reg0.12.references.obj != null) {
          }
        }
      }
      if (route.obj != null) {
      }
      route.state = [unknown enum variant];
      // tryUpdateRoute@17431
      var ur = reg0.12.tryUpdateRoute(route, reg0.11);
      if (ur != [unknown enum variant]) {
        // string@388
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Failed to update route with new destination: " + string(ur));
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
        logError("spacecraft", getVersion(), "Failed to update route with new destination: " + string(ur), false, new dynobj@10325(), null, null);
      }
      if (reg0.3 == 1) {
        // cancelRoute@17470
        cancelRoute(reg0.10, reg0.9, dstSlot, null, null);
      } else {
        if (reg0.3 == 2) {
          if (route.obj != null) {
          }
          route.state = [unknown enum variant];
        }
        // toDebugString@26943
        // __add__@21
        new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
        new dynobj@10325()["lineNumber"] = 690;
        new dynobj@10325()["className"] = "st.SpaceRouteHub";
        new dynobj@10325()["methodName"] = "configureInactiveRoute__impl";
        trace("Configured " + route.toDebugString());
      }
      reg0.8(true);
    }, null);
  }

  function configureActiveRoute__impl(slot: ent.b.ShuttlePad, oneWay: Int, exportItem: Bool, exportAmount: st.ItemBase, importItem: Int, importAmount: st.ItemBase, __return: Int, _: Function) {
    if (pad == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Pad must not be null");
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
      logError("spacecraft", getVersion(), "Pad must not be null", false, new dynobj@10325(), null, null);
      __return(false);
      return;
    }
    // alloc_array@333
    // getRouteFromSlot@17434
    alloc_array([missing expr], 1)[0] = this.getRouteFromSlot(pad, slot);
    // <none>@334
    var route = <none>(alloc_array([missing expr], 1));
    if (route.length <= 0) {
    }
    if (route.array[0] == null) {
      __return(false);
      return;
    }
    if (route.length <= 0) {
    }
    var srcHub = if (route.array[0].src != null) {
      if (route.length <= 0) {
      }
      // getFromBuilding@17481
      getFromBuilding(route.array[0].src.building);
    } else {
      null;
    };
    if (route.length <= 0) {
    }
    var dstHub = if (route.array[0].dst != null) {
      if (route.length <= 0) {
      }
      // getFromBuilding@17481
      getFromBuilding(route.array[0].dst.building);
    } else {
      null;
    };
    if (oneWay) {
      if (dstHub == null) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Can't send a shuttle to a one-way trip to a station");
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
        logError("spacecraft", getVersion(), "Can't send a shuttle to a one-way trip to a station", false, new dynobj@10325(), null, null);
        __return(false);
        return;
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this;
    // <none>@334
    var states = <none>(alloc_array([missing expr], 1));
    if (srcHub != null) {
      // push@64
    }
    if (dstHub != null) {
      // push@64
    }
    if (states.length == 0) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Expected at least one hub for transaction");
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
      logError("spacecraft", getVersion(), "Expected at least one hub for transaction", false, new dynobj@10325(), null, null);
      return;
    }
    // closure capture
    <construct0>().0 = pad;
    // closure capture
    <construct0>().1 = slot;
    // closure capture
    <construct0>().2 = oneWay;
    // closure capture
    <construct0>().3 = exportItem;
    // closure capture
    <construct0>().4 = exportAmount;
    // closure capture
    <construct0>().5 = importItem;
    // closure capture
    <construct0>().6 = importAmount;
    // closure capture
    <construct0>().7 = __return;
    // closure capture
    <construct0>().8 = route;
    // closure capture
    <construct0>().9 = dstHub;
    // closure capture
    <construct0>().10 = this;
    // closure : <none>@41844
    // transactions@5333
    transactions(states, (_: other) -> {
      // getRouteFromSlot@17434
      if (reg0.8.length <= 0) {
        // __expand@84
        reg0.8.__expand(0);
      }
      reg0.8.array[0] = reg0.10.getRouteFromSlot(reg0.0, reg0.1);
      if (reg0.8.length <= 0) {
      }
      if (reg0.8.array[0] != null) {
        if (reg0.8.length <= 0) {
        }
      }
      if (reg0.8.array[0].state != [unknown enum variant]) {
        if (reg0.8.length <= 0) {
        }
        if (reg0.8.array[0].state != [unknown enum variant]) {
          reg0.7(false);
          return;
        }
      }
      if (reg0.8.length <= 0) {
      }
      var src = if (reg0.8.array[0].dst.building == reg0.0) {
        if (reg0.8.length <= 0) {
        }
        reg0.8.array[0].dst;
      } else {
        if (reg0.8.length <= 0) {
        }
        reg0.8.array[0].src;
      };
      if (reg0.8.length <= 0) {
      }
      var dst = if (reg0.8.array[0].dst.building == reg0.0) {
        if (reg0.8.length <= 0) {
        }
        reg0.8.array[0].src;
      } else {
        if (reg0.8.length <= 0) {
        }
        reg0.8.array[0].dst;
      };
      if (src.obj != null) {
      }
      src.exportItem = reg0.3;
      if (reg0.3 == null) {
      }
      if (src.exportLimit != reg0.4) {
        if (src.obj != null) {
        }
      }
      src.exportLimit = reg0.4;
      if (dst.obj != null) {
      }
      dst.exportItem = reg0.5;
      if (reg0.5 == null) {
      }
      if (dst.exportLimit != reg0.6) {
        if (dst.obj != null) {
        }
      }
      dst.exportLimit = reg0.6;
      if (reg0.2) {
        if (reg0.8.length <= 0) {
        }
        // check@14
        var dstPad = if (ent.b.$ShuttlePad.check(reg0.8.array[0].dst.building)) {
          reg0.8.array[0].dst.building;
        } else {
          null;
        };
        if (dstPad == null) {
          reg0.7(false);
          return;
        }
        if (reg0.8.length <= 0) {
        }
        // cancelRoute@17470
        cancelRoute(reg0.9, dstPad, reg0.8.array[0].dst.slotIndex, null, null);
      } else {
        if (reg0.8.length <= 0) {
        }
        // toDebugString@26943
        // __add__@21
        new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
        new dynobj@10325()["lineNumber"] = 762;
        new dynobj@10325()["className"] = "st.SpaceRouteHub";
        new dynobj@10325()["methodName"] = "configureActiveRoute__impl";
        trace("Configured " + reg0.8.array[0].toDebugString());
      }
      reg0.7(true);
    }, null);
  }

  function cancelRoute__impl(slot: ent.b.ShuttlePad, removeSource: Int, __return: other, _: Function) {
    removeSource = if (removeSource == null) {
      false;
    } else {
      removeSource;
    };
    // check@14
    if (ent.$SpaceBase.check(pad.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
      if (null) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Can't return to abandoned base, use removeRoute instead");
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
        logError("spacecraft", getVersion(), "Can't return to abandoned base, use removeRoute instead", false, new dynobj@10325(), null, null);
        __return(false);
        return;
      }
    }
    // alloc_array@333
    // getRouteFromSlot@17434
    alloc_array([missing expr], 1)[0] = this.getRouteFromSlot(pad, slot);
    // <none>@334
    var route = <none>(alloc_array([missing expr], 1));
    if (route.length <= 0) {
    }
    if (route.array[0] == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "No route found to cancel");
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
      logError("spacecraft", getVersion(), "No route found to cancel", false, new dynobj@10325(), null, null);
      __return(false);
      return;
    }
    if (route.length <= 0) {
    }
    if (route.array[0].src == null) {
      __return(false);
      return;
    }
    // alloc_array@333
    if (route.length <= 0) {
    }
    // getFromBuilding@17481
    alloc_array([missing expr], 1)[0] = getFromBuilding(route.array[0].src.building);
    // <none>@334
    var srcHub = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    if (route.length <= 0) {
    }
    // getFromBuilding@17481
    alloc_array([missing expr], 1)[0] = getFromBuilding(route.array[0].dst.building);
    // <none>@334
    var dstHub = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    var states = <none>(alloc_array([missing expr], 0));
    if (srcHub.length <= 0) {
    }
    if (srcHub.array[0] != null) {
      if (srcHub.length <= 0) {
      }
      // push@64
    }
    if (dstHub.length <= 0) {
    }
    if (dstHub.array[0] != null) {
      if (dstHub.length <= 0) {
      }
      // push@64
    }
    if (states.length == 0) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Expected at least one hub for transaction");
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
      logError("spacecraft", getVersion(), "Expected at least one hub for transaction", false, new dynobj@10325(), null, null);
      return;
    }
    // closure capture
    <construct0>().0 = pad;
    // closure capture
    <construct0>().1 = slot;
    // closure capture
    <construct0>().2 = removeSource;
    // closure capture
    <construct0>().3 = __return;
    // closure capture
    <construct0>().4 = route;
    // closure capture
    <construct0>().5 = srcHub;
    // closure capture
    <construct0>().6 = dstHub;
    // closure capture
    <construct0>().7 = this;
    // closure : <none>@41845
    // transactions@5333
    transactions(states, (_: other) -> {
      // getRouteFromSlot@17434
      if (reg0.4.length <= 0) {
        // __expand@84
        reg0.4.__expand(0);
      }
      reg0.4.array[0] = reg0.7.getRouteFromSlot(reg0.0, reg0.1);
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.array[0] != null) {
        if (reg0.4.length <= 0) {
        }
      }
      if (reg0.4.array[0].state != [unknown enum variant]) {
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.array[0].state != [unknown enum variant]) {
          reg0.3(false);
          return;
        }
      }
      if (reg0.6.length <= 0) {
      }
      // check@14
      if (ent.$SpaceBase.check(reg0.0.parentState)) {
      }
      if (reg0.6.array[0] != null.spaceRoutes) {
        if (reg0.4.length <= 0) {
        }
        // swap@26939
        reg0.4.array[0].swap();
        var temp = if (reg0.6.length <= 0) {
          null;
        } else {
          reg0.6.array[0];
        };
        if (reg0.5.length <= 0) {
        }
        if (reg0.6.length <= 0) {
          // __expand@84
          reg0.6.__expand(0);
        }
        reg0.6.array[0] = reg0.5.array[0];
        if (reg0.5.length <= 0) {
          // __expand@84
          reg0.5.__expand(0);
        }
        reg0.5.array[0] = temp;
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        var now = get_value(st.$State.CURRENT_MODE).0.state.time;
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.array[0].obj != null) {
          if (reg0.4.length <= 0) {
          }
          if (reg0.4.length <= 0) {
          }
        }
        if (reg0.4.length <= 0) {
        }
        reg0.4.array[0].endTime = now + now - reg0.4.array[0].startTime;
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.array[0].obj != null) {
          if (reg0.4.length <= 0) {
          }
          if (reg0.4.length <= 0) {
          }
        }
        if (reg0.4.length <= 0) {
        }
        reg0.4.array[0].startTime = now;
      }
      if (reg0.5.length <= 0) {
      }
      if (reg0.5.array[0] != null) {
        if (reg0.5.length <= 0) {
        }
        if (reg0.4.length <= 0) {
        }
        // ownsRoute@17441
        if (reg0.5.array[0].ownsRoute(reg0.4.array[0])) {
          if (reg0.5.length <= 0) {
          }
          if (reg0.4.length <= 0) {
          }
          // remove@74
          if (reg0.5.array[0].routes.array.remove(reg0.4.array[0])) {
            if (reg0.4.length <= 0) {
            }
            if (reg0.4.array[0] != null) {
              if (reg0.4.length <= 0) {
              }
              // unbindHost@6885
              reg0.4.array[0].unbindHost();
            }
            if (reg0.5.array[0].routes.obj != null) {
            }
          }
          if (reg0.6.length <= 0) {
          }
          if (reg0.4.length <= 0) {
          }
          // ownsRoute@17441
          if (reg0.6.array[0].ownsRoute(reg0.4.array[0])) {
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Double ownership");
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
            logError("spacecraft", getVersion(), "Double ownership", false, new dynobj@10325(), null, null);
          } else {
            if (reg0.6.length <= 0) {
            }
            if (reg0.4.length <= 0) {
            }
            if (reg0.4.array[0] != null) {
              if (reg0.4.length <= 0) {
              }
              if (reg0.6.array[0].routes == null) {
              } else {
                if (reg0.6.array[0].routes. == null) {
                  reg0.6.array[0].routes. = reg0.6.array[0].routes;
                }
              }
              // bindHost@6884
              reg0.4.array[0].bindHost(reg0.6.array[0].routes, 0);
            }
            if (reg0.4.length <= 0) {
            }
            // push@64
            if (reg0.6.array[0].routes.obj != null) {
            }
          }
        }
      }
      if (reg0.2) {
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.array[0].obj != null) {
          if (reg0.4.length <= 0) {
          }
          if (reg0.4.length <= 0) {
          }
        }
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.array[0].src != null) {
          if (reg0.4.length <= 0) {
          }
          // unbindHost@26962
          reg0.4.array[0].src.unbindHost();
        }
        if (reg0.4.length <= 0) {
        }
        reg0.4.array[0].src = null;
        if (null != null) {
          if (reg0.4.length <= 0) {
          }
          if (reg0.4.array[0] == null) {
          } else {
            if (reg0.4.array[0]. == null) {
              reg0.4.array[0]. = reg0.4.array[0];
            }
          }
          // bindHost@26961
          null.bindHost(reg0.4.array[0], 0);
        }
      } else {
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.length <= 0) {
        }
        // makeUnusedSlotIndex@26973
        if (reg0.4.array[0].src.slotIndex != makeUnusedSlotIndex(reg0.4.array[0].src.slotIndex)) {
          if (reg0.4.array[0].src.obj != null) {
          }
        }
        reg0.4.array[0].src.slotIndex = makeUnusedSlotIndex(reg0.4.array[0].src.slotIndex);
      }
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.array[0].dst.obj != null) {
      }
      reg0.4.array[0].dst.exportItem = null;
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.array[0].obj != null) {
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.length <= 0) {
        }
      }
      if (reg0.4.length <= 0) {
      }
      reg0.4.array[0].state = [unknown enum variant];
      if (reg0.4.length <= 0) {
      }
      // toDebugString@26943
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
      new dynobj@10325()["lineNumber"] = 864;
      new dynobj@10325()["className"] = "st.SpaceRouteHub";
      new dynobj@10325()["methodName"] = "cancelRoute__impl";
      trace("Cancelled " + reg0.4.array[0].toDebugString());
      reg0.3(true);
    }, null);
  }

  function rpcRemoveRoute__impl(slot: ent.Building, __return: Int, _: Function) {
    // closure : <none>@41846
    // removeRoute@17447
    this.removeRoute(b, slot, __return.<none>);
  }

  function removeRoute(slot: ent.Building, onDone: Int, _: Function) {
    // alloc_array@333
    // getRouteFromSlot@17434
    alloc_array([missing expr], 1)[0] = this.getRouteFromSlot(b, slot);
    // <none>@334
    var route = <none>(alloc_array([missing expr], 1));
    if (route.length <= 0) {
    }
    if (route.array[0] == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "No route found to cancel");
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
      logError("spacecraft", getVersion(), "No route found to cancel", false, new dynobj@10325(), null, null);
      if (onDone != null) {
        onDone(false, null);
      }
      return;
    }
    // alloc_array@333
    // <none>@334
    var states = <none>(alloc_array([missing expr], 0));
    if (route.length <= 0) {
    }
    var srcHub = if (route.array[0].src != null) {
      if (route.length <= 0) {
      }
      // getFromBuilding@17481
      getFromBuilding(route.array[0].src.building);
    } else {
      null;
    };
    if (srcHub != null) {
      // push@64
    }
    if (route.length <= 0) {
    }
    // getFromBuilding@17481
    var dstHub = getFromBuilding(route.array[0].dst.building);
    if (dstHub != null) {
      // push@64
    }
    if (states.length == 0) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Expected at least one hub for transaction");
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
      logError("spacecraft", getVersion(), "Expected at least one hub for transaction", false, new dynobj@10325(), null, null);
      if (onDone != null) {
        onDone(false, null);
      }
      return;
    }
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = slot;
    // closure capture
    <construct0>().2 = onDone;
    // closure capture
    <construct0>().3 = route;
    // closure capture
    <construct0>().4 = srcHub;
    // closure capture
    <construct0>().5 = dstHub;
    // closure capture
    <construct0>().6 = this;
    // closure : <none>@41847
    // transactions@5333
    transactions(states, (_: other) -> {
      // getRouteFromSlot@17434
      if (reg0.3.length <= 0) {
        // __expand@84
        reg0.3.__expand(0);
      }
      reg0.3.array[0] = reg0.6.getRouteFromSlot(reg0.0, reg0.1);
      if (reg0.3.length <= 0) {
      }
      if (reg0.3.array[0] == null) {
        new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
        new dynobj@10325()["lineNumber"] = 907;
        new dynobj@10325()["className"] = "st.SpaceRouteHub";
        new dynobj@10325()["methodName"] = "removeRoute";
        trace("Can't remove route, no longer found within transaction");
        if (reg0.2 != null) {
          reg0.2(false, null);
        }
        return;
      }
      var removed = false;
      if (reg0.4 != null) {
        removed = if (!removed) {
          if (reg0.3.length <= 0) {
          }
          // remove@74
          if (reg0.4.routes.array.remove(reg0.3.array[0])) {
            if (reg0.3.length <= 0) {
            }
            if (reg0.3.array[0] != null) {
              if (reg0.3.length <= 0) {
              }
              // unbindHost@6885
              reg0.3.array[0].unbindHost();
            }
            if (reg0.4.routes.obj != null) {
            }
          }
          reg0.4.routes.array.remove(reg0.3.array[0]);
        } else {
          true;
        };
      }
      if (reg0.5 != null) {
        removed = if (!removed) {
          if (reg0.3.length <= 0) {
          }
          // remove@74
          if (reg0.5.routes.array.remove(reg0.3.array[0])) {
            if (reg0.3.length <= 0) {
            }
            if (reg0.3.array[0] != null) {
              if (reg0.3.length <= 0) {
              }
              // unbindHost@6885
              reg0.3.array[0].unbindHost();
            }
            if (reg0.5.routes.obj != null) {
            }
          }
          reg0.5.routes.array.remove(reg0.3.array[0]);
        } else {
          true;
        };
      }
      var res = _hx_new();
      if (removed) {
        if (reg0.2 != null) {
          if (reg0.3.length <= 0) {
          }
          // add@20254
          add(res, reg0.3.array[0].shuttle, null);
          if (reg0.3.length <= 0) {
          }
          // append@21683
          append(res, reg0.3.array[0].cargo);
        }
      } else {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Route was not removed. Ownership problem?");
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
        logError("spacecraft", getVersion(), "Route was not removed. Ownership problem?", false, new dynobj@10325(), null, null);
      }
      if (reg0.4 != null) {
        // rebuildReferences@17435
        reg0.4.rebuildReferences();
      }
      if (reg0.5 != null) {
        // rebuildReferences@17435
        reg0.5.rebuildReferences();
      }
      if (reg0.3.length <= 0) {
      }
      // toDebugString@26943
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
      new dynobj@10325()["lineNumber"] = 937;
      new dynobj@10325()["className"] = "st.SpaceRouteHub";
      new dynobj@10325()["methodName"] = "removeRoute";
      trace("Removed " + reg0.3.array[0].toDebugString());
      if (reg0.2 != null) {
        reg0.2(true, res);
      }
    }, null);
  }

  function cancelRoutesForPadRemoval(onDone: ent.b.ShuttlePad, _: Function) {
    // getHubsRelatedToBuilding@17433
    var hubs = reg3.getHubsRelatedToBuilding(removedPad);
    var result = _hx_new();
    // alloc_array@333
    // <none>@334
    while (hubs.length > 0) {
      if (hubs.length <= 0) {
        var s = null;
      }
      s = hubs.array[0];
      0++;
      // push@64
    }
    // closure capture
    <construct0>().0 = removedPad;
    // closure capture
    <construct0>().1 = hubs;
    // closure capture
    <construct0>().2 = result;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41848
    // closure capture
    <construct0>().0 = onDone;
    // closure capture
    <construct0>().1 = result;
    // closure : <none>@41850
    // transactions@5333
    transactions(<none>(alloc_array([missing expr], 0)), (_: other) -> {
      // getRoutesWithBuilding@17432
      var bRoutes = reg0.3.getRoutesWithBuilding(reg0.0, true);
      while (bRoutes.length > 0) {
        if (bRoutes.length <= 0) {
          var route = null;
        }
        route = bRoutes.array[0];
        0++;
        switch (route.state.constructorIndex) {
          case 0:
            if (route.dst.building == reg0.0) {
              // closure : <none>@41849
              // removeRoute@17447
              reg0.3.removeRoute(reg0.0, route.dst.slotIndex, (success: other, items: Bool, _: hl.types.ArrayObj) -> {
                if (reg2 != null) {
                  // append@21683
                  append(success.2, reg2);
                }
              });
            }
          case 2:
            if (route.dst.building == reg0.0) {
              // removeRoute@17447
              reg0.3.removeRoute(reg0.0, route.dst.slotIndex, null);
            }
          case 1:
            if (route.src.building == reg0.0) {
              var returnBuilding = route.dst.building;
            }
            returnBuilding = route.src.building;
            // check@14
            if (ent.b.$ShuttlePad.check(returnBuilding)) {
              var returnPad = returnBuilding;
            }
            returnPad = null;
            if (returnPad != null) {
              if (route.src.building == reg0.0) {
                var returnSlot = route.dst.slotIndex;
              }
              returnSlot = route.src.slotIndex;
              // check@14
              if (ent.$SpaceBase.check(returnPad.parentState)) {
              }
              // cancelRoute@17470
              cancelRoute(null.spaceRoutes, returnPad, returnSlot, true, null);
            }
            if (route.src.building == reg0.0) {
              var removedSlot = route.src.slotIndex;
            }
            removedSlot = route.dst.slotIndex;
            // removeRoute@17447
            reg0.3.removeRoute(reg0.0, removedSlot, null);
        }
      }
      // copy@78
      while (reg0.1.copy().length > 0) {
        if (reg0.1.copy().length <= 0) {
          var hub = null;
        }
        hub = reg0.1.copy().array[0];
        0++;
        // rebuildReferences@17435
        hub.rebuildReferences();
      }
    }, (_: other) -> {
      if (reg0.0 != null) {
        reg0.0(reg0.1);
      }
    });
  }

  function cancelRoutesForOwnershipChange() {
    // alloc_array@333
    // <none>@334
    var states = <none>(alloc_array([missing expr], 0));
    if (this.references == null) {
    }
    while (this.references.array.length > 0) {
      reg11++;
      if (this.references.array.length <= 0) {
        var s = null;
      }
      s = this.references.array.array[0];
      // push@64
    }
    // closure : <none>@41851
    // transactions@5333
    transactions(states, this.<none>, null);
  }

  function debugPrint() {
    // closure : <none>@41852
    var uidToStr = (id: other) -> {
      // hex@16273
      // hex@16273
      // __add__@21
      return hex(id >> 32, 8) + hex(id, 8);
    };
    // closure capture
    <construct0>().0 = uidToStr;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41853
    var hubToStr = (h: other, _: st.SpaceRouteHub) -> {
      // toString@5093
      // __add__@21
      // __add__@21
      // __add__@21
      // get_spaceBase@17425
      // string@388
      // __add__@21
      // __add__@21
      // get_spaceBase@17425
      // __add__@21
      return reg1.toString() + " uid " + h.0(reg1.__uid) + " B " + string(h.1.get_spaceBase()) + " uid " + h.0(h.1.get_spaceBase().__uid);
    };
    // alloc_array@333
    // <none>@334
    var lines = <none>(alloc_array([missing expr], 0));
    // __add__@21
    // push@64
    if (this.references == null) {
    }
    while (this.references.array.length > 0) {
      reg16++;
      if (this.references.array.length <= 0) {
        var ref = null;
      }
      ref = this.references.array.array[0];
      if (ref == null) {
        // push@64
        continue;
      }
      if (ref == this) {
      }
      // __add__@21
      // push@64
      if (ref.routes.array.length > 0) {
        if (ref.routes == null) {
        }
        while (ref.routes.array.length > 0) {
          reg17++;
          if (ref.routes.array.length <= 0) {
            var route = null;
          }
          route = ref.routes.array.array[0];
          // toDebugString@26943
          // __add__@21
          // push@64
        }
      }
      // push@64
    }
    while (lines.length > 0) {
      if (lines.length <= 0) {
        var l = null;
      }
      l = lines.array[0];
      0++;
      new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
      new dynobj@10325()["lineNumber"] = 1126;
      new dynobj@10325()["className"] = "st.SpaceRouteHub";
      new dynobj@10325()["methodName"] = "debugPrint";
      trace(l);
    }
  }

  function getCLID(): Int {
    return st.$SpaceRouteHub.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@17484
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$SpaceRouteHub.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.lastCorpo != null) {
      // markReferences@6775
      this.lastCorpo.markReferences(mark, from);
    }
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
          // markReferences@26954
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.references != null) {
      if (this.references == null) {
      }
      while (this.references.array.length > 0) {
        reg5++;
        if (this.references.array.length <= 0) {
          __val = null;
        }
        __val = this.references.array.array[0];
        if (__val != null) {
          // markReferences@17454
          __val.markReferences(mark, from);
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
    if (this.lastCorpo != null) {
      if (this.lastCorpo.__mark && -2147483648 != 0) {
        // set_lastCorpo@17459
      } else {
        // clearReferences@6776
        this.lastCorpo.clearReferences(mark);
      }
    }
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
          // clearReferences@26955
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.references;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@17455
          __val.clearReferences(mark);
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_routes@17423
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this;
    // <none>@334
    if (<none>(alloc_array([missing expr], 1)) == null) {
    }
    // set_references@17424
    this.needsServerRegularUpdate = true;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@17485
    doUnserialize(__ctx, this);
  }

  function __net_mark_lastCorpo(_: st.Corpo): st.Corpo {
    if (this.lastCorpo != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_lastCorpo(_: st.Corpo): st.Corpo {
    if (this.lastCorpo != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.lastCorpo = v;
    return v;
  }

  function get_networkPropLastCorpo(): Int {
    return 1;
  }

  function __net_mark_routes(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.routes != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 2;
      }
    }
    return v;
  }

  function get_networkPropRoutes(): Int {
    return 2;
  }

  function __net_mark_references(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.references != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 3);
      }
    }
    return v;
  }

  function get_networkPropReferences(): Int {
    return 3;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5046
        this.networkSetBitCond(b);
      case 1:
        // networkSetBit@5031
        this.networkSetBit(1);
      case 2:
        // networkSetBit@5031
        this.networkSetBit(2);
      case 3:
        // networkSetBit@5031
        this.networkSetBit(3);
    }
  }

  function addInactiveShuttle(shuttle: ent.b.ShuttlePad, onResult: st.ItemBase, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17426
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@17478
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
      // closure : <none>@41854
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>)) {
          continue;
        }
        if (b == null) {
        }
        if (b. == null) {
          b. = b;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(b);
        if (shuttle == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41855
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // addInactiveShuttle__impl@17439
    this.addInactiveShuttle__impl(b, shuttle, onResult.array[0]);
  }

  function removeInactiveShuttle(slotIndex: ent.b.ShuttlePad, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17426
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@17478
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
      // closure : <none>@41856
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>)) {
          continue;
        }
        if (pad == null) {
        }
        if (pad. == null) {
          pad. = pad;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(pad);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(slotIndex);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41857
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // removeInactiveShuttle__impl@17440
    this.removeInactiveShuttle__impl(pad, slotIndex, onResult.array[0]);
  }

  function configureInactiveRoute(srcSlot: ent.b.ShuttlePad, dst: Int, ways: ent.Building, exportItem: Int, exportAmount: st.ItemBase, importItem: Int, importAmount: st.ItemBase, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17426
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@17478
        var fieldName = this.networkGetName(3, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 3);
      // closure : <none>@41858
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>)) {
          continue;
        }
        if (src == null) {
        }
        if (src. == null) {
          src. = src;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(src);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(srcSlot);
        if (dst == null) {
        }
        if (dst. == null) {
          dst. = dst;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(dst);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(ways);
        if (exportItem == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(exportAmount);
        if (importItem == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(importAmount);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41859
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // configureInactiveRoute__impl@17443
    configureInactiveRoute__impl(this, src, srcSlot, dst, ways, exportItem, exportAmount, importItem, importAmount, onResult.array[0]);
  }

  function configureActiveRoute(slot: ent.b.ShuttlePad, oneWay: Int, exportItem: Bool, exportAmount: st.ItemBase, importItem: Int, importAmount: st.ItemBase, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17426
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@17478
        var fieldName = this.networkGetName(4, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 4);
      // closure : <none>@41860
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>)) {
          continue;
        }
        if (pad == null) {
        }
        if (pad. == null) {
          pad. = pad;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(pad);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(slot);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(oneWay);
        if (exportItem == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(exportAmount);
        if (importItem == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(importAmount);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41861
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // configureActiveRoute__impl@17444
    configureActiveRoute__impl(this, pad, slot, oneWay, exportItem, exportAmount, importItem, importAmount, onResult.array[0]);
  }

  function cancelRoute(slot: ent.b.ShuttlePad, removeSource: Int, onResult: other, _: Function) {
    removeSource = if (removeSource == null) {
      false;
    } else {
      removeSource;
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17426
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@17478
        var fieldName = this.networkGetName(5, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 5);
      // closure : <none>@41862
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>)) {
          continue;
        }
        if (pad == null) {
        }
        if (pad. == null) {
          pad. = pad;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(pad);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(slot);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(removeSource);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41863
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // cancelRoute__impl@17445
    cancelRoute__impl(this, pad, slot, removeSource, onResult.array[0]);
  }

  function rpcRemoveRoute(slot: ent.Building, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17426
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@17478
        var fieldName = this.networkGetName(6, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 6);
      // closure : <none>@41864
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>)) {
          continue;
        }
        if (b == null) {
        }
        if (b. == null) {
          b. = b;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(b);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(slot);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41865
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // rpcRemoveRoute__impl@17446
    this.rpcRemoveRoute__impl(b, slot, onResult.array[0]);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.lastCorpo == null) {
      } else {
        if (this.lastCorpo. == null) {
          this.lastCorpo. = this.lastCorpo;
        }
      }
      ctx.input(this.lastCorpo);
    }
    if (b1 && 4 != 0) {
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
          // serialize@26952
          this.routes.array.array[0].serialize(ctx);
        }
      }
    }
    if (b1 && 8 != 0) {
      if (this.references == null) {
      }
      if (this.references.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.references.array.length + 1);
        while (this.references.array.length > 0) {
          if (this.references.array.length <= 0) {
          }
          0++;
          if (this.references.array.array[0] == null) {
          }
          if (this.references.array.array[0]. == null) {
            this.references.array.array[0]. = this.references.array.array[0];
          }
          ctx.input(this.references.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // set_lastCorpo@17459
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg15++;
          reg18++;
          ctx.inPos = reg18;
          // get@351
          if (ctx.input.get(ctx.inPos) == 0) {
            var e0 = null;
          }
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@26975
          e0 = doUnserialize(ctx);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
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
              new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
            }
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_routes@17423
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg15++;
          e0 = ctx.usedStructs(st.$SpaceRouteHub, st.$SpaceRouteHub.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_references@17424
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 14;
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_routes@17423
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this;
    // <none>@334
    if (<none>(alloc_array([missing expr], 1)) == null) {
    }
    // set_references@17424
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
        var b = null;
        var shuttle = null;
        var __v = null;
        // getRef@5162
        b = __ctx.getRef(ent.b.$ShuttlePad, ent.b.$ShuttlePad.__clid);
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
            // networkAllow@17426
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        var __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41866
        var onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // addInactiveShuttle__impl@17439
        this.addInactiveShuttle__impl(b, v0, onResult);
      case 2:
        var pad = null;
        var slotIndex = null;
        __v = null;
        // getRef@5162
        pad = __ctx.getRef(ent.b.$ShuttlePad, ent.b.$ShuttlePad.__clid);
        // getInt@5133
        slotIndex = __ctx.getInt();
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
            // networkAllow@17426
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41867
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // removeInactiveShuttle__impl@17440
        this.removeInactiveShuttle__impl(pad, slotIndex, onResult);
      case 3:
        var src = null;
        var srcSlot = null;
        var dst = null;
        var ways = null;
        var exportItem = null;
        var exportAmount = null;
        var importItem = null;
        var importAmount = null;
        __v = null;
        // getRef@5162
        src = __ctx.getRef(ent.b.$ShuttlePad, ent.b.$ShuttlePad.__clid);
        // getInt@5133
        srcSlot = __ctx.getInt();
        // getRef@5162
        dst = __ctx.getRef(ent.$Building, ent.$Building.__clid);
        // getInt@5133
        ways = __ctx.getInt();
        reg36++;
        __ctx.inPos = reg36;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        exportItem = v0;
        // getInt@5133
        exportAmount = __ctx.getInt();
        reg36++;
        __ctx.inPos = reg36;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        importAmount = __ctx.getInt();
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
            // networkAllow@17426
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41868
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // configureInactiveRoute__impl@17443
        configureInactiveRoute__impl(this, src, srcSlot, dst, ways, exportItem, exportAmount, v0, importAmount, onResult);
      case 4:
        pad = null;
        var slot = null;
        var oneWay = null;
        exportItem = null;
        exportAmount = null;
        importItem = null;
        importAmount = null;
        __v = null;
        // getRef@5162
        pad = __ctx.getRef(ent.b.$ShuttlePad, ent.b.$ShuttlePad.__clid);
        // getInt@5133
        slot = __ctx.getInt();
        reg32++;
        __ctx.inPos = reg32;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        oneWay = false;
        reg32++;
        __ctx.inPos = reg32;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        exportItem = v0;
        // getInt@5133
        exportAmount = __ctx.getInt();
        reg32++;
        __ctx.inPos = reg32;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        importAmount = __ctx.getInt();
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
            // networkAllow@17426
          }
        }
        if (!this.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41869
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // configureActiveRoute__impl@17444
        configureActiveRoute__impl(this, pad, slot, oneWay, exportItem, exportAmount, v0, importAmount, onResult);
      case 5:
        pad = null;
        slot = null;
        var removeSource = null;
        __v = null;
        // getRef@5162
        pad = __ctx.getRef(ent.b.$ShuttlePad, ent.b.$ShuttlePad.__clid);
        // getInt@5133
        slot = __ctx.getInt();
        reg29++;
        __ctx.inPos = reg29;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        removeSource = false;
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
            // networkAllow@17426
          }
        }
        if (!this.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41870
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // cancelRoute__impl@17445
        cancelRoute__impl(this, pad, slot, removeSource, onResult);
      case 6:
        b = null;
        slot = null;
        __v = null;
        // getRef@5162
        b = __ctx.getRef(ent.$Building, ent.$Building.__clid);
        // getInt@5133
        slot = __ctx.getInt();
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
            // networkAllow@17426
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41871
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // rpcRemoveRoute__impl@17446
        this.rpcRemoveRoute__impl(b, slot, onResult);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.b.ShuttlePad");
    alloc_array([missing expr], 2)[1] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.b.ShuttlePad");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = PSerializable("ent.b.ShuttlePad");
    alloc_array([missing expr], 8)[1] = [unknown enum variant];
    alloc_array([missing expr], 8)[2] = PSerializable("ent.Building");
    alloc_array([missing expr], 8)[3] = [unknown enum variant];
    alloc_array([missing expr], 8)[4] = PStruct("st.ItemBase");
    alloc_array([missing expr], 8)[5] = [unknown enum variant];
    alloc_array([missing expr], 8)[6] = PStruct("st.ItemBase");
    alloc_array([missing expr], 8)[7] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PSerializable("ent.b.ShuttlePad");
    alloc_array([missing expr], 7)[1] = [unknown enum variant];
    alloc_array([missing expr], 7)[2] = [unknown enum variant];
    alloc_array([missing expr], 7)[3] = PStruct("st.ItemBase");
    alloc_array([missing expr], 7)[4] = [unknown enum variant];
    alloc_array([missing expr], 7)[5] = PStruct("st.ItemBase");
    alloc_array([missing expr], 7)[6] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PSerializable("ent.b.ShuttlePad");
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.Building");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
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
        return "lastCorpo";
        return "routes";
        return "references";
        return "addInactiveShuttle";
        return "removeInactiveShuttle";
        return "configureInactiveRoute";
        return "configureActiveRoute";
        return "cancelRoute";
        return "rpcRemoveRoute";
    }
  }
}

class st.$SpaceRouteHub extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: st.SpaceRouteHub) {
    if (__this.lastCorpo == null) {
    } else {
      if (__this.lastCorpo. == null) {
        __this.lastCorpo. = __this.lastCorpo;
      }
    }
    __ctx.input(__this.lastCorpo);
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
        // serialize@26952
        __this.routes.array.array[0].serialize(__ctx);
      }
    }
    if (__this.references == null) {
    }
    if (__this.references.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.references.array.length + 1);
      while (__this.references.array.length > 0) {
        if (__this.references.array.length <= 0) {
        }
        0++;
        if (__this.references.array.array[0] == null) {
        }
        if (__this.references.array.array[0]. == null) {
          __this.references.array.array[0]. = __this.references.array.array[0];
        }
        __ctx.input(__this.references.array.array[0]);
      }
    }
  }

  dynamic function calcRouteDuration(b2: ent.Building): Float {
    var minDuration = $Const.InterplanetaryLogistics_RouteDuration_Min;
    var c1 = $Const.InterplanetaryLogistics_RouteDuration_C1 * $Const.DISTANCE_TO_NANOPARSEC;
    // get_system@5483
    // get_system@5483
    if (b1.get_system() == b2.get_system()) {
      // rawDistance@5420
      return c1 * b1.rawDistance(b2);
      return minDuration;
    }
    var c2 = $Const.InterplanetaryLogistics_RouteDuration_C2 * $Const.DISTANCE_TO_NANOPARSEC;
    var c3 = $Const.InterplanetaryLogistics_RouteDuration_C3 * $Const.DISTANCE_TO_NANOPARSEC;
    var systemRadius = 1;
    var systemDiameter = 2 * systemRadius;
    // get_system@5483
    // get_system@5483
    // getMinDistanceBetweenSectors@17480
    var minSectorDist = getMinDistanceBetweenSectors(b1.get_system().sector, b2.get_system().sector);
    // get_system@5483
    // get_system@5483
    // rawDistance@5420
    return c1 * systemDiameter + c2 * b1.get_system().rawDistance(b2.get_system()) - systemDiameter - minSectorDist + c3 * minSectorDist;
    return minDuration;
  }

  dynamic function canCorposBeConnected(c2: st.Corpo): Bool {
    if (c1 != null) {
    }
    if (c2 == null) {
      return false;
    }
    if (c1 == c2) {
      return true;
    }
    if (c1.singlePlayer != null) {
      if (c2.singlePlayer != null) {
        return false;
      }
    }
    if (c1.singlePlayer == null) {
      if (c2.singlePlayer == null) {
        return false;
      }
    }
    if (c1.singlePlayer != null) {
    }
    if (c1.singlePlayer.nameRef.corpo != c2) {
    }
    if (c2.singlePlayer != null) {
      if (c2.singlePlayer.nameRef.corpo == c1) {
        return true;
      }
    }
    return false;
  }

  dynamic function canSpaceBasesBeConnected(sb2: ent.SpaceBase): Bool {
    if (sb1 != sb2) {
      if (sb1.abandonedTime <= 0) {
      }
    }
    return false;
    // get_owner@17122
    // get_owner@17122
    // canCorposBeConnected@17482
    return canCorposBeConnected(sb1.get_owner(), sb2.get_owner());
  }

  dynamic function doUnserialize(__this: st.SpaceRouteHub) {
    // set_lastCorpo@17459
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        reg17++;
        __ctx.inPos = reg17;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@26975
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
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
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_routes@17423
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        e0 = __ctx.usedStructs(st.$SpaceRouteHub, st.$SpaceRouteHub.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_references@17424
  }

  dynamic function getMinDistanceBetweenSectors(sector2: st.Sector): Float {
    if (sector1 == sector2) {
      return 0;
    }
    var minSectorDistSq = $Math.POSITIVE_INFINITY;
    if (sector1.systems == null) {
    }
    while (sector1.systems.array.length > 0) {
      reg10++;
      if (sector1.systems.array.length <= 0) {
        var sys1 = null;
      }
      sys1 = sector1.systems.array.array[0];
      if (sector2.systems == null) {
      }
      while (sector2.systems.array.length > 0) {
        reg11++;
        if (sector2.systems.array.length <= 0) {
          var sys2 = null;
        }
        sys2 = sector2.systems.array.array[0];
        // rawDistanceSq@5537
        var ds = sys1.rawDistanceSq(sys2);
        minSectorDistSq = ds;
      }
    }
    // math_sqrt@15808
    var minSectorDist = math_sqrt(minSectorDistSq);
    return minSectorDist;
  }

  dynamic function getFromBuilding(): st.SpaceRouteHub {
    // check@14
    var sp = if (ent.b.$ShuttlePad.check(b)) {
      b;
    } else {
      null;
    };
    if (sp != null) {
      // check@14
      if (ent.$SpaceBase.check(sp.parentState)) {
      }
      return null.spaceRoutes;
    }
    return null;
  }

  dynamic function __constructor__(_: ent.SpaceBase) {
    this.needsServerRegularUpdate = true;
    // __constructor__@5334
    __constructor__(this, parent);
    // getClass@15771
    if (getClass(this) == st.$SpaceRouteHub) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.SpaceRoute extends st.dat.Struct {
  var src: hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459;
  var dst: hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459;
  var startTime: Float;
  var endTime: Float;
  var state: other;
  var shuttle: st.ItemBase;
  var cargo: hl.types.ArrayObj;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.SpaceRoute");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$SpaceRoute.__variants.length <= clid) {
      null;
    } else {
      st.$SpaceRoute.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$SpaceRoute.__variants.length > 0) {
      if (st.$SpaceRoute.__variants.length <= 0) {
        var v = null;
      }
      v = st.$SpaceRoute.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  static function __constructor__(_: st.SpaceRoute) {
    this.state = [unknown enum variant];
    if (this.obj != null) {
    }
    this.cargo = _hx_new();
  }

  static function getCorpoFromBuilding(b: ent.Building): st.Corpo {
    // check@14
    var pad = if (ent.b.$ShuttlePad.check(b)) {
      b;
    } else {
      null;
    };
    if (pad == null) {
      return null;
    }
    // check@14
    if (ent.$SpaceBase.check(pad.parentState)) {
    }
    // get_owner@17122
    var corpo = null.get_owner();
    if (corpo.singlePlayer != null) {
      return corpo.singlePlayer.nameRef.corpo;
    }
    return corpo;
  }

  static function createInactive(b: ent.b.ShuttlePad, slotIndex: Int, shuttle: st.ItemBase): st.SpaceRoute {
    var r = new st.SpaceRoute@5484();
    if (r.obj != null) {
    }
    if (r.dst != null) {
    }
    if (new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(b, null, -1, slotIndex) != null) {
      if (r == null) {
      } else {
        if (r. == null) {
        }
      }
    }
    if (r.obj != null) {
    }
    r.state = [unknown enum variant];
    if (r.obj != null) {
    }
    r.shuttle = shuttle;
    return r;
  }

  static function makeUnusedSlotIndex(i: Int): Int {
    if (0 > i) {
      // thrown@23
      throw thrown("Slot index must be positive")
    }
    return -i - 1;
  }

  static function decodeUnusedSlotIndex(i: Int): Int {
    if (0 <= i) {
      // thrown@23
      throw thrown("Not an unused slot index")
    }
    return -i - 1;
  }

  function canUpdate(): Bool {
    if (this.state != [unknown enum variant]) {
    }
    if (this.dst.building.setup()) {
    }
    return false;
  }

  function isStationTrip(): Bool {
    // check@14
    if (ent.b.$Station.check(this.dst.building)) {
    }
    if (null == null) {
      if (this.src != null) {
        // check@14
        if (ent.b.$Station.check(this.src.building)) {
        }
      }
    }
    if (null == null) {
    }
    return true;
  }

  function getStation(): ent.b.Station {
    // check@14
    var st = if (ent.b.$Station.check(this.dst.building)) {
      this.dst.building;
    } else {
      null;
    };
    if (st != null) {
      return st;
    }
    if (this.src != null) {
      // check@14
      if (ent.b.$Station.check(this.src.building)) {
      }
      st = null;
    }
    return st;
  }

  function hasSpaceBase(occupying: ent.SpaceBase, _: Bool): Bool {
    if (this.src != null) {
      if (occupying) {
      }
      if (0 > this.src.slotIndex) {
        // check@14
        var bb = if (ent.b.$BaseBuilding.check(this.src.building)) {
          this.src.building;
        } else {
          null;
        };
        if (bb != null) {
          // check@14
          if (ent.$SpaceBase.check(bb.parentState)) {
          }
          if (null == sb) {
            return true;
          }
        }
      }
    }
    // check@14
    bb = if (ent.b.$BaseBuilding.check(this.dst.building)) {
      this.dst.building;
    } else {
      null;
    };
    if (bb != null) {
      // check@14
      if (ent.$SpaceBase.check(bb.parentState)) {
      }
    }
    if (null == sb) {
    }
    return false;
  }

  function getOtherSpaceBase(_: ent.SpaceBase): ent.SpaceBase {
    if (this.src != null) {
      // check@14
      var srcBB = if (ent.b.$BaseBuilding.check(this.src.building)) {
        this.src.building;
      } else {
        null;
      };
      if (srcBB != null) {
        // check@14
        if (ent.$SpaceBase.check(srcBB.parentState)) {
        }
        if (null != sb) {
          // check@14
          if (ent.$SpaceBase.check(srcBB.parentState)) {
          }
          return null;
        }
      }
    }
    // check@14
    var dstBB = if (ent.b.$BaseBuilding.check(this.dst.building)) {
      this.dst.building;
    } else {
      null;
    };
    if (dstBB != null) {
      // check@14
      if (ent.$SpaceBase.check(dstBB.parentState)) {
      }
      if (null != sb) {
        // check@14
        if (ent.$SpaceBase.check(dstBB.parentState)) {
        }
        return null;
      }
    }
    return null;
  }

  function getSingleTripTime(): Float {
    return this.endTime - this.startTime;
  }

  function getSingleTripProgressTime(_: Float): Float {
    // getSingleTripTime@26932
    return this.getSingleTripTime();
    return curTime - this.startTime;
  }

  function getSingleTripRemainingTime(_: Float): Float {
    return 0;
    return this.endTime - curTime;
  }

  function getSingleTripProgress(_: Float): Float {
    // getSingleTripTime@26932
    var stt = this.getSingleTripTime();
    return 0;
    return 1;
    return curTime - this.startTime / stt;
  }

  function getRoundTripProgressTime(pad: Float, _: ent.b.ShuttlePad): Float {
    var t = curTime - this.startTime;
    // getSingleTripTime@26932
    var stt = this.getSingleTripTime();
    if (this.dst.building == pad) {
      t = t + stt;
    }
    return 2 * stt;
    return t;
  }

  function getRoundTripRemainingTime(pad: Float, _: ent.b.ShuttlePad): Float {
    // getSingleTripTime@26932
    var rtt = 2 * this.getSingleTripTime();
    // getRoundTripProgressTime@26936
    return rtt - this.getRoundTripProgressTime(curTime, pad);
    return 0;
  }

  function getRoundTripProgress(pad: Float, _: ent.b.ShuttlePad): Float {
    // getRoundTripProgressTime@26936
    var t = this.getRoundTripProgressTime(curTime, pad);
    // getSingleTripTime@26932
    var rtt = 2 * this.getSingleTripTime();
    return 0;
    return 1;
    return t / rtt;
  }

  function swap() {
    var temp = this.src;
    if (this.obj != null) {
    }
    if (this.src != null) {
      // unbindHost@26962
      this.src.unbindHost();
    }
    this.src = this.dst;
    if (this.dst != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@26961
      this.dst.bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    if (this.dst != null) {
      // unbindHost@26962
      this.dst.unbindHost();
    }
    this.dst = temp;
    if (temp != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@26961
      temp.bindHost(this, 0);
    }
  }

  function getShuttleCapacity(): Float {
    return this.shuttle.<field9>("SolidStorage", null, null);
  }

  function getSlotIndexForBuilding(occupiedOnly: ent.Building, _: other): Int {
    occupiedOnly = if (occupiedOnly == null) {
      true;
    } else {
      occupiedOnly;
    };
    if (this.src != null) {
    }
    if (null == b) {
      if (0 > this.src.slotIndex) {
        if (!occupiedOnly) {
          // decodeUnusedSlotIndex@26972
          return decodeUnusedSlotIndex(this.src.slotIndex);
        }
      }
      return this.src.slotIndex;
    }
    if (this.dst.building == b) {
      return this.dst.slotIndex;
    }
    return -1;
  }

  function getDestinationCorpo(): st.Corpo {
    // check@14
    var station = if (ent.b.$Station.check(this.dst.building)) {
      this.dst.building;
    } else {
      null;
    };
    if (station == null) {
      return null;
    }
    if (this.src == null) {
      return null;
    }
    // getCorpoFromBuilding@26974
    return getCorpoFromBuilding(this.src.building);
  }

  function toDebugString(): <none> {
    // closure : <none>@41872
    var uidToStr = (id: other) -> {
      // hex@16273
      // hex@16273
      // __add__@21
      return hex(id >> 32, 8) + hex(id, 8);
    };
    // closure : <none>@41873
    var getRName = uidToStr.<none>;
    // string@388
    // __add__@21
    var s = string(this.state) + " route";
    if (this.src != null) {
      // __add__@21
      // __add__@21
      // __add__@21
      s = s + " from {" + getRName(this.src) + "}";
    }
    // __add__@21
    // __add__@21
    s = s + " to {" + getRName(this.dst);
    // getDestinationCorpo@26942
    var corpo = this.getDestinationCorpo();
    if (corpo != null) {
      // getName@6712
      // __add__@21
      // __add__@21
      s = s + " corpo " + corpo.getName();
    }
    // __add__@21
    s = s + "}";
    return s;
  }

  function set_src(_: hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459): hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459 {
    if (this.obj != null) {
    }
    if (this.src != null) {
      // unbindHost@26962
      this.src.unbindHost();
    }
    this.src = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@26961
      v.bindHost(this, 0);
    }
    return v;
  }

  function set_dst(_: hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459): hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459 {
    if (this.obj != null) {
    }
    if (this.dst != null) {
      // unbindHost@26962
      this.dst.unbindHost();
    }
    this.dst = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@26961
      v.bindHost(this, 0);
    }
    return v;
  }

  function set_startTime(_: Float): Float {
    if (this.obj != null) {
    }
    this.startTime = v;
    return v;
  }

  function set_endTime(_: Float): Float {
    if (this.obj != null) {
    }
    this.endTime = v;
    return v;
  }

  function set_state(_: other): other {
    if (this.obj != null) {
    }
    this.state = v;
    return v;
  }

  function set_shuttle(_: st.ItemBase): st.ItemBase {
    if (this.obj != null) {
    }
    this.shuttle = v;
    return v;
  }

  function set_cargo(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.obj != null) {
    }
    this.cargo = v;
    return v;
  }

  function getCLID(): Int {
    return st.$SpaceRoute.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.SpaceRoute", true);
    // getCLID@26951
    // addByte@5118
    __ctx.addByte(this.getCLID());
    var v = this.src;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.building != null) {
        fbits = fbits || 1;
      }
      if (v.exportItem != null) {
        fbits = fbits || 2;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        if (v.building == null) {
        } else {
          if (v.building. == null) {
            v.building. = v.building;
          }
        }
        __ctx.input(v.building);
      }
      if (fbits && 2 != 0) {
        v = v.exportItem;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
      }
      // addInt@5121
      __ctx.addInt(v.exportLimit);
      // addInt@5121
      __ctx.addInt(v.slotIndex);
    }
    v = this.dst;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      if (v.building != null) {
        fbits = fbits || 1;
      }
      if (v.exportItem != null) {
        fbits = fbits || 2;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        if (v.building == null) {
        } else {
          if (v.building. == null) {
            v.building. = v.building;
          }
        }
        __ctx.input(v.building);
      }
      if (fbits && 2 != 0) {
        v = v.exportItem;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
      }
      // addInt@5121
      __ctx.addInt(v.exportLimit);
      // addInt@5121
      __ctx.addInt(v.slotIndex);
    }
    // addFloat@5124
    __ctx.addFloat(this.startTime);
    // addFloat@5124
    __ctx.addFloat(this.endTime);
    // set@533
    __ctx.usedEnums.set("st.RouteState", true);
    // doSerialize@36243
    doSerialize(__ctx, this.state);
    v = this.shuttle;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
    if (this.cargo == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.cargo.length + 1);
      while (this.cargo.length > 0) {
        if (this.cargo.length <= 0) {
        }
        0++;
        if (this.cargo.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@7176
        this.cargo.array[0].serialize(__ctx);
      }
    }
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "building", opt: false, type: PSerializable("ent.Building")};
    alloc_array([missing expr], 4)[1] = {name: "exportItem", opt: false, type: PStruct("st.ItemBase")};
    alloc_array([missing expr], 4)[2] = {name: "exportLimit", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[3] = {name: "slotIndex", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "building", opt: false, type: PSerializable("ent.Building")};
    alloc_array([missing expr], 4)[1] = {name: "exportItem", opt: false, type: PStruct("st.ItemBase")};
    alloc_array([missing expr], 4)[2] = {name: "exportLimit", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[3] = {name: "slotIndex", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.src != null) {
      if (this.src.building != null) {
        this.src.building.__bits1(mark, from);
      }
      if (this.src.exportItem != null) {
        this.src.exportItem.<field19>(mark, from);
      }
    }
    if (this.dst != null) {
      if (this.dst.building != null) {
        this.dst.building.__bits1(mark, from);
      }
      if (this.dst.exportItem != null) {
        this.dst.exportItem.<field19>(mark, from);
      }
    }
    if (this.state != null) {
      // doMarkReferences@36246
      doMarkReferences(this.state, mark, from);
    }
    if (this.shuttle != null) {
      this.shuttle.<field19>(mark, from);
    }
    if (this.cargo != null) {
      var __val = new haxe.iterators.ArrayIterator@8845(this.cargo);
      while (__val.hasNext()) {
        __val = __val.next();
        if (__val != null) {
          // markReferences@7178
          __val.markReferences(mark, from);
        }
      }
    }
  }

  function clearReferences(_: Int) {
    var __obj = this.src;
    if (__obj != null) {
      if (__obj.building != null) {
        if (__obj.building.__mark && -2147483648 != 0) {
          if (__obj.obj != null) {
          }
          __obj.building = null;
        } else {
          __obj.building.__bits2(mark);
        }
      }
      if (__obj.exportItem != null) {
        __obj.exportItem.<field20>(mark);
      }
    }
    __obj = this.dst;
    if (__obj != null) {
      if (__obj.building != null) {
        if (__obj.building.__mark && -2147483648 != 0) {
          if (__obj.obj != null) {
          }
          __obj.building = null;
        } else {
          __obj.building.__bits2(mark);
        }
      }
      if (__obj.exportItem != null) {
        __obj.exportItem.<field20>(mark);
      }
    }
    // doClearReferences@36247
    var _e = doClearReferences(this.state, mark);
    if (_e != this.state) {
      if (this.obj != null) {
      }
      this.state = _e;
    }
    if (this.shuttle != null) {
      this.shuttle.<field20>(mark);
    }
    var __arr = this.cargo;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          var __val = null;
        }
        __val = __arr.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          // clearReferences@7179
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    if (this.obj != null) {
    }
    this.state = [unknown enum variant];
  }

  function unserialize(_: hxbit.Serializer) {
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      if (this.src != null) {
        // unbindHost@26962
        this.src.unbindHost();
      }
      this.src = null;
      if (null != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@26961
        null.bindHost(this, 0);
      }
    } else {
      fbits--;
      var exportItem_ = null;
      var building_ = null;
      if (fbits && 1 != 0) {
        building_ = __ctx.usedStructs(ent.$Building, ent.$Building.__clid);
      }
      if (fbits && 2 != 0) {
        reg5++;
        __ctx.inPos = reg5;
        // get@351
        var v1 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        exportItem_ = v1;
      }
      // getInt@5133
      var exportLimit_ = __ctx.getInt();
      // getInt@5133
      var slotIndex_ = __ctx.getInt();
      if (this.obj != null) {
      }
      if (this.src != null) {
      }
      this.src = new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(building_, exportItem_, exportLimit_, slotIndex_);
      if (new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(building_, exportItem_, exportLimit_, slotIndex_) != null) {
        if (this. == null) {
        }
      }
    }
    // getInt@5133
    fbits = __ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      if (this.dst != null) {
        // unbindHost@26962
        this.dst.unbindHost();
      }
      this.dst = null;
      if (null != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@26961
        null.bindHost(this, 0);
      }
    } else {
      fbits--;
      exportItem_ = null;
      building_ = null;
      if (fbits && 1 != 0) {
        building_ = __ctx.usedStructs(ent.$Building, ent.$Building.__clid);
      }
      if (fbits && 2 != 0) {
        reg5++;
        __ctx.inPos = reg5;
        // get@351
        v1 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        exportItem_ = v1;
      }
      // getInt@5133
      exportLimit_ = __ctx.getInt();
      // getInt@5133
      slotIndex_ = __ctx.getInt();
      if (this.obj != null) {
      }
      if (this.dst != null) {
      }
      this.dst = new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(building_, exportItem_, exportLimit_, slotIndex_);
      if (new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(building_, exportItem_, exportLimit_, slotIndex_) != null) {
        if (this. == null) {
        }
      }
    }
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    if (this.obj != null) {
    }
    this.startTime = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    if (this.obj != null) {
    }
    this.endTime = __ctx.input.getFloat(__ctx.inPos);
    // doUnserialize@36244
    var __e = doUnserialize(__ctx);
    if (this.obj != null) {
    }
    this.state = __e;
    reg4++;
    __ctx.inPos = reg4;
    // get@351
    var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
      null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@6700
      doUnserialize(__ctx);
    };
    if (this.obj != null) {
    }
    this.shuttle = v0;
    // getInt@5133
    if (__ctx.getInt() == 0) {
      v0 = null;
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      v0 = <none>(alloc_array([missing expr], 0));
      while (__ctx.getInt() > 0) {
        reg19++;
        reg27++;
        __ctx.inPos = reg27;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e1 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@7183
        e1 = doUnserialize(__ctx);
        if (v0.length <= 0) {
          // __expand@84
          v0.__expand(0);
        }
        v0.array[0] = e1;
      }
    }
    if (this.obj != null) {
    }
    this.cargo = v0;
  }
}

static function <none>(_: other) {
  if (reg0.1.routes == null) {
  }
  while (reg0.1.routes.array.length > 0) {
    reg7++;
    if (reg0.1.routes.array.length <= 0) {
      var r = null;
    }
    r = reg0.1.routes.array.array[0];
    // tryUpdateRoute@17431
  }
}

static function <none>(_: other) {
  if (reg0.3.storage == null) {
  } else {
    if (reg0.3.storage. == null) {
      reg0.3.storage. = reg0.3.storage;
    }
  }
  // contains@27573
  if (!contains(reg0.3.storage, reg0.1, null)) {
    reg0.2(false);
    return;
  }
  // findFreeSlot@17438
  var slotIndex = reg0.4.findFreeSlot(reg0.0);
  if (slotIndex == -1) {
    reg0.2(false);
    return;
  }
  // consume@7145
  reg0.3.storage.consume(reg0.1, 1);
  // createInactive@26971
  var route = createInactive(reg0.0, slotIndex, reg0.1);
  if (route != null) {
    if (reg0.4.routes == null) {
    } else {
      if (reg0.4.routes. == null) {
        reg0.4.routes. = reg0.4.routes;
      }
    }
    // bindHost@6884
    route.bindHost(reg0.4.routes, 0);
  }
  // push@64
  if (reg0.4.routes.obj != null) {
  }
  // toDebugString@26943
  // __add__@21
  new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
  new dynobj@10325()["lineNumber"] = 466;
  new dynobj@10325()["className"] = "st.SpaceRouteHub";
  new dynobj@10325()["methodName"] = "addInactiveShuttle__impl";
  trace("Added " + route.toDebugString());
  reg0.2(true);
}

static function <none>(_: other) {
  // getRouteFromSlot@17434
  var route = reg0.4.getRouteFromSlot(reg0.0, reg0.1);
  if (route != null) {
  }
  if (route.state != [unknown enum variant]) {
    reg0.2(false);
    return;
  }
  // remove@74
  if (reg0.4.routes.array.remove(route)) {
    if (route != null) {
      // unbindHost@6885
      route.unbindHost();
    }
    if (reg0.4.routes.obj != null) {
    }
  }
  if (!reg0.4.routes.array.remove(route)) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Can't remove inactive route, not owned");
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
    logError("spacecraft", getVersion(), "Can't remove inactive route, not owned", false, new dynobj@10325(), null, null);
    reg0.2(false);
    return;
  }
  // store@7144
  reg0.3.storage.store(route.shuttle, 1);
  if (reg0.3.storage == null) {
  } else {
    if (reg0.3.storage. == null) {
      reg0.3.storage. = reg0.3.storage;
    }
  }
  // storeAll@22109
  // toDebugString@26943
  // __add__@21
  new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
  new dynobj@10325()["lineNumber"] = 491;
  new dynobj@10325()["className"] = "st.SpaceRouteHub";
  new dynobj@10325()["methodName"] = "removeInactiveShuttle__impl";
  trace("Removed " + route.toDebugString());
  reg0.2(true);
}

static function <none>(_: other) {
  // getRouteFromSlot@17434
  var route = reg0.12.getRouteFromSlot(reg0.0, reg0.1);
  if (route != null) {
  }
  if (route.state != [unknown enum variant]) {
    reg0.8(false);
    return;
  }
  if (reg0.9 != null) {
    // check@14
    if (ent.$SpaceBase.check(reg0.9.parentState)) {
    }
    if (null != null) {
    }
  }
  if (null != null) {
  }
  if (null) {
  }
  if (false) {
    reg0.8(false);
    return;
  }
  // get_system@5483
  // get_system@5483
  if (reg0.0.get_system() != reg0.2.get_system()) {
    var maxDistanceNP = route.shuttle.<field9>("ShuttleRange", null, null);
    // get_system@5483
    // get_system@5483
    // rawDistance@5420
    var d = $Const.DISTANCE_TO_NANOPARSEC * reg0.0.get_system().rawDistance(reg0.2.get_system());
    reg0.8(false);
    return;
  }
  var dstSlot = 0;
  if (reg0.9 != null) {
    // findFreeSlot@17438
    dstSlot = reg0.10.findFreeSlot(reg0.9);
    if (dstSlot == -1) {
      reg0.8(false);
      return;
    }
  } else {
    // check@14
    var st = if (ent.b.$Station.check(reg0.2)) {
      reg0.2;
    } else {
      null;
    };
    if (st == null) {
      // getName@5656
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Invalid destination " + st.getName());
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
      logError("spacecraft", getVersion(), "Invalid destination " + st.getName(), false, new dynobj@10325(), null, null);
      reg0.8(false);
      return;
    }
    // getCorpoFromBuilding@26974
    var corpo = getCorpoFromBuilding(reg0.0);
    if (corpo == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "No corpo found for destination station");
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
      logError("spacecraft", getVersion(), "No corpo found for destination station", false, new dynobj@10325(), null, null);
      reg0.8(false);
      return;
    }
    // getStorage@6714
    var cs = corpo.getStorage(st);
    if (cs == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "No corpo storage at destination");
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
      logError("spacecraft", getVersion(), "No corpo storage at destination", false, new dynobj@10325(), null, null);
      reg0.8(false);
      return;
    }
    // set_lastCorpo@17459
  }
  if (route.obj != null) {
  }
  if (route.dst != null) {
  }
  if (new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(reg0.0, reg0.4, reg0.5, reg0.1) != null) {
    if (route == null) {
    } else {
      if (route. == null) {
      }
    }
  }
  if (route.obj != null) {
  }
  if (route.src != null) {
  }
  if (new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(reg0.2, reg0.6, reg0.7, dstSlot) != null) {
    if (route == null) {
    } else {
      if (route. == null) {
      }
    }
  }
  if (reg0.10 != null) {
    // contains@73
    if (!reg0.10.references.array.contains(reg0.12)) {
      // push@64
      if (reg0.10.references.obj != null) {
      }
    }
    // contains@73
    if (!reg0.12.references.array.contains(reg0.10)) {
      // push@64
      if (reg0.12.references.obj != null) {
      }
    }
  }
  if (route.obj != null) {
  }
  route.state = [unknown enum variant];
  // tryUpdateRoute@17431
  var ur = reg0.12.tryUpdateRoute(route, reg0.11);
  if (ur != [unknown enum variant]) {
    // string@388
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Failed to update route with new destination: " + string(ur));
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
    logError("spacecraft", getVersion(), "Failed to update route with new destination: " + string(ur), false, new dynobj@10325(), null, null);
  }
  if (reg0.3 == 1) {
    // cancelRoute@17470
    cancelRoute(reg0.10, reg0.9, dstSlot, null, null);
  } else {
    if (reg0.3 == 2) {
      if (route.obj != null) {
      }
      route.state = [unknown enum variant];
    }
    // toDebugString@26943
    // __add__@21
    new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
    new dynobj@10325()["lineNumber"] = 690;
    new dynobj@10325()["className"] = "st.SpaceRouteHub";
    new dynobj@10325()["methodName"] = "configureInactiveRoute__impl";
    trace("Configured " + route.toDebugString());
  }
  reg0.8(true);
}

static function <none>(_: other) {
  // getRouteFromSlot@17434
  if (reg0.8.length <= 0) {
    // __expand@84
    reg0.8.__expand(0);
  }
  reg0.8.array[0] = reg0.10.getRouteFromSlot(reg0.0, reg0.1);
  if (reg0.8.length <= 0) {
  }
  if (reg0.8.array[0] != null) {
    if (reg0.8.length <= 0) {
    }
  }
  if (reg0.8.array[0].state != [unknown enum variant]) {
    if (reg0.8.length <= 0) {
    }
    if (reg0.8.array[0].state != [unknown enum variant]) {
      reg0.7(false);
      return;
    }
  }
  if (reg0.8.length <= 0) {
  }
  var src = if (reg0.8.array[0].dst.building == reg0.0) {
    if (reg0.8.length <= 0) {
    }
    reg0.8.array[0].dst;
  } else {
    if (reg0.8.length <= 0) {
    }
    reg0.8.array[0].src;
  };
  if (reg0.8.length <= 0) {
  }
  var dst = if (reg0.8.array[0].dst.building == reg0.0) {
    if (reg0.8.length <= 0) {
    }
    reg0.8.array[0].src;
  } else {
    if (reg0.8.length <= 0) {
    }
    reg0.8.array[0].dst;
  };
  if (src.obj != null) {
  }
  src.exportItem = reg0.3;
  if (reg0.3 == null) {
  }
  if (src.exportLimit != reg0.4) {
    if (src.obj != null) {
    }
  }
  src.exportLimit = reg0.4;
  if (dst.obj != null) {
  }
  dst.exportItem = reg0.5;
  if (reg0.5 == null) {
  }
  if (dst.exportLimit != reg0.6) {
    if (dst.obj != null) {
    }
  }
  dst.exportLimit = reg0.6;
  if (reg0.2) {
    if (reg0.8.length <= 0) {
    }
    // check@14
    var dstPad = if (ent.b.$ShuttlePad.check(reg0.8.array[0].dst.building)) {
      reg0.8.array[0].dst.building;
    } else {
      null;
    };
    if (dstPad == null) {
      reg0.7(false);
      return;
    }
    if (reg0.8.length <= 0) {
    }
    // cancelRoute@17470
    cancelRoute(reg0.9, dstPad, reg0.8.array[0].dst.slotIndex, null, null);
  } else {
    if (reg0.8.length <= 0) {
    }
    // toDebugString@26943
    // __add__@21
    new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
    new dynobj@10325()["lineNumber"] = 762;
    new dynobj@10325()["className"] = "st.SpaceRouteHub";
    new dynobj@10325()["methodName"] = "configureActiveRoute__impl";
    trace("Configured " + reg0.8.array[0].toDebugString());
  }
  reg0.7(true);
}

static function <none>(_: other) {
  // getRouteFromSlot@17434
  if (reg0.4.length <= 0) {
    // __expand@84
    reg0.4.__expand(0);
  }
  reg0.4.array[0] = reg0.7.getRouteFromSlot(reg0.0, reg0.1);
  if (reg0.4.length <= 0) {
  }
  if (reg0.4.array[0] != null) {
    if (reg0.4.length <= 0) {
    }
  }
  if (reg0.4.array[0].state != [unknown enum variant]) {
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.array[0].state != [unknown enum variant]) {
      reg0.3(false);
      return;
    }
  }
  if (reg0.6.length <= 0) {
  }
  // check@14
  if (ent.$SpaceBase.check(reg0.0.parentState)) {
  }
  if (reg0.6.array[0] != null.spaceRoutes) {
    if (reg0.4.length <= 0) {
    }
    // swap@26939
    reg0.4.array[0].swap();
    var temp = if (reg0.6.length <= 0) {
      null;
    } else {
      reg0.6.array[0];
    };
    if (reg0.5.length <= 0) {
    }
    if (reg0.6.length <= 0) {
      // __expand@84
      reg0.6.__expand(0);
    }
    reg0.6.array[0] = reg0.5.array[0];
    if (reg0.5.length <= 0) {
      // __expand@84
      reg0.5.__expand(0);
    }
    reg0.5.array[0] = temp;
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    var now = get_value(st.$State.CURRENT_MODE).0.state.time;
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.array[0].obj != null) {
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.length <= 0) {
      }
    }
    if (reg0.4.length <= 0) {
    }
    reg0.4.array[0].endTime = now + now - reg0.4.array[0].startTime;
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.array[0].obj != null) {
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.length <= 0) {
      }
    }
    if (reg0.4.length <= 0) {
    }
    reg0.4.array[0].startTime = now;
  }
  if (reg0.5.length <= 0) {
  }
  if (reg0.5.array[0] != null) {
    if (reg0.5.length <= 0) {
    }
    if (reg0.4.length <= 0) {
    }
    // ownsRoute@17441
    if (reg0.5.array[0].ownsRoute(reg0.4.array[0])) {
      if (reg0.5.length <= 0) {
      }
      if (reg0.4.length <= 0) {
      }
      // remove@74
      if (reg0.5.array[0].routes.array.remove(reg0.4.array[0])) {
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.array[0] != null) {
          if (reg0.4.length <= 0) {
          }
          // unbindHost@6885
          reg0.4.array[0].unbindHost();
        }
        if (reg0.5.array[0].routes.obj != null) {
        }
      }
      if (reg0.6.length <= 0) {
      }
      if (reg0.4.length <= 0) {
      }
      // ownsRoute@17441
      if (reg0.6.array[0].ownsRoute(reg0.4.array[0])) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Double ownership");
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
        logError("spacecraft", getVersion(), "Double ownership", false, new dynobj@10325(), null, null);
      } else {
        if (reg0.6.length <= 0) {
        }
        if (reg0.4.length <= 0) {
        }
        if (reg0.4.array[0] != null) {
          if (reg0.4.length <= 0) {
          }
          if (reg0.6.array[0].routes == null) {
          } else {
            if (reg0.6.array[0].routes. == null) {
              reg0.6.array[0].routes. = reg0.6.array[0].routes;
            }
          }
          // bindHost@6884
          reg0.4.array[0].bindHost(reg0.6.array[0].routes, 0);
        }
        if (reg0.4.length <= 0) {
        }
        // push@64
        if (reg0.6.array[0].routes.obj != null) {
        }
      }
    }
  }
  if (reg0.2) {
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.array[0].obj != null) {
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.length <= 0) {
      }
    }
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.array[0].src != null) {
      if (reg0.4.length <= 0) {
      }
      // unbindHost@26962
      reg0.4.array[0].src.unbindHost();
    }
    if (reg0.4.length <= 0) {
    }
    reg0.4.array[0].src = null;
    if (null != null) {
      if (reg0.4.length <= 0) {
      }
      if (reg0.4.array[0] == null) {
      } else {
        if (reg0.4.array[0]. == null) {
          reg0.4.array[0]. = reg0.4.array[0];
        }
      }
      // bindHost@26961
      null.bindHost(reg0.4.array[0], 0);
    }
  } else {
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.length <= 0) {
    }
    // makeUnusedSlotIndex@26973
    if (reg0.4.array[0].src.slotIndex != makeUnusedSlotIndex(reg0.4.array[0].src.slotIndex)) {
      if (reg0.4.array[0].src.obj != null) {
      }
    }
    reg0.4.array[0].src.slotIndex = makeUnusedSlotIndex(reg0.4.array[0].src.slotIndex);
  }
  if (reg0.4.length <= 0) {
  }
  if (reg0.4.array[0].dst.obj != null) {
  }
  reg0.4.array[0].dst.exportItem = null;
  if (reg0.4.length <= 0) {
  }
  if (reg0.4.array[0].obj != null) {
    if (reg0.4.length <= 0) {
    }
    if (reg0.4.length <= 0) {
    }
  }
  if (reg0.4.length <= 0) {
  }
  reg0.4.array[0].state = [unknown enum variant];
  if (reg0.4.length <= 0) {
  }
  // toDebugString@26943
  // __add__@21
  new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
  new dynobj@10325()["lineNumber"] = 864;
  new dynobj@10325()["className"] = "st.SpaceRouteHub";
  new dynobj@10325()["methodName"] = "cancelRoute__impl";
  trace("Cancelled " + reg0.4.array[0].toDebugString());
  reg0.3(true);
}

static function <none>(_: other) {
  // getRouteFromSlot@17434
  if (reg0.3.length <= 0) {
    // __expand@84
    reg0.3.__expand(0);
  }
  reg0.3.array[0] = reg0.6.getRouteFromSlot(reg0.0, reg0.1);
  if (reg0.3.length <= 0) {
  }
  if (reg0.3.array[0] == null) {
    new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
    new dynobj@10325()["lineNumber"] = 907;
    new dynobj@10325()["className"] = "st.SpaceRouteHub";
    new dynobj@10325()["methodName"] = "removeRoute";
    trace("Can't remove route, no longer found within transaction");
    if (reg0.2 != null) {
      reg0.2(false, null);
    }
    return;
  }
  var removed = false;
  if (reg0.4 != null) {
    removed = if (!removed) {
      if (reg0.3.length <= 0) {
      }
      // remove@74
      if (reg0.4.routes.array.remove(reg0.3.array[0])) {
        if (reg0.3.length <= 0) {
        }
        if (reg0.3.array[0] != null) {
          if (reg0.3.length <= 0) {
          }
          // unbindHost@6885
          reg0.3.array[0].unbindHost();
        }
        if (reg0.4.routes.obj != null) {
        }
      }
      reg0.4.routes.array.remove(reg0.3.array[0]);
    } else {
      true;
    };
  }
  if (reg0.5 != null) {
    removed = if (!removed) {
      if (reg0.3.length <= 0) {
      }
      // remove@74
      if (reg0.5.routes.array.remove(reg0.3.array[0])) {
        if (reg0.3.length <= 0) {
        }
        if (reg0.3.array[0] != null) {
          if (reg0.3.length <= 0) {
          }
          // unbindHost@6885
          reg0.3.array[0].unbindHost();
        }
        if (reg0.5.routes.obj != null) {
        }
      }
      reg0.5.routes.array.remove(reg0.3.array[0]);
    } else {
      true;
    };
  }
  var res = _hx_new();
  if (removed) {
    if (reg0.2 != null) {
      if (reg0.3.length <= 0) {
      }
      // add@20254
      add(res, reg0.3.array[0].shuttle, null);
      if (reg0.3.length <= 0) {
      }
      // append@21683
      append(res, reg0.3.array[0].cargo);
    }
  } else {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Route was not removed. Ownership problem?");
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
    logError("spacecraft", getVersion(), "Route was not removed. Ownership problem?", false, new dynobj@10325(), null, null);
  }
  if (reg0.4 != null) {
    // rebuildReferences@17435
    reg0.4.rebuildReferences();
  }
  if (reg0.5 != null) {
    // rebuildReferences@17435
    reg0.5.rebuildReferences();
  }
  if (reg0.3.length <= 0) {
  }
  // toDebugString@26943
  // __add__@21
  new dynobj@10325()["fileName"] = "src/st/SpaceRouteHub.hx";
  new dynobj@10325()["lineNumber"] = 937;
  new dynobj@10325()["className"] = "st.SpaceRouteHub";
  new dynobj@10325()["methodName"] = "removeRoute";
  trace("Removed " + reg0.3.array[0].toDebugString());
  if (reg0.2 != null) {
    reg0.2(true, res);
  }
}

static function <none>(success: other, items: Bool, _: hl.types.ArrayObj) {
  if (reg2 != null) {
    // append@21683
    append(success.2, reg2);
  }
}

static function <none>(_: other) {
  // getRoutesWithBuilding@17432
  var bRoutes = reg0.3.getRoutesWithBuilding(reg0.0, true);
  while (bRoutes.length > 0) {
    if (bRoutes.length <= 0) {
      var route = null;
    }
    route = bRoutes.array[0];
    0++;
    switch (route.state.constructorIndex) {
      case 0:
        if (route.dst.building == reg0.0) {
          // closure : <none>@41849
          // removeRoute@17447
          reg0.3.removeRoute(reg0.0, route.dst.slotIndex, (success: other, items: Bool, _: hl.types.ArrayObj) -> {
            if (reg2 != null) {
              // append@21683
              append(success.2, reg2);
            }
          });
        }
      case 2:
        if (route.dst.building == reg0.0) {
          // removeRoute@17447
          reg0.3.removeRoute(reg0.0, route.dst.slotIndex, null);
        }
      case 1:
        if (route.src.building == reg0.0) {
          var returnBuilding = route.dst.building;
        }
        returnBuilding = route.src.building;
        // check@14
        if (ent.b.$ShuttlePad.check(returnBuilding)) {
          var returnPad = returnBuilding;
        }
        returnPad = null;
        if (returnPad != null) {
          if (route.src.building == reg0.0) {
            var returnSlot = route.dst.slotIndex;
          }
          returnSlot = route.src.slotIndex;
          // check@14
          if (ent.$SpaceBase.check(returnPad.parentState)) {
          }
          // cancelRoute@17470
          cancelRoute(null.spaceRoutes, returnPad, returnSlot, true, null);
        }
        if (route.src.building == reg0.0) {
          var removedSlot = route.src.slotIndex;
        }
        removedSlot = route.dst.slotIndex;
        // removeRoute@17447
        reg0.3.removeRoute(reg0.0, removedSlot, null);
    }
  }
  // copy@78
  while (reg0.1.copy().length > 0) {
    if (reg0.1.copy().length <= 0) {
      var hub = null;
    }
    hub = reg0.1.copy().array[0];
    0++;
    // rebuildReferences@17435
    hub.rebuildReferences();
  }
}

static function <none>(_: other) {
  if (reg0.0 != null) {
    reg0.0(reg0.1);
  }
}

static function <none>(_: st.SpaceRouteHub) {
  if (reg0.references == null) {
  }
  while (reg0.references.array.length > 0) {
    reg8++;
    if (reg0.references.array.length <= 0) {
      var ref = null;
    }
    ref = reg0.references.array.array[0];
    if (ref.routes == null) {
    }
    while (ref.routes.array.length > 0) {
      reg9++;
      if (ref.routes.array.length <= 0) {
        var r = null;
      }
      r = ref.routes.array.array[0];
      // get_spaceBase@17425
      // hasSpaceBase@26930
      if (!r.hasSpaceBase(reg0.get_spaceBase(), true)) {
        continue;
      }
      switch (r.state.constructorIndex) {
        case 0:
        case 1:
          // getStation@26929
          var station = r.getStation();
          if (station != null) {
            continue;
          }
          // get_spaceBase@17425
          // getOtherSpaceBase@26931
          var otherSB = r.getOtherSpaceBase(reg0.get_spaceBase());
          if (otherSB != null) {
            // get_spaceBase@17425
            // canSpaceBasesBeConnected@17483
            if (!canSpaceBasesBeConnected(reg0.get_spaceBase(), otherSB)) {
              if (r.src == null) {
                var srcPad = null;
              }
              // check@14
              if (ent.b.$ShuttlePad.check(r.src.building)) {
                srcPad = r.src.building;
              }
              srcPad = null;
              // check@14
              if (ent.b.$ShuttlePad.check(r.dst.building)) {
                var dstPad = r.dst.building;
              }
              dstPad = null;
              if (srcPad != null) {
                // check@14
                if (ent.$SpaceBase.check(srcPad.parentState)) {
                }
              }
              if (null == otherSB) {
                if (0 <= r.src.slotIndex) {
                  var useSrc = true;
                }
              }
              useSrc = false;
              if (useSrc) {
                var returnPad = srcPad;
              }
              returnPad = dstPad;
              if (useSrc) {
                var returnSlot = r.src.slotIndex;
              }
              returnSlot = r.dst.slotIndex;
              // check@14
              if (ent.$SpaceBase.check(returnPad.parentState)) {
              }
              // cancelRoute@17470
              cancelRoute(null.spaceRoutes, returnPad, returnSlot, true, null);
            }
          }
      }
    }
  }
  // copy@22559
  if (copy(reg0.references) == null) {
  }
  while (copy(reg0.references).array.length > 0) {
    reg8++;
    if (copy(reg0.references).array.length <= 0) {
      var hub = null;
    }
    hub = copy(reg0.references).array.array[0];
    // rebuildReferences@17435
    hub.rebuildReferences();
  }
}

static function <none>(id: other): <none> {
  // hex@16273
  // hex@16273
  // __add__@21
  return hex(id >> 32, 8) + hex(id, 8);
}

static function <none>(h: other, _: st.SpaceRouteHub): <none> {
  // toString@5093
  // __add__@21
  // __add__@21
  // __add__@21
  // get_spaceBase@17425
  // string@388
  // __add__@21
  // __add__@21
  // get_spaceBase@17425
  // __add__@21
  return reg1.toString() + " uid " + h.0(reg1.__uid) + " B " + string(h.1.get_spaceBase()) + " uid " + h.0(h.1.get_spaceBase().__uid);
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(id: other): <none> {
  // hex@16273
  // hex@16273
  // __add__@21
  return hex(id >> 32, 8) + hex(id, 8);
}

static function <none>(r: Function, _: other): <none> {
  // check@14
  var sp = if (ent.b.$ShuttlePad.check(reg1.building)) {
    reg1.building;
  } else {
    null;
  };
  if (sp != null) {
    // check@14
    if (ent.$SpaceBase.check(sp.parentState)) {
    }
    // getName@17154
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    return null.getName() + ":" + sp.padName + " uid " + r(sp.__uid) + " slot " + reg1.slotIndex;
  }
  if (reg1.building == null) {
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    return "<null building> " + " slot " + reg1.slotIndex;
  }
  // __add__@21
  // __add__@21
  return reg1.building.<field86>() + " uid " + r(reg1.building.__uid);
}

