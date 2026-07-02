// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.service.MissionManager extends st.GameService {
  var apiCache: haxe.ds.Int64Map;
  var currentTargets: hl.types.ArrayObj;
  var currentNpcTargets: haxe.ds.StringMap;
  var prevNpcTargets: haxe.ds.StringMap;
  var cachedActiveSteps: haxe.ds.IntMap;
  var pendingChecks: haxe.ds.IntMap;
  var tempPinned: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(_: st.service.MissionManager) {
    // alloc_array@333
    // <none>@334
    this.tempPinned = <none>(alloc_array([missing expr], 0));
    this.pendingChecks = new haxe.ds.IntMap@344();
    this.cachedActiveSteps = new haxe.ds.IntMap@344();
    this.apiCache = new haxe.ds.Int64Map@156();
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$MissionManager) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.service.MissionManager) {}

  function resolveMission(uid: st.Player, _: Int): st.dat.MissionInfo {
    // resolveMissionId@11401
    return p.progress.resolveMissionId(uid);
  }

  function getMissionCtx(_: st.dat.MissionInfo): logic.script.MissionContext {
    // get@595
    var ctx = this.apiCache.get(m.guid);
    if (ctx != null) {
      return ctx;
    }
    ctx = new logic.script.MissionContext@32204();
    // set@594
    this.apiCache.set(m.guid, ctx);
    return ctx;
  }

  function resolveTarget(step: st.dat.MissionInfo, _: other): ent.SpaceObject {
    var t = step.target;
    var sp = m.spaceCache;
    if (t != null) {
      if (t.hide) {
        return null;
      }
      if (t.instance != null) {
        if (sp == null) {
          return null;
        }
        // get@532
        var obj = sp.map.get(t.instance);
        // isOfType@387
        if (isOfType(obj, ent.$Planet)) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // getInstance@12669
          var i = get_value(st.$State.CURRENT_MODE).0.world.getInstance(t.instance, true);
          if (i != null) {
            obj = i;
          }
        }
        return obj;
      }
      if (t.planet != null) {
        if (sp == null) {
          return null;
        }
        // get@532
        return sp.map.get(t.planet);
      }
      if (t.system != null) {
        if (sp == null) {
          return null;
        }
        // get@532
        return sp.map.get(t.system);
      }
      if (t.object != null) {
        if (sp == null) {
          return null;
        }
        // get@532
        return sp.map.get(t.object);
      }
    }
    // getTarget@12923
    return m.getTarget(step.group);
  }

  function initMissionTargets(world: st.dat.MissionInfo, error: logic.gen.WorldLoader, _: other) {
    error = if (error == null) {
      true;
    } else {
      error;
    };
    // get_inf@12920
    var inf = m.get_inf().values;
    var target = null;
    if (inf.targetObj != null) {
      // getSpaceObject@12668
      target = world.getSpaceObject(inf.targetObj, !error);
    } else {
      if (inf.target != null) {
        // getPlanet@12667
        target = world.getPlanet(inf.target, !error);
      }
    }
    if (inf.system != null) {
      // getSystem@12666
      if (m.obj != null) {
      }
      m.system = world.getSystem(inf.system, !error);
      if (target == null) {
        target = m.system;
      }
    }
    if (m.obj != null) {
    }
    m.target = target;
    // get_inf@12920
    while (m.get_inf().steps.length > 0) {
      reg20++;
      if (m.get_inf().steps.length <= 0) {
        var s = null;
      }
      s = m.get_inf().steps.array[0];
      var t = s.target;
      if (t == null) {
        continue;
      }
      if (t.planet != null) {
        // getPlanet@12667
        if (m.spaceCache == null) {
          if (new haxe.ds.StringMap@137() == null) {
          }
          if (new haxe.ds.StringMap@137() == null) {
          }
          if (new haxe.ds.StringMap@137(). == null) {
          }
          if (m.obj != null) {
          }
          if (m.spaceCache != null) {
            // unbindHost@6885
            m.spaceCache.unbindHost();
          }
          m.spaceCache = new hxbit.MapData@937(new haxe.ds.StringMap@137());
          if (new hxbit.MapData@937(new haxe.ds.StringMap@137()) != null) {
            if (m == null) {
            }
            if (m. == null) {
              m. = m;
            }
            // bindHost@6884
            new hxbit.MapData@937(new haxe.ds.StringMap@137()).bindHost(m, 0);
          }
        }
        if (world.getPlanet(t.planet, true) == null) {
          if (error) {
            // string@388
            // __add__@21
            // __add__@21
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Could not resolve mission target " + string(m.guid) + "#" + string(t.planet))
          }
        }
        if (m.spaceCache.obj != null) {
        }
        // set@533
        m.spaceCache.map.set(t.planet, world.getPlanet(t.planet, true));
      }
      if (t.system != null) {
        // getSystem@12666
        if (m.spaceCache == null) {
          if (new haxe.ds.StringMap@137() == null) {
          }
          if (new haxe.ds.StringMap@137() == null) {
          }
          if (new haxe.ds.StringMap@137(). == null) {
          }
          if (m.obj != null) {
          }
          if (m.spaceCache != null) {
            // unbindHost@6885
            m.spaceCache.unbindHost();
          }
          m.spaceCache = new hxbit.MapData@937(new haxe.ds.StringMap@137());
          if (new hxbit.MapData@937(new haxe.ds.StringMap@137()) != null) {
            if (m == null) {
            }
            if (m. == null) {
              m. = m;
            }
            // bindHost@6884
            new hxbit.MapData@937(new haxe.ds.StringMap@137()).bindHost(m, 0);
          }
        }
        if (world.getSystem(t.system, true) == null) {
          if (error) {
            // string@388
            // __add__@21
            // __add__@21
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Could not resolve mission target " + string(m.guid) + "#" + string(t.system))
          }
        }
        if (m.spaceCache.obj != null) {
        }
        // set@533
        m.spaceCache.map.set(t.system, world.getSystem(t.system, true));
      }
      if (t.instance != null) {
        // getInstance@12669
        if (world.getInstance(t.instance, true) != null) {
        }
        // getInstancePlanet@12670
        if (m.spaceCache == null) {
          if (new haxe.ds.StringMap@137() == null) {
          }
          if (new haxe.ds.StringMap@137() == null) {
          }
          if (new haxe.ds.StringMap@137(). == null) {
          }
          if (m.obj != null) {
          }
          if (m.spaceCache != null) {
            // unbindHost@6885
            m.spaceCache.unbindHost();
          }
          m.spaceCache = new hxbit.MapData@937(new haxe.ds.StringMap@137());
          if (new hxbit.MapData@937(new haxe.ds.StringMap@137()) != null) {
            if (m == null) {
            }
            if (m. == null) {
              m. = m;
            }
            // bindHost@6884
            new hxbit.MapData@937(new haxe.ds.StringMap@137()).bindHost(m, 0);
          }
        }
        if (world.getInstancePlanet(t.instance, true) == null) {
          if (error) {
            // string@388
            // __add__@21
            // __add__@21
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Could not resolve mission target " + string(m.guid) + "#" + string(t.instance))
          }
        }
        if (m.spaceCache.obj != null) {
        }
        // set@533
        m.spaceCache.map.set(t.instance, world.getInstancePlanet(t.instance, true));
      }
      if (t.object != null) {
        // getSpaceObject@12668
        if (m.spaceCache == null) {
          if (new haxe.ds.StringMap@137() == null) {
          }
          if (new haxe.ds.StringMap@137() == null) {
          }
          if (new haxe.ds.StringMap@137(). == null) {
          }
          if (m.obj != null) {
          }
          if (m.spaceCache != null) {
            // unbindHost@6885
            m.spaceCache.unbindHost();
          }
          m.spaceCache = new hxbit.MapData@937(new haxe.ds.StringMap@137());
          if (new hxbit.MapData@937(new haxe.ds.StringMap@137()) != null) {
            if (m == null) {
            }
            if (m. == null) {
              m. = m;
            }
            // bindHost@6884
            new hxbit.MapData@937(new haxe.ds.StringMap@137()).bindHost(m, 0);
          }
        }
        if (world.getSpaceObject(t.object, true) == null) {
          if (error) {
            // string@388
            // __add__@21
            // __add__@21
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Could not resolve mission target " + string(m.guid) + "#" + string(t.object))
          }
        }
        if (m.spaceCache.obj != null) {
        }
        // set@533
        m.spaceCache.map.set(t.object, world.getSpaceObject(t.object, true));
      }
    }
  }

  function init() {
    // init@5065
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // getCurrentTargets@12883
    }
  }

  function getActiveSteps(p: st.dat.MissionInfo, _: st.Player): other {
    // get@2580
    var steps = this.cachedActiveSteps.get(m.uid);
    if (steps != null) {
      return steps;
    }
    var errors = null;
    // getMissionCtx@12877
    var ctx = this.getMissionCtx(m);
    // setMission@37457
    ctx.setMission(m, p);
    // get_inf@12920
    var inf = m.get_inf();
    // alloc_bytes@14396
    // allocI32@53
    var groups = allocI32(alloc_bytes(0), 0);
    while (inf.steps.length > 0) {
      var i = 0;
      i++;
      var sid = inf.steps.length - 1 - i;
      if (inf.steps.length <= sid) {
        var s = null;
      }
      s = inf.steps.array[sid];
      var gid = s.group;
      while (groups.length <= gid) {
        // push@302
      }
      if (groups.length <= gid) {
      }
      if (0 <= groups.bytes[gid << 2]) {
        continue;
      }
      if (s.props.end != null) {
        // hasEvent@12924
        if (m.hasEvent(s.props.end)) {
          continue;
        }
      }
      if (s.cond != "") {
        if (s.cond != null) {
          ctx.stepIndex = sid;
          try {
            // evalString@9779
            var cond = ctx.evalString(s.cond);
          }
          // caught@2493
          // isOfType@387
          if (isOfType(caught(ctx.evalString(s.cond)).__exceptionMessage(), hscript.$Error)) {
            var e = caught(ctx.evalString(s.cond)).__exceptionMessage();
            // toString@18032
            if (errors == null) {
              // alloc_array@333
              // <none>@334
              errors = <none>(alloc_array([missing expr], 0));
            }
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // string@388
            // __add__@21
            // push@64
            cond = true;
          }
          // isOfType@387
          if (isOfType(caught(ctx.evalString(s.cond)).__exceptionMessage(), $String)) {
            e = caught(ctx.evalString(s.cond)).__exceptionMessage();
            if (errors == null) {
              // alloc_array@333
              // <none>@334
              errors = <none>(alloc_array([missing expr], 0));
            }
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // string@388
            // __add__@21
            // push@64
            cond = true;
          }
          throw ctx.evalString(s.cond)
          ctx.stepIndex = -1;
          if (!cond) {
            continue;
          }
        }
      }
      if (s.props.intercom != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        }
        // thrown@23
        throw thrown("Can't access game on server")
        // get_inf@12920
        if (this.stateFlags && 2 == 0) {
        }
        // playIntercom@13745
      }
      if (false) {
        while (this.tempPinned.length > 0) {
          if (this.tempPinned.length <= 0) {
            var t = null;
          }
          t = this.tempPinned.array[0];
          0++;
          if (t.mid == m.uid) {
            // remove@74
            break;
          }
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        }
        // thrown@23
        throw thrown("Can't access game on server")
        // push@64
      }
      if (groups.length <= gid) {
        // __expand@332
        groups.__expand(gid);
      }
      groups.bytes[gid << 2] = sid;
    }
    steps = {errors: errors, groups: groups};
    // set@2579
    this.cachedActiveSteps.set(m.uid, steps);
    // check@12882
    this.check(ctx, m);
    return steps;
  }

  function check(m: logic.script.MissionContext, _: st.dat.MissionInfo) {
    var api = ctx.api;
    api.needServerCheck = false;
    api.currentStatus = new haxe.ds.EnumValueMap@2251();
    // alloc_array@333
    // <none>@334
    // alloc@626
    // dispatchEvent@37460
    if (api.needServerCheck) {
      // exists@2581
      if (!this.pendingChecks.exists(m.uid)) {
        // set@2579
        this.pendingChecks.set(m.uid, true);
        // closure capture
        <construct0>().0 = m;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@41933
        // checkEvent@12905
        this.checkEvent(m.uid, api.currentStatus, (b: other, _: Bool) -> {
          // remove@2582
        });
      }
    }
    api.currentStatus = null;
  }

  function getCurrentTargets(): hl.types.ArrayObj {
    if (this.currentTargets != null) {
      return this.currentTargets;
    }
    // alloc_array@333
    // <none>@334
    var missions = <none>(alloc_array([missing expr], 0));
    this.currentNpcTargets = new haxe.ds.StringMap@137();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // getMissions@6966
    while (get_value(st.$State.CURRENT_MODE).0.me.getMissions(null).length > 0) {
      if (get_value(st.$State.CURRENT_MODE).0.me.getMissions(null).length <= 0) {
        var m = null;
      }
      m = get_value(st.$State.CURRENT_MODE).0.me.getMissions(null).array[0];
      0++;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      }
      // thrown@23
      throw thrown("Can't access game on server")
      // getActiveSteps@12881
      var groups = this.getActiveSteps(m, get_value(st.$State.CURRENT_MODE).0.me).groups;
      while (groups.length > 0) {
        var gid = 0;
        gid++;
        if (groups.length <= gid) {
          var sid = 0;
        }
        sid = groups.bytes[gid << 2];
        if (0 > sid) {
          continue;
        }
        // get_inf@12920
        if (m.get_inf().steps.length <= sid) {
          var step = null;
        }
        step = m.get_inf().steps.array[sid];
        if (step.props.ignoreTarget) {
          continue;
        }
        // resolveTarget@12878
        var target = this.resolveTarget(m, step);
        if (target != null) {
          // push@64
        }
        if (step.props.npc != null) {
          // set@533
          this.currentNpcTargets.set(step.props.npc, true);
        }
      }
    }
    this.currentTargets = missions;
    if (this.prevNpcTargets != null) {
      // toString@540
      // toString@540
      if (this.currentNpcTargets.toString() != this.prevNpcTargets.toString()) {
        // syncNpcs@12884
        this.syncNpcs();
      }
    }
    this.prevNpcTargets = this.currentNpcTargets;
    return missions;
  }

  function syncNpcs() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    switch (get_value(st.$State.CURRENT_MODE).0.me.persona.location.constructorIndex) {
      default:
        var b = null;
      case 1:
        var st = get_value(st.$State.CURRENT_MODE).0.me.persona.location.0;
        var room = get_value(st.$State.CURRENT_MODE).0.me.persona.location.1;
        if (room && 63 != 63) {
        }
        if (room && 63 == 61) {
        } else {
          if (st.soInf.props != null) {
            if (st.soInf.props.floors.length <= room && 63) {
            }
          }
          if (null != null) {
            // get_instance@781
          }
          if (null != null) {
          }
          if (null.props.flags && 1 << 0 != 0) {
          }
        }
        if (false) {
        } else {
          if (reg14.floors.array.length <= room && 63) {
          }
        }
        b = reg14.floors.array.array[room && 63];
      case 3:
        var i = get_value(st.$State.CURRENT_MODE).0.me.persona.location.0;
        b = i;
    }
    if (b == null) {
      return;
    }
    if (b.elements == null) {
    }
    while (b.elements.array.length > 0) {
      reg7++;
      if (b.elements.array.length <= 0) {
        var e = null;
      }
      e = b.elements.array.array[0];
      // isOfType@387
      if (isOfType(e, ent.$Npc)) {
        e.<field105>();
      }
    }
  }

  function hasNpcTarget(_: <none>): Bool {
    // getCurrentTargets@12883
    // exists@534
    return this.currentNpcTargets.exists(id);
  }

  function clientRegularUpdate(_: Float) {
    // clearCache@12887
    this.clearCache();
    // getCurrentTargets@12883
  }

  function clearCache() {
    this.currentTargets = null;
    this.cachedActiveSteps = new haxe.ds.IntMap@344();
  }

  function missionResourceUnlock__impl(resId: ent.Planet, _: Int) {
    // getPlayer@5073
    var p = this.getPlayer();
    if (p.currentShip != null) {
    }
    if (planet != p.persona.planet) {
      return;
    }
    if (planet.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (planet.res.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + planet.res.resources.count)
    }
    if (planet.res.resources.staticChunks.array.length <= reg15 >> 7) {
    }
    if (0 <= reg15 && 127) {
    }
    if (128 <= reg15 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (planet.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg15) {
    }
    if (planet.res.resources.count <= reg15) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg15 + "; count: " + planet.res.resources.count)
    }
    if (planet.res.resources.dynamicChunks.array.length <= reg16 >> 7) {
    }
    if (0 <= reg16 && 127) {
    }
    if (128 <= reg16 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var inf = if (planet.res.resourceInfs.length <= planet.res.resources.staticChunks.array.array[reg15 >> 7].data[reg15 && 127].guidIndex) {
      null;
    } else {
      planet.res.resourceInfs.array[planet.res.resources.staticChunks.array.array[reg15 >> 7].data[reg15 && 127].guidIndex];
    };
    var mid = inf.props.detectMission;
    if (mid != null) {
      // hasCompletedMission@11403
      if (!p.progress.hasCompletedMission(mid)) {
        // hasOngoingMission@11402
      }
    }
    if (p.progress.hasOngoingMission(mid)) {
      return;
    }
    // startMission@11399
  }

  function checkEvent__impl(status: Int, _: haxe.ds.EnumValueMap): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // resolveMission@12876
    var m = this.resolveMission(p, uid);
    if (m == null) {
      return false;
    }
    // getMissionCtx@12877
    var ctx = this.getMissionCtx(m);
    if (ctx == null) {
      return false;
    }
    // setMission@37457
    ctx.setMission(m, p);
    ctx.api.currentStatus = status;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // dispatchEvent@37460
    ctx.api.currentStatus = null;
    // resolveMission@12876
    if (this.resolveMission(p, uid) == null) {
    }
    return false;
  }

  function adminAddMission__impl(_: <none>): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    // startMission@11399
    return true;
  }

  function adminCancelMission__impl(_: Int): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var p = this.getPlayer();
    // resolveMission@12876
    var m = this.resolveMission(p, uid);
    if (m == null) {
      return false;
    }
    // cancelMission@11393
    p.progress.cancelMission(m);
    return true;
  }

  function adminRemoveMission__impl(_: <none>) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var player = this.getPlayer();
    // fromKind@1972
    // indexOf@110
    var index = player.progress.completedMissions.array.indexOf(fromKind(kind), null);
    if (0 <= index) {
      if (player.progress.completedMissions.obj != null) {
      }
      // splice@104
      if (player.progress.completedMissionsFlags.obj != null) {
      }
      // splice@308
    }
  }

  function adminCompleteAllMissions__impl() {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var p = this.getPlayer();
    while (true) {
      if (p.progress.staticMissions.array.length <= 0) {
        var m = null;
      }
      m = p.progress.staticMissions.array.array[0];
      if (m == null) {
        break;
      }
      // get_inf@12920
      while (m.get_inf().steps.length > 0) {
        reg9++;
        if (m.get_inf().steps.length <= 0) {
          var s = null;
        }
        s = m.get_inf().steps.array[0];
        if (s.props.end != null) {
          // questEvent@11394
          p.progress.questEvent(m, s.props.end, true);
        }
      }
      p.progress.disableNotify = true;
      // completeMission@11395
      p.progress.disableNotify = false;
    }
  }

  function adminCompleteMission__impl(success: Int, _: other): Bool {
    success = if (success == null) {
      true;
    } else {
      success;
    };
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var p = this.getPlayer();
    // resolveMission@12876
    var m = this.resolveMission(p, uid);
    if (m == null) {
      return false;
    }
    // get_inf@12920
    while (m.get_inf().steps.length > 0) {
      reg12++;
      if (m.get_inf().steps.length <= 0) {
        var s = null;
      }
      s = m.get_inf().steps.array[0];
      if (s.props.end != null) {
        // questEvent@11394
        p.progress.questEvent(m, s.props.end, true);
      }
    }
    // completeMission@11395
    return true;
  }

  function adminEventMission__impl(ev: Int, _: <none>): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var p = this.getPlayer();
    // resolveMission@12876
    var m = this.resolveMission(p, uid);
    if (m == null) {
      return false;
    }
    // eventMission@12897
    return this.eventMission(p, m, ev);
  }

  function createMission(k: st.Player, auto: <none>, _: other): st.dat.MissionInfo {
    var m = new st.dat.MissionInfo@3486(k);
    // getTime@418
    var uid = now().getTime() / 100 % 1073741823;
    while (this.resolveMission(p, uid) != null) {
      // resolveMission@12876
      uid = uid - 10;
    }
    if (m.obj != null) {
    }
    m.uid = uid;
    if (auto) {
      if (m.flags.value && 1 << [unknown enum variant].constructorIndex == 0) {
        if (m.flags.obj != null) {
        }
        m.flags.value = m.flags.value || 1 << [unknown enum variant].constructorIndex;
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // initMissionTargets@12879
    this.initMissionTargets(m, get_value(st.$State.CURRENT_MODE).0.world, null);
    if (m != null) {
      if (p.progress.staticMissions == null) {
      } else {
        if (p.progress.staticMissions. == null) {
          p.progress.staticMissions. = p.progress.staticMissions;
        }
      }
      // bindHost@6884
      m.bindHost(p.progress.staticMissions, 0);
    }
    // push@64
    if (p.progress.staticMissions.obj != null) {
    }
    // getMissionCtx@12877
    var ctx = this.getMissionCtx(m);
    // setMission@37457
    ctx.setMission(m, p);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // dispatchEvent@37460
    return m;
  }

  function eventMission(m: st.Player, ev: st.dat.MissionInfo, _: <none>): Bool {
    // getMissionCtx@12877
    var ctx = this.getMissionCtx(m);
    // setMission@37457
    ctx.setMission(m, p);
    if (ctx.events && 4096 != 0) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = ev;
      // <none>@334
      // alloc@626
      // dispatchEvent@37460
    }
    var set = if (!ctx.dispatchEvent([unknown enum variant], alloc(<none>(alloc_array([missing expr], 1)), true))) {
      false;
    } else {
      true;
    };
    if (set) {
      // questEvent@11394
      p.progress.questEvent(m, ev, true);
      if (m.completed) {
        // indexOf@110
        var index = p.progress.completedMissions.array.indexOf(m.guid, null);
        if (0 <= index) {
          if (p.progress.completedMissionsFlags.array.length <= index) {
            // __expand@332
            p.progress.completedMissionsFlags.array.__expand(index);
          }
          p.progress.completedMissionsFlags.array.bytes[index << 2] = m.eventsFlags;
          if (p.progress.completedMissionsFlags.obj != null) {
          }
        }
      }
    }
    return set;
  }

  function onPlayerEvent(ev: st.Player, _: other) {
    // closure capture
    <construct0>().0 = p;
    // closure capture
    <construct0>().1 = ev;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41934
    var handleMission = (m: other, _: st.dat.MissionInfo) -> {
      // getMissionCtx@12877
      var ctx = m.2.getMissionCtx(reg1);
      switch (m.1.constructorIndex) {
        default:
          return;
          var it = m.1.0;
          var count = m.1.1;
          var p = m.1.2;
          var rid = m.1.3;
          if (p == null) {
          } else {
            if (p.res.resources == null) {
              // thrown@23
              throw thrown("Accessing null PlanetResources")
            }
            if (0 <= rid) {
            }
            if (p.res.resources.count <= rid) {
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Accessing resource out of bounds " + rid + "; count: " + p.res.resources.count)
            }
            if (p.res.resources.staticChunks.array.length <= reg18 >> 7) {
            }
            if (0 <= reg18 && 127) {
            }
            if (128 <= reg18 && 127) {
              // thrown@23
              throw thrown("OOB")
            }
            if (p.res.resources == null) {
              // thrown@23
              throw thrown("Accessing null PlanetResources")
            }
            if (0 <= reg18) {
            }
            if (p.res.resources.count <= reg18) {
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Accessing resource out of bounds " + reg18 + "; count: " + p.res.resources.count)
            }
            if (p.res.resources.dynamicChunks.array.length <= reg19 >> 7) {
            }
            if (0 <= reg19 && 127) {
            }
            if (128 <= reg19 && 127) {
              // thrown@23
              throw thrown("OOB")
            }
            if (p.res.resourceInfs.length <= p.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].guidIndex) {
            }
          }
          ctx.gatherRes = p.res.resourceInfs.array[p.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].guidIndex].id;
          var event = [unknown enum variant];
          // alloc_array@333
          // getKind@6667
          alloc_array([missing expr], 2)[0] = it.getKind();
          alloc_array([missing expr], 2)[1] = count;
          // <none>@334
          // alloc@626
          var args = alloc(<none>(alloc_array([missing expr], 2)), true);
        case 2:
          it = m.1.0;
          count = m.1.1;
          event = [unknown enum variant];
          // alloc_array@333
          // getKind@6667
          alloc_array([missing expr], 2)[0] = it.getKind();
          alloc_array([missing expr], 2)[1] = count;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 2)), true);
        case 4:
          it = m.1.0;
          var level = m.1.1;
          event = [unknown enum variant];
          // alloc_array@333
          // getKind@6667
          alloc_array([missing expr], 2)[0] = it.getKind();
          alloc_array([missing expr], 2)[1] = level;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 2)), true);
        case 5:
          var planet = m.1.0;
          var resId = m.1.1;
          event = [unknown enum variant];
          if (planet.res.resources == null) {
            // thrown@23
            throw thrown("Accessing null PlanetResources")
          }
          if (0 <= resId) {
          }
          if (planet.res.resources.count <= resId) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Accessing resource out of bounds " + resId + "; count: " + planet.res.resources.count)
          }
          if (planet.res.resources.staticChunks.array.length <= reg18 >> 7) {
          }
          if (0 <= reg18 && 127) {
          }
          if (128 <= reg18 && 127) {
            // thrown@23
            throw thrown("OOB")
          }
          if (planet.res.resources == null) {
            // thrown@23
            throw thrown("Accessing null PlanetResources")
          }
          if (0 <= reg18) {
          }
          if (planet.res.resources.count <= reg18) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Accessing resource out of bounds " + reg18 + "; count: " + planet.res.resources.count)
          }
          if (planet.res.resources.dynamicChunks.array.length <= reg19 >> 7) {
          }
          if (0 <= reg19 && 127) {
          }
          if (128 <= reg19 && 127) {
            // thrown@23
            throw thrown("OOB")
          }
          // alloc_array@333
          if (planet.res.resourceInfs.length <= planet.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].guidIndex) {
          }
          alloc_array([missing expr], 1)[0] = planet.res.resourceInfs.array[planet.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].guidIndex].id;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 8:
          var from = m.1.0;
          var to = m.1.1;
          event = [unknown enum variant];
          // alloc_array@333
          // wrap@9777
          alloc_array([missing expr], 2)[0] = ctx.wrap(logic.script.$SystemApi, from);
          // wrap@9777
          alloc_array([missing expr], 2)[1] = ctx.wrap(logic.script.$SystemApi, to);
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 2)), true);
        case 10:
          p = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          // wrap@9777
          alloc_array([missing expr], 1)[0] = ctx.wrap(logic.script.$PlanetApi, p);
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 11:
          var m2 = m.1.0;
          var success = m.1.1;
          if (m2 == reg1) {
            event = [unknown enum variant];
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = success;
            // <none>@334
            // alloc@626
            args = alloc(<none>(alloc_array([missing expr], 1)), true);
          } else {
            return;
          }
        case 12:
          p = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = p;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 14:
          var s = m.1.0;
          var pr = m.1.1;
          event = [unknown enum variant];
          // wrap@9777
          var w = ctx.wrap(logic.script.$ShipApi, s);
          w.editProps = pr;
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = w;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 16:
          s = m.1.0;
          event = [unknown enum variant];
          // wrap@9777
          w = ctx.wrap(logic.script.$ShipApi, s);
          w.editProps = new dynobj@10325();
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = w;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 17:
          it = m.1.0;
          count = m.1.1;
          event = [unknown enum variant];
          // alloc_array@333
          // getKind@6667
          alloc_array([missing expr], 2)[0] = it.getKind();
          alloc_array([missing expr], 2)[1] = count;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 2)), true);
        case 18:
          it = m.1.0;
          count = m.1.1;
          event = [unknown enum variant];
          // alloc_array@333
          // getKind@6667
          alloc_array([missing expr], 2)[0] = it.getKind();
          alloc_array([missing expr], 2)[1] = count;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 2)), true);
        case 21:
          var prev = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 0)), true);
        case 22:
          var iid = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = iid;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 23:
          var cid = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          // get@532
          alloc_array([missing expr], 1)[0] = $Data.contract.byId.get(cid);
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 24:
          var b = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = b.inf.id;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 25:
          var a = m.1.0;
          var value = m.1.1;
          event = [unknown enum variant];
          // alloc_array@333
          alloc_array([missing expr], 2)[0] = a;
          alloc_array([missing expr], 2)[1] = value;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 2)), true);
        case 26:
          var plant = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = plant;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 27:
          plant = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = plant;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
        case 28:
          var sp = m.1.0;
          event = [unknown enum variant];
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = sp;
          // <none>@334
          // alloc@626
          args = alloc(<none>(alloc_array([missing expr], 1)), true);
      }
      // setMission@37457
      ctx.setMission(reg1, m.0);
      // dispatchEvent@37460
    };
    if (p.progress.staticMissions == null) {
    }
    while (p.progress.staticMissions.array.length > 0) {
      reg11++;
      if (p.progress.staticMissions.array.length <= 0) {
        var m = null;
      }
      m = p.progress.staticMissions.array.array[0];
      handleMission(m);
    }
    switch (ev.constructorIndex) {
      case 19:
        var pl = ev.0;
        if (pl.instances != null) {
          if (pl.instances == null) {
          }
          while (pl.instances.array.length > 0) {
            reg11++;
            if (pl.instances.array.length <= 0) {
              var i = 0;
            }
            i = pl.instances.array.bytes[0 << 3];
            // get@809
            var inf = get(i);
            if (inf.props.autoMission != null) {
              // isMissionLocked@11392
              if (!p.progress.isMissionLocked(inf.props.autoMission)) {
                // startMission@11399
              }
            }
          }
        }
      case 20:
        pl = ev.0;
        if (pl.instances != null) {
          if (pl.instances == null) {
          }
          while (pl.instances.array.length > 0) {
            reg11++;
            if (pl.instances.array.length <= 0) {
              i = 0;
            }
            i = pl.instances.array.bytes[0 << 3];
            // get@809
            inf = get(i);
            if (inf.props.autoMission != null) {
              // fromKind@1972
              // resolveMission@11400
              m = p.progress.resolveMission(fromKind(inf.props.autoMission));
              if (m != null) {
                if (m.flags.value && 1 != 0) {
                  // cancelMission@11393
                  p.progress.cancelMission(m);
                }
              }
            }
          }
        }
    }
  }

  function formatCounter(current: st.dat.MissionInfo, max: Int, text: Int, _: <none>): <none> {
    if (m.completed) {
      // itos@24
      // __alloc__@16
      if (text == null) {
      } else {
        // __add__@21
      }
      // __add__@21
      return max + " " + text;
    }
    var tag = if (reg7 > current) {
      "bad";
    } else {
      "good";
    };
    if (text == null) {
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      return "<" + tag + ">" + current + "/" + reg7 + "</" + tag + ">";
    }
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    return "<" + tag + ">" + reg7 + "/" + reg7 + " " + text + "</" + tag + ">";
  }

  function formatText(text: st.dat.MissionInfo, step: <none>, _: other): <none> {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = step;
    // <none>@334
    step = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = m;
    // closure capture
    <construct0>().1 = step;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41935
    // map@615
    return new EReg@256("::([A-Za-z0-9_\.\-]+)(\[[0-9]+\])?::", "g").map(text, (r: other, _: EReg) -> {
      // matched@608
      var key = reg1.matched(1);
      // matched@608
      var index = reg1.matched(2);
      index = if (index == null) {
        null;
      } else {
        // substr@8
        // parseInt@389
        parseInt(index.substr(1, index.length - 2));
      };
      // alloc_array@333
      // <none>@334
      var params = <none>(alloc_array([missing expr], 0));
      // indexOf@5
      if (key.indexOf(".", null) > 0) {
        // split@7
        params = key.split(".");
        // shift@66
        key = params.shift();
      }
      if (key != null) {
        if (key.length == 5) {
          // string_compare@2484
        }
      }
      if (string_compare(key.bytes, "count", key.length) != 0) {
        if (key != null) {
          if (key.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "count2", key.length) != 0) {
        if (key != null) {
          if (key.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "inventory", key.length) != 0) {
        if (key != null) {
          if (key.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "item", key.length) != 0) {
        if (key != null) {
          if (key.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "item2", key.length) != 0) {
        if (key != null) {
          if (key.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "key", key.length) != 0) {
        if (key != null) {
          if (key.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "npc", key.length) != 0) {
        if (key != null) {
          if (key.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "permit", key.length) != 0) {
        if (key != null) {
          if (key.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "player", key.length) != 0) {
        if (key != null) {
          if (key.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "poi", key.length) != 0) {
        if (key != null) {
          if (key.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "qty", key.length) != 0) {
        if (key != null) {
          if (key.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "qty2", key.length) != 0) {
        if (key != null) {
          if (key.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "resource", key.length) != 0) {
        if (key != null) {
          if (key.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "target", key.length) != 0) {
        if (key != null) {
          if (key.length == 10) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "target-raw", key.length) != 0) {
        if (key != null) {
          if (key.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "target-sector", key.length) != 0) {
        if (key != null) {
          if (key.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(key.bytes, "vars", key.length) != 0) {
        // field@15987
        if (field(r.0.vars, key) != null) {
          if (index != null) {
          }
        }
        if (field(r.0.vars, key).array(index) == null) {
          // __add__@21
          // __add__@21
          return "??" + key + "??";
        }
        // string@388
        return string(field(r.0.vars, key).array(index));
        // get_inf@12920
        // formatCounter@12899
        return formatCounter(r.2, r.0, r.0.current, r.0.get_inf().values.count, null);
        // get_inf@12920
        // formatCounter@12899
        return formatCounter(r.2, r.0, r.0.current2, r.0.get_inf().values.count2, null);
        if (params.length <= 0) {
        }
        var it = if (params.array[0] == "item") {
          // get_inf@12920
          // get_item@1996
          get_item(r.0.get_inf().values);
        } else {
          if (params.length <= 0) {
          }
          // resolve@551
          $Data.item.resolve(params.array[0], true, null);
        };
        if (it == null) {
          // get@532
          it = $Data.item.byId.get("Unknown");
        }
        it = if (it.id == null) {
          null;
        } else {
          // getCache@17608
          getCache(it.id);
        };
        var count = if (params.length == 2) {
          if (params.length <= 1) {
          }
          if (params.array[1] == "count") {
            // get_inf@12920
            r.0.get_inf().values.count;
          } else {
            if (params.length <= 1) {
            }
            // parseInt@389
            parseInt(params.array[1]);
          };
        } else {
          1;
        };
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // consumableCount@7141
        var current = get_value(st.$State.CURRENT_MODE).0.me.storage.consumableCount(it);
        // formatItem@20770
        // formatCounter@12899
        return formatCounter(r.2, r.0, current, count, formatItem(it));
        var iid = if (params.length > 0) {
          if (params.length <= 0) {
          }
          // resolve@551
          if ($Data.item.resolve(params.array[0], true, null) != null) {
            $Data.item.resolve(params.array[0], true, null).id;
          } else {
            null;
          };
        } else {
          null;
        };
        if (iid != null) {
          if (iid == null) {
          } else {
            // getCache@17608
          }
        } else {
          // get_inf@12920
          if (r.0.get_inf().values.item == null) {
          } else {
            // getCache@17608
          }
        }
        if (getCache(r.0.get_inf().values.item) != null) {
        } else {
          // toItem@22681
          if (toItem("Unknown") == null) {
          } else {
            // getCache@17608
          }
        }
        // formatItem@20770
        return formatItem(getCache(toItem("Unknown")));
        // get_inf@12920
        if (r.0.get_inf().values.item2 == null) {
        } else {
          // getCache@17608
        }
        // formatItem@20770
        return formatItem(getCache(r.0.get_inf().values.item2));
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (params.length <= 0) {
        }
        // getKeyCode@4949
        return get_value(st.$State.CURRENT_MODE).0.getKeyCode(null, params.array[0]);
        // shift@66
        var npcId = params.shift();
        if (npcId == null) {
          if (r.1.length <= 0) {
          }
          if (r.1.array[0] == null) {
            // get_inf@12920
            if (r.0.get_inf().steps.length <= 0) {
            }
            if (r.1.length <= 0) {
              // __expand@84
              r.1.__expand(0);
            }
            r.1.array[0] = r.0.get_inf().steps.array[0];
          }
          if (r.1.length <= 0) {
          }
          npcId = r.1.array[0].props.npc;
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // get@532
        var npc = get_value(st.$State.CURRENT_MODE).0.allNpcs.get(npcId);
        if (npc != null) {
        }
        npc = null;
        if (npc != null) {
        }
        if (null != null) {
        }
        if (null != null) {
        } else {
          if (npc != null) {
          }
          if (null != null) {
          }
        }
        if (null != null) {
        } else {
          if (npc == null) {
          }
          // __add__@21
        }
        // __add__@21
        // __add__@21
        return "<target>" + "#" + npcId + "</target>";
        // get_inf@12920
        // get_permit@2009
        var p = get_permit(r.0.get_inf().values);
        // formatPermit@20772
        return formatPermit(p);
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // getName@6895
        return get_value(st.$State.CURRENT_MODE).0.me.getName();
        if (r.1.length <= 0) {
        }
        if (r.1.array[0] != null) {
        }
        if (r.1.length <= 0) {
        }
        // resolveTarget@12878
        // check@14
        p = if (ent.$Planet.check(r.2.resolveTarget(r.0, r.1.array[0]))) {
          r.2.resolveTarget(r.0, r.1.array[0]);
        } else {
          null;
        };
        if (p == null) {
          return $Texts.unknown_object;
        }
        // getPOIs@8054
        // get_inf@12920
        var pinf = if (p.res.getPOIs().length <= r.0.get_inf().values.poiIndex) {
          null;
        } else {
          p.res.getPOIs().array[r.0.get_inf().values.poiIndex];
        };
        if (pinf.inf.props.poiIndicator != null) {
        }
        if ("BalisePOI" == null) {
        }
        // __add__@21
        // __add__@21
        // get_inf@12920
        if (r.0.get_inf().values.poiIndex == null) {
        } else {
          // string@388
        }
        // __add__@21
        // __add__@21
        // get_inf@12920
        // getPOIName@7212
        // __add__@21
        // __add__@21
        return "<img src="poi/" + "BalisePOI" + "/" + string(r.0.get_inf().values.poiIndex) + ""/><poi>" + p.getPOIName(r.0.get_inf().values.poiIndex) + "</poi>";
        // get_inf@12920
        if (r.0.get_inf().values.count == null) {
        } else {
          // string@388
        }
        // __add__@21
        return "" + string(r.0.get_inf().values.count);
        // get_inf@12920
        if (r.0.get_inf().values.count2 == null) {
        } else {
          // string@388
        }
        // __add__@21
        return "" + string(r.0.get_inf().values.count2);
        // get_inf@12920
        // formatResource@20773
        return formatResource(r.0.get_inf().values.resource, true);
        if (r.1.length <= 0) {
        }
        if (r.1.array[0] != null) {
        }
        if (index != null) {
        }
        var target = if (index == 0) {
          r.0.target;
        } else {
          if (r.1.length <= 0) {
          }
          // resolveTarget@12878
          r.2.resolveTarget(r.0, r.1.array[0]);
        };
        if (target == null) {
          return "<target>&lt;NULL&gt;</target>";
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
        }
        var name = if (target.<field45>().sector != get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.sector) {
          // getName@11646
          $Texts.ui_mission_target_sector({name: target.<field45>().sector.getName()});
        } else {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
          }
          if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
          }
          if (target.<field45>() != get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem) {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            } else {
              // thrown@23
              throw thrown("Can't access game on server")
            }
            // isDiscovered@11312
            if (get_value(st.$State.CURRENT_MODE).0.me.progress.isDiscovered(target.<field45>())) {
              // getName@5534
              $Texts.ui_mission_target_system({name: target.<field45>().getName()});
            } else {
              // getName@5534
              // getIdentifier@5549
              $Texts.ui_mission_target_system_unknown({ident: target.<field45>().getIdentifier(), name: target.<field45>().getName()});
            };
          } else {
            // isOfType@387
            if (isOfType(target, ent.b.$InstanceEntrance)) {
              target = target;
              var planet = target.planet;
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
              } else {
                // thrown@23
                throw thrown("Can't access game on server")
              }
              if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
              }
              if (planet != get_value(st.$State.CURRENT_MODE).0.me.persona.planet) {
                // get_value@15807
                if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
                } else {
                  // thrown@23
                  throw thrown("Can't access game on server")
                }
                // get@809
                if (get(target.instanceType) != null) {
                }
                // isInInstance@10084
              }
              if (true) {
                // getName@9645
              }
              planet.<field86>();
            } else {
              target.<field86>();
            };
          };
        };
        // __add__@21
        // __add__@21
        return "<target>" + name + "</target>";
        if (r.1.length <= 0) {
        }
        if (r.1.array[0] != null) {
        }
        if (index != null) {
        }
        target = if (index == 0) {
          r.0.target;
        } else {
          if (r.1.length <= 0) {
          }
          // resolveTarget@12878
          r.2.resolveTarget(r.0, r.1.array[0]);
        };
        if (target == null) {
          return "<target>&lt;NULL&gt;</target>";
        }
        // __add__@21
        // __add__@21
        return "<target>" + target.<field86>() + "</target>";
        if (r.1.length <= 0) {
        }
        if (r.1.array[0] != null) {
        }
        if (index != null) {
        }
        target = if (index == 0) {
          r.0.target;
        } else {
          if (r.1.length <= 0) {
          }
          // resolveTarget@12878
          r.2.resolveTarget(r.0, r.1.array[0]);
        };
        if (target == null) {
          return "<target>&lt;NULL&gt;</target>";
        }
        // getName@11646
        name = $Texts.ui_mission_target_sector({name: target.<field45>().sector.getName()});
        // __add__@21
        // __add__@21
        return "<target>" + name + "</target>";
      }
      // shift@66
      // field@15987
      if (field(r.0.vars, params.shift()) != null) {
        if (index != null) {
        }
      }
      if (field(r.0.vars, params.shift()).array(index) == null) {
        // __add__@21
        // __add__@21
        return "??" + params.shift() + "??";
      }
      // string@388
      return string(field(r.0.vars, params.shift()).array(index));
    });
  }

  function getCLID(): Int {
    return st.service.$MissionManager.__clid;
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    this.apiCache = new haxe.ds.Int64Map@156();
    this.cachedActiveSteps = new haxe.ds.IntMap@344();
    this.pendingChecks = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.tempPinned = <none>(alloc_array([missing expr], 0));
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@12948
    doUnserialize(__ctx, this);
  }

  function missionResourceUnlock(resId: ent.Planet, _: Int) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@12918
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
        if (planet == null) {
        }
        if (planet. == null) {
          planet. = planet;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(planet);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(resId);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      return;
    }
    // missionResourceUnlock__impl@12888
    this.missionResourceUnlock__impl(planet, resId);
  }

  function checkEvent(status: Int, onResult: haxe.ds.EnumValueMap, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@12918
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
      // closure : <none>@41936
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(uid);
        if (status == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // alloc_array@333
        // <none>@334
        // keys@13575
        while (status.keys().hasNext()) {
          // push@64
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(reg34.length + 1);
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          // set@533
          this.__host.clients.array[0].ctx.usedEnums.set("logic.script.SystemStatus", true);
          // doSerialize@36183
          doSerialize(this.__host.clients.array[0].ctx, <none>(alloc_array([missing expr], 0)).array[0]);
          // get@13570
          // addBool@5126
          this.__host.clients.array[0].ctx.addBool(status.get(<none>(alloc_array([missing expr], 0)).array[0]));
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    // checkEvent__impl@12889
    var _v = this.checkEvent__impl(uid, status);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminAddMission(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@12918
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
      // closure : <none>@41937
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(kind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // adminAddMission__impl@12890
    var _v = this.adminAddMission__impl(kind);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminCancelMission(onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@12918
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
      // closure : <none>@41938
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(uid);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>));
      }
      return;
    }
    // adminCancelMission__impl@12891
    var _v = this.adminCancelMission__impl(uid);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminRemoveMission(_: <none>) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@12918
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, null)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(kind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, null));
      }
      return;
    }
    // adminRemoveMission__impl@12892
    this.adminRemoveMission__impl(kind);
  }

  function adminCompleteAllMissions() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@12918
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null));
      }
      return;
    }
    // adminCompleteAllMissions__impl@12893
    this.adminCompleteAllMissions__impl();
  }

  function adminCompleteMission(success: Int, onResult: other, _: Function) {
    success = if (success == null) {
      true;
    } else {
      success;
    };
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@12918
        var fieldName = this.networkGetName(7, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 7);
      // closure : <none>@41939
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(uid);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(success);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>));
      }
      return;
    }
    // adminCompleteMission__impl@12894
    var _v = this.adminCompleteMission__impl(uid, success);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminEventMission(ev: Int, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        // networkGetName@12918
        var fieldName = this.networkGetName(8, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 8);
      // closure : <none>@41940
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(uid);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(ev);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>));
      }
      return;
    }
    // adminEventMission__impl@12895
    var _v = this.adminEventMission__impl(uid, ev);
    if (onResult != null) {
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@12871
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@12872
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@12873
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@12874
    this.markReferences(mark, from);
    if (from == null) {
    }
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
        var planet = null;
        var resId = null;
        // getRef@5162
        planet = __ctx.getRef(ent.$Planet, ent.$Planet.__clid);
        // getInt@5133
        resId = __ctx.getInt();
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // missionResourceUnlock__impl@12888
        this.missionResourceUnlock__impl(planet, resId);
      case 2:
        var uid = null;
        var status = null;
        // getInt@5133
        uid = __ctx.getInt();
        // getInt@5133
        if (__ctx.getInt() == 0) {
          status = null;
        } else {
          status = new haxe.ds.EnumValueMap@2251();
          while (__ctx.getInt() > 0) {
            __ctx.getInt()--;
            // doUnserialize@36189
            var k0 = doUnserialize(__ctx);
            reg22++;
            __ctx.inPos = reg22;
            // get@351
            if (__ctx.input.get(__ctx.inPos) != 0) {
              var v0 = true;
            }
            v0 = false;
            // set@13569
            status.set(k0, v0);
          }
        }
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // checkEvent__impl@12889
        var result = this.checkEvent__impl(uid, status);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 3:
        var kind = null;
        // getString@5142
        v0 = __ctx.getString();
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminAddMission__impl@12890
        result = this.adminAddMission__impl(v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 4:
        uid = null;
        // getInt@5133
        uid = __ctx.getInt();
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminCancelMission__impl@12891
        result = this.adminCancelMission__impl(uid);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 5:
        kind = null;
        // getString@5142
        v0 = __ctx.getString();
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminRemoveMission__impl@12892
        this.adminRemoveMission__impl(v0);
      case 6:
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminCompleteAllMissions__impl@12893
        this.adminCompleteAllMissions__impl();
      case 7:
        uid = null;
        var success = null;
        // getInt@5133
        uid = __ctx.getInt();
        reg19++;
        __ctx.inPos = reg19;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        success = false;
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminCompleteMission__impl@12894
        result = this.adminCompleteMission__impl(uid, success);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 8:
        uid = null;
        var ev = null;
        // getInt@5133
        uid = __ctx.getInt();
        // getString@5142
        v0 = __ctx.getString();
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 8, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminEventMission__impl@12895
        result = this.adminEventMission__impl(uid, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.Planet");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PMap(PEnum("logic.script.SystemStatus"), [unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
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
        return "missionResourceUnlock";
        return "checkEvent";
        return "adminAddMission";
        return "adminCancelMission";
        return "adminRemoveMission";
        return "adminCompleteAllMissions";
        return "adminCompleteMission";
        return "adminEventMission";
    }
  }
}

static function <none>(b: other, _: Bool) {
  // remove@2582
}

static function <none>(m: other, _: st.dat.MissionInfo) {
  // getMissionCtx@12877
  var ctx = m.2.getMissionCtx(reg1);
  switch (m.1.constructorIndex) {
    default:
      return;
      var it = m.1.0;
      var count = m.1.1;
      var p = m.1.2;
      var rid = m.1.3;
      if (p == null) {
      } else {
        if (p.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= rid) {
        }
        if (p.res.resources.count <= rid) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + rid + "; count: " + p.res.resources.count)
        }
        if (p.res.resources.staticChunks.array.length <= reg18 >> 7) {
        }
        if (0 <= reg18 && 127) {
        }
        if (128 <= reg18 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (p.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg18) {
        }
        if (p.res.resources.count <= reg18) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg18 + "; count: " + p.res.resources.count)
        }
        if (p.res.resources.dynamicChunks.array.length <= reg19 >> 7) {
        }
        if (0 <= reg19 && 127) {
        }
        if (128 <= reg19 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (p.res.resourceInfs.length <= p.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].guidIndex) {
        }
      }
      ctx.gatherRes = p.res.resourceInfs.array[p.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].guidIndex].id;
      var event = [unknown enum variant];
      // alloc_array@333
      // getKind@6667
      alloc_array([missing expr], 2)[0] = it.getKind();
      alloc_array([missing expr], 2)[1] = count;
      // <none>@334
      // alloc@626
      var args = alloc(<none>(alloc_array([missing expr], 2)), true);
    case 2:
      it = m.1.0;
      count = m.1.1;
      event = [unknown enum variant];
      // alloc_array@333
      // getKind@6667
      alloc_array([missing expr], 2)[0] = it.getKind();
      alloc_array([missing expr], 2)[1] = count;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 2)), true);
    case 4:
      it = m.1.0;
      var level = m.1.1;
      event = [unknown enum variant];
      // alloc_array@333
      // getKind@6667
      alloc_array([missing expr], 2)[0] = it.getKind();
      alloc_array([missing expr], 2)[1] = level;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 2)), true);
    case 5:
      var planet = m.1.0;
      var resId = m.1.1;
      event = [unknown enum variant];
      if (planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= resId) {
      }
      if (planet.res.resources.count <= resId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + resId + "; count: " + planet.res.resources.count)
      }
      if (planet.res.resources.staticChunks.array.length <= reg18 >> 7) {
      }
      if (0 <= reg18 && 127) {
      }
      if (128 <= reg18 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg18) {
      }
      if (planet.res.resources.count <= reg18) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg18 + "; count: " + planet.res.resources.count)
      }
      if (planet.res.resources.dynamicChunks.array.length <= reg19 >> 7) {
      }
      if (0 <= reg19 && 127) {
      }
      if (128 <= reg19 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      // alloc_array@333
      if (planet.res.resourceInfs.length <= planet.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].guidIndex) {
      }
      alloc_array([missing expr], 1)[0] = planet.res.resourceInfs.array[planet.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].guidIndex].id;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 8:
      var from = m.1.0;
      var to = m.1.1;
      event = [unknown enum variant];
      // alloc_array@333
      // wrap@9777
      alloc_array([missing expr], 2)[0] = ctx.wrap(logic.script.$SystemApi, from);
      // wrap@9777
      alloc_array([missing expr], 2)[1] = ctx.wrap(logic.script.$SystemApi, to);
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 2)), true);
    case 10:
      p = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      // wrap@9777
      alloc_array([missing expr], 1)[0] = ctx.wrap(logic.script.$PlanetApi, p);
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 11:
      var m2 = m.1.0;
      var success = m.1.1;
      if (m2 == reg1) {
        event = [unknown enum variant];
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = success;
        // <none>@334
        // alloc@626
        args = alloc(<none>(alloc_array([missing expr], 1)), true);
      } else {
        return;
      }
    case 12:
      p = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = p;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 14:
      var s = m.1.0;
      var pr = m.1.1;
      event = [unknown enum variant];
      // wrap@9777
      var w = ctx.wrap(logic.script.$ShipApi, s);
      w.editProps = pr;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = w;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 16:
      s = m.1.0;
      event = [unknown enum variant];
      // wrap@9777
      w = ctx.wrap(logic.script.$ShipApi, s);
      w.editProps = new dynobj@10325();
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = w;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 17:
      it = m.1.0;
      count = m.1.1;
      event = [unknown enum variant];
      // alloc_array@333
      // getKind@6667
      alloc_array([missing expr], 2)[0] = it.getKind();
      alloc_array([missing expr], 2)[1] = count;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 2)), true);
    case 18:
      it = m.1.0;
      count = m.1.1;
      event = [unknown enum variant];
      // alloc_array@333
      // getKind@6667
      alloc_array([missing expr], 2)[0] = it.getKind();
      alloc_array([missing expr], 2)[1] = count;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 2)), true);
    case 21:
      var prev = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 0)), true);
    case 22:
      var iid = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = iid;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 23:
      var cid = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      // get@532
      alloc_array([missing expr], 1)[0] = $Data.contract.byId.get(cid);
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 24:
      var b = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = b.inf.id;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 25:
      var a = m.1.0;
      var value = m.1.1;
      event = [unknown enum variant];
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = a;
      alloc_array([missing expr], 2)[1] = value;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 2)), true);
    case 26:
      var plant = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = plant;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 27:
      plant = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = plant;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
    case 28:
      var sp = m.1.0;
      event = [unknown enum variant];
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = sp;
      // <none>@334
      // alloc@626
      args = alloc(<none>(alloc_array([missing expr], 1)), true);
  }
  // setMission@37457
  ctx.setMission(reg1, m.0);
  // dispatchEvent@37460
}

static function <none>(r: other, _: EReg): <none> {
  // matched@608
  var key = reg1.matched(1);
  // matched@608
  var index = reg1.matched(2);
  index = if (index == null) {
    null;
  } else {
    // substr@8
    // parseInt@389
    parseInt(index.substr(1, index.length - 2));
  };
  // alloc_array@333
  // <none>@334
  var params = <none>(alloc_array([missing expr], 0));
  // indexOf@5
  if (key.indexOf(".", null) > 0) {
    // split@7
    params = key.split(".");
    // shift@66
    key = params.shift();
  }
  if (key != null) {
    if (key.length == 5) {
      // string_compare@2484
    }
  }
  if (string_compare(key.bytes, "count", key.length) != 0) {
    if (key != null) {
      if (key.length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "count2", key.length) != 0) {
    if (key != null) {
      if (key.length == 9) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "inventory", key.length) != 0) {
    if (key != null) {
      if (key.length == 4) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "item", key.length) != 0) {
    if (key != null) {
      if (key.length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "item2", key.length) != 0) {
    if (key != null) {
      if (key.length == 3) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "key", key.length) != 0) {
    if (key != null) {
      if (key.length == 3) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "npc", key.length) != 0) {
    if (key != null) {
      if (key.length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "permit", key.length) != 0) {
    if (key != null) {
      if (key.length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "player", key.length) != 0) {
    if (key != null) {
      if (key.length == 3) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "poi", key.length) != 0) {
    if (key != null) {
      if (key.length == 3) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "qty", key.length) != 0) {
    if (key != null) {
      if (key.length == 4) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "qty2", key.length) != 0) {
    if (key != null) {
      if (key.length == 8) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "resource", key.length) != 0) {
    if (key != null) {
      if (key.length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "target", key.length) != 0) {
    if (key != null) {
      if (key.length == 10) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "target-raw", key.length) != 0) {
    if (key != null) {
      if (key.length == 13) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "target-sector", key.length) != 0) {
    if (key != null) {
      if (key.length == 4) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(key.bytes, "vars", key.length) != 0) {
    // field@15987
    if (field(r.0.vars, key) != null) {
      if (index != null) {
      }
    }
    if (field(r.0.vars, key).array(index) == null) {
      // __add__@21
      // __add__@21
      return "??" + key + "??";
    }
    // string@388
    return string(field(r.0.vars, key).array(index));
    // get_inf@12920
    // formatCounter@12899
    return formatCounter(r.2, r.0, r.0.current, r.0.get_inf().values.count, null);
    // get_inf@12920
    // formatCounter@12899
    return formatCounter(r.2, r.0, r.0.current2, r.0.get_inf().values.count2, null);
    if (params.length <= 0) {
    }
    var it = if (params.array[0] == "item") {
      // get_inf@12920
      // get_item@1996
      get_item(r.0.get_inf().values);
    } else {
      if (params.length <= 0) {
      }
      // resolve@551
      $Data.item.resolve(params.array[0], true, null);
    };
    if (it == null) {
      // get@532
      it = $Data.item.byId.get("Unknown");
    }
    it = if (it.id == null) {
      null;
    } else {
      // getCache@17608
      getCache(it.id);
    };
    var count = if (params.length == 2) {
      if (params.length <= 1) {
      }
      if (params.array[1] == "count") {
        // get_inf@12920
        r.0.get_inf().values.count;
      } else {
        if (params.length <= 1) {
        }
        // parseInt@389
        parseInt(params.array[1]);
      };
    } else {
      1;
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // consumableCount@7141
    var current = get_value(st.$State.CURRENT_MODE).0.me.storage.consumableCount(it);
    // formatItem@20770
    // formatCounter@12899
    return formatCounter(r.2, r.0, current, count, formatItem(it));
    var iid = if (params.length > 0) {
      if (params.length <= 0) {
      }
      // resolve@551
      if ($Data.item.resolve(params.array[0], true, null) != null) {
        $Data.item.resolve(params.array[0], true, null).id;
      } else {
        null;
      };
    } else {
      null;
    };
    if (iid != null) {
      if (iid == null) {
      } else {
        // getCache@17608
      }
    } else {
      // get_inf@12920
      if (r.0.get_inf().values.item == null) {
      } else {
        // getCache@17608
      }
    }
    if (getCache(r.0.get_inf().values.item) != null) {
    } else {
      // toItem@22681
      if (toItem("Unknown") == null) {
      } else {
        // getCache@17608
      }
    }
    // formatItem@20770
    return formatItem(getCache(toItem("Unknown")));
    // get_inf@12920
    if (r.0.get_inf().values.item2 == null) {
    } else {
      // getCache@17608
    }
    // formatItem@20770
    return formatItem(getCache(r.0.get_inf().values.item2));
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (params.length <= 0) {
    }
    // getKeyCode@4949
    return get_value(st.$State.CURRENT_MODE).0.getKeyCode(null, params.array[0]);
    // shift@66
    var npcId = params.shift();
    if (npcId == null) {
      if (r.1.length <= 0) {
      }
      if (r.1.array[0] == null) {
        // get_inf@12920
        if (r.0.get_inf().steps.length <= 0) {
        }
        if (r.1.length <= 0) {
          // __expand@84
          r.1.__expand(0);
        }
        r.1.array[0] = r.0.get_inf().steps.array[0];
      }
      if (r.1.length <= 0) {
      }
      npcId = r.1.array[0].props.npc;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get@532
    var npc = get_value(st.$State.CURRENT_MODE).0.allNpcs.get(npcId);
    if (npc != null) {
    }
    npc = null;
    if (npc != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    } else {
      if (npc != null) {
      }
      if (null != null) {
      }
    }
    if (null != null) {
    } else {
      if (npc == null) {
      }
      // __add__@21
    }
    // __add__@21
    // __add__@21
    return "<target>" + "#" + npcId + "</target>";
    // get_inf@12920
    // get_permit@2009
    var p = get_permit(r.0.get_inf().values);
    // formatPermit@20772
    return formatPermit(p);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // getName@6895
    return get_value(st.$State.CURRENT_MODE).0.me.getName();
    if (r.1.length <= 0) {
    }
    if (r.1.array[0] != null) {
    }
    if (r.1.length <= 0) {
    }
    // resolveTarget@12878
    // check@14
    p = if (ent.$Planet.check(r.2.resolveTarget(r.0, r.1.array[0]))) {
      r.2.resolveTarget(r.0, r.1.array[0]);
    } else {
      null;
    };
    if (p == null) {
      return $Texts.unknown_object;
    }
    // getPOIs@8054
    // get_inf@12920
    var pinf = if (p.res.getPOIs().length <= r.0.get_inf().values.poiIndex) {
      null;
    } else {
      p.res.getPOIs().array[r.0.get_inf().values.poiIndex];
    };
    if (pinf.inf.props.poiIndicator != null) {
    }
    if ("BalisePOI" == null) {
    }
    // __add__@21
    // __add__@21
    // get_inf@12920
    if (r.0.get_inf().values.poiIndex == null) {
    } else {
      // string@388
    }
    // __add__@21
    // __add__@21
    // get_inf@12920
    // getPOIName@7212
    // __add__@21
    // __add__@21
    return "<img src="poi/" + "BalisePOI" + "/" + string(r.0.get_inf().values.poiIndex) + ""/><poi>" + p.getPOIName(r.0.get_inf().values.poiIndex) + "</poi>";
    // get_inf@12920
    if (r.0.get_inf().values.count == null) {
    } else {
      // string@388
    }
    // __add__@21
    return "" + string(r.0.get_inf().values.count);
    // get_inf@12920
    if (r.0.get_inf().values.count2 == null) {
    } else {
      // string@388
    }
    // __add__@21
    return "" + string(r.0.get_inf().values.count2);
    // get_inf@12920
    // formatResource@20773
    return formatResource(r.0.get_inf().values.resource, true);
    if (r.1.length <= 0) {
    }
    if (r.1.array[0] != null) {
    }
    if (index != null) {
    }
    var target = if (index == 0) {
      r.0.target;
    } else {
      if (r.1.length <= 0) {
      }
      // resolveTarget@12878
      r.2.resolveTarget(r.0, r.1.array[0]);
    };
    if (target == null) {
      return "<target>&lt;NULL&gt;</target>";
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
    }
    var name = if (target.<field45>().sector != get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.sector) {
      // getName@11646
      $Texts.ui_mission_target_sector({name: target.<field45>().sector.getName()});
    } else {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
      }
      if (target.<field45>() != get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // isDiscovered@11312
        if (get_value(st.$State.CURRENT_MODE).0.me.progress.isDiscovered(target.<field45>())) {
          // getName@5534
          $Texts.ui_mission_target_system({name: target.<field45>().getName()});
        } else {
          // getName@5534
          // getIdentifier@5549
          $Texts.ui_mission_target_system_unknown({ident: target.<field45>().getIdentifier(), name: target.<field45>().getName()});
        };
      } else {
        // isOfType@387
        if (isOfType(target, ent.b.$InstanceEntrance)) {
          target = target;
          var planet = target.planet;
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
          }
          if (planet != get_value(st.$State.CURRENT_MODE).0.me.persona.planet) {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            } else {
              // thrown@23
              throw thrown("Can't access game on server")
            }
            // get@809
            if (get(target.instanceType) != null) {
            }
            // isInInstance@10084
          }
          if (true) {
            // getName@9645
          }
          planet.<field86>();
        } else {
          target.<field86>();
        };
      };
    };
    // __add__@21
    // __add__@21
    return "<target>" + name + "</target>";
    if (r.1.length <= 0) {
    }
    if (r.1.array[0] != null) {
    }
    if (index != null) {
    }
    target = if (index == 0) {
      r.0.target;
    } else {
      if (r.1.length <= 0) {
      }
      // resolveTarget@12878
      r.2.resolveTarget(r.0, r.1.array[0]);
    };
    if (target == null) {
      return "<target>&lt;NULL&gt;</target>";
    }
    // __add__@21
    // __add__@21
    return "<target>" + target.<field86>() + "</target>";
    if (r.1.length <= 0) {
    }
    if (r.1.array[0] != null) {
    }
    if (index != null) {
    }
    target = if (index == 0) {
      r.0.target;
    } else {
      if (r.1.length <= 0) {
      }
      // resolveTarget@12878
      r.2.resolveTarget(r.0, r.1.array[0]);
    };
    if (target == null) {
      return "<target>&lt;NULL&gt;</target>";
    }
    // getName@11646
    name = $Texts.ui_mission_target_sector({name: target.<field45>().sector.getName()});
    // __add__@21
    // __add__@21
    return "<target>" + name + "</target>";
  }
  // shift@66
  // field@15987
  if (field(r.0.vars, params.shift()) != null) {
    if (index != null) {
    }
  }
  if (field(r.0.vars, params.shift()).array(index) == null) {
    // __add__@21
    // __add__@21
    return "??" + params.shift() + "??";
  }
  // string@388
  return string(field(r.0.vars, params.shift()).array(index));
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

