// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$GameState extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: st.GameState) {
    if (__this.quadrant == null) {
    } else {
      if (__this.quadrant. == null) {
        __this.quadrant. = __this.quadrant;
      }
    }
    __ctx.input(__this.quadrant);
    if (__this.systems == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.systems.length + 1);
      while (__this.systems.length > 0) {
        if (__this.systems.length <= 0) {
        }
        0++;
        if (__this.systems.array[0] == null) {
        }
        if (__this.systems.array[0]. == null) {
          __this.systems.array[0]. = __this.systems.array[0];
        }
        __ctx.input(__this.systems.array[0]);
      }
    }
    if (__this.factions == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_array@333
      // <none>@334
      // keys@536
      while (__this.factions.keys().hasNext()) {
        // push@64
      }
      // addInt@5121
      __ctx.addInt(reg6.length + 1);
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
        // get@532
        if (__this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]) == null) {
        }
        if (__this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]). == null) {
          __this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]). = __this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]);
        }
        __ctx.input(__this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]));
      }
    }
    if (__this.players == null) {
    }
    if (__this.players.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.players.array.length + 1);
      while (__this.players.array.length > 0) {
        if (__this.players.array.length <= 0) {
        }
        0++;
        if (__this.players.array.array[0] == null) {
        }
        if (__this.players.array.array[0]. == null) {
          __this.players.array.array[0]. = __this.players.array.array[0];
        }
        __ctx.input(__this.players.array.array[0]);
      }
    }
    if (__this.missionManager == null) {
    } else {
      if (__this.missionManager. == null) {
        __this.missionManager. = __this.missionManager;
      }
    }
    __ctx.input(__this.missionManager);
    // addFloat@5124
    __ctx.addFloat(__this.time);
    // addFloat@5124
    __ctx.addFloat(__this.gameSpeed);
    // addBool@5126
    __ctx.addBool(__this.slowDown);
    if (__this.services == null) {
    }
    if (__this.services.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.services.array.length + 1);
      while (__this.services.array.length > 0) {
        if (__this.services.array.length <= 0) {
        }
        0++;
        if (__this.services.array.array[0] == null) {
        }
        if (__this.services.array.array[0]. == null) {
          __this.services.array.array[0]. = __this.services.array.array[0];
        }
        __ctx.input(__this.services.array.array[0]);
      }
    }
    // set@533
    __ctx.usedEnums.set("st.ThrottleMode", true);
    // doSerialize@36253
    doSerialize(__ctx, __this.throttle);
    // addFloat@5124
    __ctx.addFloat(__this.throttleTime);
    // addDouble@5125
    __ctx.addDouble(__this.worldTimeReference);
    if (__this.currentGlobalMessage == null) {
    }
    if (__this.currentGlobalMessage.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_array@333
      // <none>@334
      // keys@536
      while (__this.currentGlobalMessage.map.keys().hasNext()) {
        // push@64
      }
      // addInt@5121
      __ctx.addInt(reg6.length + 1);
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
        // get@532
        // addString@5139
        __ctx.addString(__this.currentGlobalMessage.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
      }
    }
    // addFloat@5124
    __ctx.addFloat(__this.globalProduceTimeFactor);
  }

  dynamic function doUnserialize(__this: st.GameState) {
    // set_quadrant@12797
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        var e0 = __ctx.usedStructs(ent.$System, ent.$System.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    // set_systems@12800
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getString@5142
        var k0 = __ctx.getString();
        var v0 = __ctx.usedStructs(st.$Corpo, st.$Corpo.__clid);
        // set@533
        new haxe.ds.StringMap@137().set(k0, v0);
      }
    }
    // set_factions@12803
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        e0 = __ctx.usedStructs(st.$Player, st.$Player.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_players@12806
    // set_missionManager@12809
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_time@12812
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_gameSpeed@12815
    reg8++;
    __ctx.inPos = reg8;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_slowDown@12818
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        e0 = __ctx.usedStructs(st.$GameService, st.$GameService.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_services@12821
    // doUnserialize@36254
    var __e = doUnserialize(__ctx);
    // set_throttle@12824
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_throttleTime@12827
    // getDouble@357
    __ctx.inPos = __ctx.inPos + 8;
    // set_worldTimeReference@12830
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getString@5142
        k0 = __ctx.getString();
        // getString@5142
        v0 = __ctx.getString();
        // set@533
        new haxe.ds.StringMap@137().set(k0, v0);
      }
    }
    if (new haxe.ds.StringMap@137() == null) {
    } else {
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137(). == null) {
        }
      }
    }
    // set_currentGlobalMessage@12833
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_globalProduceTimeFactor@12836
  }

  dynamic function __constructor__(_: Date) {
    this.debugInterpLastUse = 0;
    this.crashUpdate = false;
    this.lastInstance = 0;
    this.globalProduceTimeFactor = 1;
    this.throttleTime = 0.06666666666666667;
    this.throttle = [unknown enum variant];
    this.slowDown = false;
    this.gameSpeed = 1;
    this.factions = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.systems = <none>(alloc_array([missing expr], 0));
    this.databaseFlags = this.databaseFlags || 1;
    // set_missionManager@12809
    // getTime@418
    // set_worldTimeReference@12830
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$GameState) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.GameState extends st.State {
  var quadrant: st.Quadrant;
  var systems: hl.types.ArrayObj;
  var factions: haxe.ds.StringMap;
  var players: hxbit.ArrayProxyData;
  var missionManager: st.service.MissionManager;
  var time: Float;
  var gameSpeed: Float;
  var slowDown: Bool;
  var services: hxbit.ArrayProxyData;
  var throttle: other;
  var throttleTime: Float;
  var worldTimeReference: Float;
  var currentGlobalMessage: hxbit.MapData;
  var globalProduceTimeFactor: Float;
  var lastInstance: Int;
  var crashUpdate: Bool;
  var debugInterp: ui.win.debug.DebugInterp;
  var debugInterpLastUse: Float;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.GameState) {
    if (__this.quadrant == null) {
    } else {
      if (__this.quadrant. == null) {
        __this.quadrant. = __this.quadrant;
      }
    }
    __ctx.input(__this.quadrant);
    if (__this.systems == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.systems.length + 1);
      while (__this.systems.length > 0) {
        if (__this.systems.length <= 0) {
        }
        0++;
        if (__this.systems.array[0] == null) {
        }
        if (__this.systems.array[0]. == null) {
          __this.systems.array[0]. = __this.systems.array[0];
        }
        __ctx.input(__this.systems.array[0]);
      }
    }
    if (__this.factions == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_array@333
      // <none>@334
      // keys@536
      while (__this.factions.keys().hasNext()) {
        // push@64
      }
      // addInt@5121
      __ctx.addInt(reg6.length + 1);
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
        // get@532
        if (__this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]) == null) {
        }
        if (__this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]). == null) {
          __this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]). = __this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]);
        }
        __ctx.input(__this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]));
      }
    }
    if (__this.players == null) {
    }
    if (__this.players.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.players.array.length + 1);
      while (__this.players.array.length > 0) {
        if (__this.players.array.length <= 0) {
        }
        0++;
        if (__this.players.array.array[0] == null) {
        }
        if (__this.players.array.array[0]. == null) {
          __this.players.array.array[0]. = __this.players.array.array[0];
        }
        __ctx.input(__this.players.array.array[0]);
      }
    }
    if (__this.missionManager == null) {
    } else {
      if (__this.missionManager. == null) {
        __this.missionManager. = __this.missionManager;
      }
    }
    __ctx.input(__this.missionManager);
    // addFloat@5124
    __ctx.addFloat(__this.time);
    // addFloat@5124
    __ctx.addFloat(__this.gameSpeed);
    // addBool@5126
    __ctx.addBool(__this.slowDown);
    if (__this.services == null) {
    }
    if (__this.services.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.services.array.length + 1);
      while (__this.services.array.length > 0) {
        if (__this.services.array.length <= 0) {
        }
        0++;
        if (__this.services.array.array[0] == null) {
        }
        if (__this.services.array.array[0]. == null) {
          __this.services.array.array[0]. = __this.services.array.array[0];
        }
        __ctx.input(__this.services.array.array[0]);
      }
    }
    // set@533
    __ctx.usedEnums.set("st.ThrottleMode", true);
    // doSerialize@36253
    doSerialize(__ctx, __this.throttle);
    // addFloat@5124
    __ctx.addFloat(__this.throttleTime);
    // addDouble@5125
    __ctx.addDouble(__this.worldTimeReference);
    if (__this.currentGlobalMessage == null) {
    }
    if (__this.currentGlobalMessage.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_array@333
      // <none>@334
      // keys@536
      while (__this.currentGlobalMessage.map.keys().hasNext()) {
        // push@64
      }
      // addInt@5121
      __ctx.addInt(reg6.length + 1);
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
        // get@532
        // addString@5139
        __ctx.addString(__this.currentGlobalMessage.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
      }
    }
    // addFloat@5124
    __ctx.addFloat(__this.globalProduceTimeFactor);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.GameState) {
    // set_quadrant@12797
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        var e0 = __ctx.usedStructs(ent.$System, ent.$System.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    // set_systems@12800
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getString@5142
        var k0 = __ctx.getString();
        var v0 = __ctx.usedStructs(st.$Corpo, st.$Corpo.__clid);
        // set@533
        new haxe.ds.StringMap@137().set(k0, v0);
      }
    }
    // set_factions@12803
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        e0 = __ctx.usedStructs(st.$Player, st.$Player.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_players@12806
    // set_missionManager@12809
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_time@12812
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_gameSpeed@12815
    reg8++;
    __ctx.inPos = reg8;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_slowDown@12818
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        e0 = __ctx.usedStructs(st.$GameService, st.$GameService.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_services@12821
    // doUnserialize@36254
    var __e = doUnserialize(__ctx);
    // set_throttle@12824
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_throttleTime@12827
    // getDouble@357
    __ctx.inPos = __ctx.inPos + 8;
    // set_worldTimeReference@12830
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getString@5142
        k0 = __ctx.getString();
        // getString@5142
        v0 = __ctx.getString();
        // set@533
        new haxe.ds.StringMap@137().set(k0, v0);
      }
    }
    if (new haxe.ds.StringMap@137() == null) {
    } else {
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137(). == null) {
        }
      }
    }
    // set_currentGlobalMessage@12833
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_globalProduceTimeFactor@12836
  }

  static function __constructor__(worldTimeRef: st.GameState, _: Date) {
    this.debugInterpLastUse = 0;
    this.crashUpdate = false;
    this.lastInstance = 0;
    this.globalProduceTimeFactor = 1;
    this.throttleTime = 0.06666666666666667;
    this.throttle = [unknown enum variant];
    this.slowDown = false;
    this.gameSpeed = 1;
    this.factions = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.systems = <none>(alloc_array([missing expr], 0));
    this.databaseFlags = this.databaseFlags || 1;
    // set_missionManager@12809
    // getTime@418
    // set_worldTimeReference@12830
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$GameState) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function isCurrentServer(): Bool {
    return true;
  }

  function getDay(): Int {
    // getTime@418
    return now().getTime() - this.worldTimeReference / $Const.DAY * 1000;
  }

  function getService(_: hl.Class): st.GameService {
    if (this.services == null) {
    }
    while (this.services.array.length > 0) {
      reg6++;
      if (this.services.array.length <= 0) {
        var s = null;
      }
      s = this.services.array.array[0];
      // check@14
      if (cl.check(s)) {
        s = s;
      }
      s = null;
      if (s != null) {
        return s;
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Missing service " + string(cl))
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode != 1) {
    }
    if (mode == 0) {
      if (client != null) {
      }
      return false;
    }
    // networkAllow@5006
    return this.networkAllow(mode, prop, client);
  }

  function adminSyncPrefs__impl() {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // syncPrefs@12706
    get_value(st.$State.CURRENT_MODE).0.syncPrefs();
  }

  function adminSaveDB__impl(_: <none>): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    return true;
  }

  function adminAlert__impl(kind: <none>, _: other) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // dispatchAlert@12842
    this.dispatchAlert(msg, kind);
  }

  function dispatchAlert__impl(kind: <none>, _: other) {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(4)) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // alertCustom@13737
  }

  function adminReloadDB__impl(broadcast: <none>, _: other) {
    broadcast = if (broadcast == null) {
      false;
    } else {
      broadcast;
    };
    // checkAdminAccess@5069
    this.checkAdminAccess();
  }

  function adminCreateUser__impl(name: <none>, _: <none>): st.Player {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // createUser@12720
    var p = get_value(st.$State.CURRENT_MODE).0.createUser(uid, name);
    // push@64
    if (this.players.obj != null) {
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // flushDB@12693
    get_value(st.$State.CURRENT_MODE).0.flushDB(null);
    // remove@74
    if (this.players.array.remove(p)) {
      if (this.players.obj != null) {
      }
    }
    return p;
  }

  function adminSpawnShips__impl(_: Int): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var pl = this.getPlayer();
    var pos.x = pl.lastShip.x;
    var pos.y = pl.lastShip.y;
    var pos.z = pl.lastShip.z;
    while (count > 0) {
      var i = 0;
      i++;
      // itos@24
      // __alloc__@16
      // __add__@21
      var name = "Player#" + i + 1;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      }
      // thrown@23
      throw thrown("Can't access server on client")
      // fromPlatform@16247
      // createUser@12720
      var p = get_value(st.$State.CURRENT_MODE).0.createUser(fromPlatform(Dev(name)), name);
      // set_connected@6919
      // push@64
      if (this.players.obj != null) {
      }
      var ship = p.lastShip;
      if (pl.currentShip != null) {
      }
      if (pl.persona.cinematicSystem != null) {
      }
      // set_currentSystem@8994
      var range = 0.5 + random() * 10 * 10 * $Const.NANOPARSEC_TO_DISTANCE;
      var angle = random() * 3.141592653589793 * 2;
      // setPosition@5423
      ship.setPosition(new h3d.VectorImpl@664(pos.x + [missing expr] * range, pos.y + [missing expr] * range, pos.z + [missing expr] * range * 0.3));
    }
    return true;
  }

  function adminSetServerDeltaTime__impl(_: Float) {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(8)) {
      return;
    }
    // checkAdminAccess@5069
    this.checkAdminAccess();
  }

  function adminSetSpeed__impl(_: Float) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
  }

  function adminSlowDown__impl(_: Bool) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
  }

  function adminRecordStats__impl() {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // setStats@5272
    get_value(st.$State.CURRENT_MODE).0.host.setStats(new hxbit.NetworkStats@838());
  }

  function adminShowStats__impl(): <none> {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var stats = get_value(st.$State.CURRENT_MODE).0.host.stats;
    if (stats == null) {
      return "No stats found";
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // setStats@5272
    get_value(st.$State.CURRENT_MODE).0.host.setStats(null);
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    // closure : <none>@41671
    // dump@5324
    stats.dump(arr.<none>);
    // join@61
    return arr.join("
");
  }

  function adminEchoBroadcast__impl(_: <none>) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // serverBroadcast@14278
    $Main.CNX.serverBroadcast(Echo(text), null);
  }

  function checkPurity__impl(_: <none>): other {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // checkPurity@12689
    return get_value(st.$State.CURRENT_MODE).0.checkPurity(name);
  }

  function adminRemoveEntities__impl(_: <none>) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
  }

  function adminOffsetWorldTime__impl(_: Float): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // set_worldTimeReference@12830
    return true;
  }

  function allocInstance(): Int {
    if (this.lastInstance == 2147483647) {
      // thrown@23
      throw thrown("assert : max allocated instances")
    }
    this.lastInstance++;
    this.lastInstance = this.lastInstance;
    return this.lastInstance;
  }

  function update(_: Float) {
    if (this.crashUpdate) {
      this.crashUpdate = false;
      // thrown@23
      throw thrown("manual crash")
    }
  }

  function serverUpdate(_: Float) {
    // serverUpdate@5088
    this.serverUpdate(dt);
    if (this.crashUpdate) {
      this.crashUpdate = false;
      // thrown@23
      throw thrown("manual crash")
    }
    if (this.debugInterp != null) {
      var now = this.time;
      this.debugInterp = null;
    }
  }

  function adminExportResources__impl(): haxe.io.Bytes {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    var buf = new StringBuf@3665();
    var first = true;
    if (this.quadrant.sectors == null) {
    }
    while (this.quadrant.sectors.array.length > 0) {
      reg10++;
      if (this.quadrant.sectors.array.length <= 0) {
        var s = null;
      }
      s = this.quadrant.sectors.array.array[0];
      if (s.systems == null) {
      }
      while (s.systems.array.length > 0) {
        reg11++;
        if (s.systems.array.length <= 0) {
          s = null;
        }
        s = s.systems.array.array[0];
        if (s.planets == null) {
        }
        while (s.planets.array.length > 0) {
          reg17++;
          if (s.planets.array.length <= 0) {
            var p = null;
          }
          p = s.planets.array.array[0];
          // getExportData@8097
          // add@377
          buf.add(p.res.getExportData(first));
          first = false;
        }
      }
    }
    // toString@380
    // ofString@368
    return ofString(buf.toString(), null);
  }

  function adminEvalClose__impl() {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    this.debugInterp = null;
  }

  function adminEval__impl(preview: <none>, pointedEntity: Bool, _: ent.Entity): other {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var player = this.getPlayer();
    if (!player.isAdmin) {
      return {isError: true, v: ""};
    }
    this.debugInterpLastUse = this.time;
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    new dynobj@10325()["fileName"] = "src/st/GameState.hx";
    new dynobj@10325()["lineNumber"] = 239;
    new dynobj@10325()["className"] = "st.GameState";
    new dynobj@10325()["methodName"] = "adminEval__impl";
    trace("EVAL: `" + code + "` preview=" + string(preview));
    var isError = false;
    var ret = "";
    try {
      if (this.debugInterp == null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // getPlayer@5073
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // getPlayer@5073
        this.debugInterp = new ui.win.debug.DebugInterp@2178({me: get_value(st.$State.CURRENT_MODE).0.state.getPlayer(), pointedEntity: pointedEntity, server: get_value(st.$State.CURRENT_MODE).0, ship: get_value(st.$State.CURRENT_MODE).0.state.getPlayer().lastShip, state: get_value(st.$State.CURRENT_MODE).0.state});
      }
      // parseString@17967
      var e = new hscript.Parser@5530().parseString(code, null, null);
      if (!preview) {
        // execute@9975
        // string@388
        ret = string(this.debugInterp.execute(e));
      }
    }
    // caught@2493
    e = caught(this.debugInterp.execute(e)).__exceptionMessage();
    isError = true;
    // string@388
    ret = string(e);
    return {isError: isError, v: ret};
  }

  function getCLID(): Int {
    return st.$GameState.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@12950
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$GameState.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.quadrant != null) {
      // markReferences@11682
      this.quadrant.markReferences(mark, from);
    }
    if (this.systems != null) {
      while (this.systems.length > 0) {
        if (this.systems.length <= 0) {
          var __val = null;
        }
        __val = this.systems.array[0];
        0++;
        if (__val != null) {
          // markReferences@5561
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.factions != null) {
      // iterator@537
      __val = this.factions.iterator();
      while (__val.hasNext()) {
        __val = __val.next();
        if (__val != null) {
          // markReferences@6775
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.players != null) {
      if (this.players == null) {
      }
      while (this.players.array.length > 0) {
        reg5++;
        if (this.players.array.length <= 0) {
          __val = null;
        }
        __val = this.players.array.array[0];
        if (__val != null) {
          // markReferences@6925
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.missionManager != null) {
      // markReferences@12915
      this.missionManager.markReferences(mark, from);
    }
    if (this.services != null) {
      if (this.services == null) {
      }
      while (this.services.array.length > 0) {
        reg5++;
        if (this.services.array.length <= 0) {
          __val = null;
        }
        __val = this.services.array.array[0];
        if (__val != null) {
          __val.__bits1(mark, from);
        }
      }
    }
    if (this.throttle != null) {
      // doMarkReferences@36256
      doMarkReferences(this.throttle, mark, from);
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
    if (this.quadrant != null) {
      if (this.quadrant.__mark && -2147483648 != 0) {
        // set_quadrant@12797
      } else {
        // clearReferences@11683
        this.quadrant.clearReferences(mark);
      }
    }
    var __arr = this.systems;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          var __val = null;
        }
        __val = __arr.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (reg9.length <= i) {
              // __expand@84
              reg9.__expand(i);
            }
            reg9.array[i] = null;
          }
          // clearReferences@5562
          __val.clearReferences(mark);
        }
      }
    }
    var __map = this.factions;
    if (__map != null) {
      if (__map == null) {
      } else {
        if (__map. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(__map).hasNext()) {
        var __key = new haxe.iterators.MapKeyValueIterator@12961(__map).next().key;
        __val = new haxe.iterators.MapKeyValueIterator@12961(__map).next().value;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            // remove@535
            continue;
          }
          // clearReferences@6776
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.players;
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
          // clearReferences@7001
          __val.clearReferences(mark);
        }
      }
    }
    if (this.missionManager != null) {
      if (this.missionManager.__mark && -2147483648 != 0) {
        // set_missionManager@12809
      } else {
        // clearReferences@5042
        this.missionManager.clearReferences(mark);
      }
    }
    __arr = this.services;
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
          // clearReferences@5042
          __val.clearReferences(mark);
        }
      }
    }
    // doClearReferences@36257
    var _e = doClearReferences(this.throttle, mark);
    if (_e != this.throttle) {
      // set_throttle@12824
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    // set_systems@12800
    // set_factions@12803
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_players@12806
    // set_gameSpeed@12815
    // set_slowDown@12818
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_services@12821
    // set_throttle@12824
    // set_throttleTime@12827
    // set_globalProduceTimeFactor@12836
    this.lastInstance = 0;
    this.crashUpdate = false;
    this.debugInterpLastUse = 0;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@12951
    doUnserialize(__ctx, this);
  }

  function __net_mark_quadrant(_: st.Quadrant): st.Quadrant {
    if (this.quadrant != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_quadrant(_: st.Quadrant): st.Quadrant {
    if (this.quadrant != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.quadrant = v;
    return v;
  }

  function get_networkPropQuadrant(): Int {
    return 1;
  }

  function __net_mark_systems(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.systems != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_systems(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.systems != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.systems = v;
    return v;
  }

  function get_networkPropSystems(): Int {
    return 2;
  }

  function __net_mark_factions(_: haxe.ds.StringMap): haxe.ds.StringMap {
    if (this.factions != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_factions(_: haxe.ds.StringMap): haxe.ds.StringMap {
    if (this.factions != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.factions = v;
    return v;
  }

  function get_networkPropFactions(): Int {
    return 3;
  }

  function __net_mark_players(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.players != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 4);
      }
    }
    return v;
  }

  function set_players(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.players != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 4);
      }
    }
    this.players = v;
    return v;
  }

  function get_networkPropPlayers(): Int {
    return 4;
  }

  function __net_mark_missionManager(_: st.service.MissionManager): st.service.MissionManager {
    if (this.missionManager != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function set_missionManager(_: st.service.MissionManager): st.service.MissionManager {
    if (this.missionManager != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this.missionManager = v;
    return v;
  }

  function get_networkPropMissionManager(): Int {
    return 5;
  }

  function __net_mark_time(_: Float): Float {
    if (this.time != v) {
    }
    return v;
  }

  function set_time(_: Float): Float {
    if (this.time != v) {
    }
    this.time = v;
    return v;
  }

  function get_networkPropTime(): Int {
    return 6;
  }

  function __net_mark_gameSpeed(_: Float): Float {
    if (this.gameSpeed != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_gameSpeed(_: Float): Float {
    if (this.gameSpeed != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.gameSpeed = v;
    return v;
  }

  function get_networkPropGameSpeed(): Int {
    return 7;
  }

  function __net_mark_slowDown(_: Bool): Bool {
    if (this.slowDown != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    return v;
  }

  function set_slowDown(_: Bool): Bool {
    if (this.slowDown != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    this.slowDown = v;
    return v;
  }

  function get_networkPropSlowDown(): Int {
    return 8;
  }

  function __net_mark_services(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.services != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 9);
      }
    }
    return v;
  }

  function set_services(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.services != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 9);
      }
    }
    this.services = v;
    return v;
  }

  function get_networkPropServices(): Int {
    return 9;
  }

  function __net_mark_throttle(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.throttle, v)) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    return v;
  }

  function set_throttle(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.throttle, v)) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    this.throttle = v;
    return v;
  }

  function get_networkPropThrottle(): Int {
    return 10;
  }

  function __net_mark_throttleTime(_: Float): Float {
    if (this.throttleTime != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    return v;
  }

  function set_throttleTime(_: Float): Float {
    if (this.throttleTime != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    this.throttleTime = v;
    return v;
  }

  function get_networkPropThrottleTime(): Int {
    return 11;
  }

  function __net_mark_worldTimeReference(_: Float): Float {
    if (this.worldTimeReference != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_worldTimeReference(_: Float): Float {
    if (this.worldTimeReference != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.worldTimeReference = v;
    return v;
  }

  function get_networkPropWorldTimeReference(): Int {
    return 12;
  }

  function __net_mark_currentGlobalMessage(_: hxbit.MapData): hxbit.MapData {
    if (this.currentGlobalMessage != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 13);
      }
    }
    return v;
  }

  function set_currentGlobalMessage(_: hxbit.MapData): hxbit.MapData {
    if (this.currentGlobalMessage != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 13);
      }
    }
    this.currentGlobalMessage = v;
    return v;
  }

  function get_networkPropCurrentGlobalMessage(): Int {
    return 13;
  }

  function __net_mark_globalProduceTimeFactor(_: Float): Float {
    if (this.globalProduceTimeFactor != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function set_globalProduceTimeFactor(_: Float): Float {
    if (this.globalProduceTimeFactor != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.globalProduceTimeFactor = v;
    return v;
  }

  function get_networkPropGlobalProduceTimeFactor(): Int {
    return 14;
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
      case 4:
        // networkSetBit@5031
        this.networkSetBit(4);
      case 5:
        // networkSetBit@5031
        this.networkSetBit(5);
      case 6:
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
      case 8:
        // networkSetBit@5031
        this.networkSetBit(8);
      case 9:
        // networkSetBit@5031
        this.networkSetBit(9);
      case 10:
        // networkSetBit@5031
        this.networkSetBit(10);
      case 11:
        // networkSetBit@5031
        this.networkSetBit(11);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
    }
  }

  function adminSyncPrefs() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@12864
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      return;
    }
    // adminSyncPrefs__impl@12767
    this.adminSyncPrefs__impl();
  }

  function adminSaveDB(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@12864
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
      // closure : <none>@41672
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(filename);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    // adminSaveDB__impl@12768
    var _v = this.adminSaveDB__impl(filename);
    if (onResult != null) {
    }
  }

  function adminAlert(kind: <none>, _: other) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@12864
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(msg);
        // set@533
        this.__host.clients.array[0].ctx.usedEnums.set("ui.win.AlertKind", true);
        // doSerialize@36269
        doSerialize(this.__host.clients.array[0].ctx, kind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null));
      }
      return;
    }
    // adminAlert__impl@12769
    this.adminAlert__impl(msg, kind);
  }

  function dispatchAlert(kind: <none>, _: other) {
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
          // addString@5139
          this.__host.clients.array[0].ctx.addString(msg);
          // set@533
          this.__host.clients.array[0].ctx.usedEnums.set("ui.win.AlertKind", true);
          // doSerialize@36269
          doSerialize(this.__host.clients.array[0].ctx, kind);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null));
        }
        return;
      }
    }
    // dispatchAlert__impl@12770
    this.dispatchAlert__impl(msg, kind);
  }

  function adminReloadDB(broadcast: <none>, _: other) {
    broadcast = if (broadcast == null) {
      false;
    } else {
      broadcast;
    };
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@12864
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
        this.__host.clients.array[0].ctx.addString(filename);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(broadcast);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, null));
      }
      return;
    }
    // adminReloadDB__impl@12771
    this.adminReloadDB__impl(filename, broadcast);
  }

  function adminCreateUser(name: <none>, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@12864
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
      // closure : <none>@41673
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(uid);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(name);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // adminCreateUser__impl@12772
    var _v = this.adminCreateUser__impl(uid, name);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminSpawnShips(onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@12864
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
      // closure : <none>@41674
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
        this.__host.clients.array[0].ctx.addInt(count);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>));
      }
      return;
    }
    // adminSpawnShips__impl@12773
    var _v = this.adminSpawnShips__impl(count);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminSetServerDeltaTime(_: Float) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@12766
        if (!this.networkAllow(0, 8, this.__host.self.ownerObject)) {
          // networkGetName@12864
          var fieldName = this.networkGetName(8, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 8);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(deltaTime);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, null));
      }
      if (!this.__host.isAuth) {
        return;
      }
    }
    // adminSetServerDeltaTime__impl@12774
    this.adminSetServerDeltaTime__impl(deltaTime);
  }

  function adminSetSpeed(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 9, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(9, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 9);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(value);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, null));
      }
      return;
    }
    // adminSetSpeed__impl@12775
    this.adminSetSpeed__impl(value);
  }

  function adminSlowDown(_: Bool) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 10, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(10, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 10);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, null)) {
          continue;
        }
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(value);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, null));
      }
      return;
    }
    // adminSlowDown__impl@12776
    this.adminSlowDown__impl(value);
  }

  function adminRecordStats() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 11, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(11, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 11);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 11, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 11, null));
      }
      return;
    }
    // adminRecordStats__impl@12777
    this.adminRecordStats__impl();
  }

  function adminShowStats(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 12, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(12, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 12);
      // closure : <none>@41675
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 12, onResult.<none>.<none>)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 12, onResult.<none>.<none>));
      }
      return;
    }
    // adminShowStats__impl@12778
    var _v = this.adminShowStats__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminEchoBroadcast(_: <none>) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 13, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(13, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 13);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 13, null)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(text);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 13, null));
      }
      return;
    }
    // adminEchoBroadcast__impl@12779
    this.adminEchoBroadcast__impl(text);
  }

  function checkPurity(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 14, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(14, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 14);
      // closure : <none>@41676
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 14, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(name);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 14, onResult.<none>.<none>));
      }
      return;
    }
    // checkPurity__impl@12780
    var _v = this.checkPurity__impl(name);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminRemoveEntities(_: <none>) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 15, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(15, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 15);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 15, null)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(className);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 15, null));
      }
      return;
    }
    // adminRemoveEntities__impl@12781
    this.adminRemoveEntities__impl(className);
  }

  function adminOffsetWorldTime(onResult: Float, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 16, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(16, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 16);
      // closure : <none>@41677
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 16, onResult.<none>.<none>)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(dt);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 16, onResult.<none>.<none>));
      }
      return;
    }
    // adminOffsetWorldTime__impl@12782
    var _v = this.adminOffsetWorldTime__impl(dt);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminExportResources(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 17, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(17, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 17);
      // closure : <none>@41678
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 17, onResult.<none>.<none>)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 17, onResult.<none>.<none>));
      }
      return;
    }
    // adminExportResources__impl@12786
    var _v = this.adminExportResources__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminEvalClose() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 18, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(18, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 18);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 18, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 18, null));
      }
      return;
    }
    // adminEvalClose__impl@12787
    this.adminEvalClose__impl();
  }

  function adminEval(preview: <none>, pointedEntity: Bool, onResult: ent.Entity, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12766
      if (!this.networkAllow(1, 19, this.__host.self.ownerObject)) {
        // networkGetName@12864
        var fieldName = this.networkGetName(19, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 19);
      // closure : <none>@41679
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 19, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(code);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(preview);
        if (pointedEntity == null) {
        }
        if (pointedEntity. == null) {
          pointedEntity. = pointedEntity;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(pointedEntity);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 19, onResult.<none>.<none>));
      }
      return;
    }
    // adminEval__impl@12788
    var _v = this.adminEval__impl(code, preview, pointedEntity);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.quadrant == null) {
      } else {
        if (this.quadrant. == null) {
          this.quadrant. = this.quadrant;
        }
      }
      ctx.input(this.quadrant);
    }
    if (b1 && 4 != 0) {
      if (this.systems == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.systems.length + 1);
        while (this.systems.length > 0) {
          if (this.systems.length <= 0) {
          }
          0++;
          if (this.systems.array[0] == null) {
          }
          if (this.systems.array[0]. == null) {
            this.systems.array[0]. = this.systems.array[0];
          }
          ctx.input(this.systems.array[0]);
        }
      }
    }
    if (b1 && 8 != 0) {
      if (this.factions == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // alloc_array@333
        // <none>@334
        // keys@536
        while (this.factions.keys().hasNext()) {
          // push@64
        }
        // addInt@5121
        ctx.addInt(reg10.length + 1);
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          // addString@5139
          ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
          // get@532
          if (this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]) == null) {
          }
          if (this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]). == null) {
            this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]). = this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]);
          }
          ctx.input(this.factions.get(<none>(alloc_array([missing expr], 0)).array[0]));
        }
      }
    }
    if (b1 && 16 != 0) {
      if (this.players == null) {
      }
      if (this.players.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.players.array.length + 1);
        while (this.players.array.length > 0) {
          if (this.players.array.length <= 0) {
          }
          0++;
          if (this.players.array.array[0] == null) {
          }
          if (this.players.array.array[0]. == null) {
            this.players.array.array[0]. = this.players.array.array[0];
          }
          ctx.input(this.players.array.array[0]);
        }
      }
    }
    if (b1 && 32 != 0) {
      if (this.missionManager == null) {
      } else {
        if (this.missionManager. == null) {
          this.missionManager. = this.missionManager;
        }
      }
      ctx.input(this.missionManager);
    }
    if (b1 && 64 != 0) {
      // addFloat@5124
      ctx.addFloat(this.time);
    }
    if (b1 && 128 != 0) {
      // addFloat@5124
      ctx.addFloat(this.gameSpeed);
    }
    if (b1 && 256 != 0) {
      // addBool@5126
      ctx.addBool(this.slowDown);
    }
    if (b1 && 512 != 0) {
      if (this.services == null) {
      }
      if (this.services.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.services.array.length + 1);
        while (this.services.array.length > 0) {
          if (this.services.array.length <= 0) {
          }
          0++;
          if (this.services.array.array[0] == null) {
          }
          if (this.services.array.array[0]. == null) {
            this.services.array.array[0]. = this.services.array.array[0];
          }
          ctx.input(this.services.array.array[0]);
        }
      }
    }
    if (b1 && 1024 != 0) {
      // set@533
      ctx.usedEnums.set("st.ThrottleMode", true);
      // doSerialize@36253
      doSerialize(ctx, this.throttle);
    }
    if (b1 && 2048 != 0) {
      // addFloat@5124
      ctx.addFloat(this.throttleTime);
    }
    if (b1 && 4096 != 0) {
      // addDouble@5125
      ctx.addDouble(this.worldTimeReference);
    }
    if (b1 && 8192 != 0) {
      if (this.currentGlobalMessage == null) {
      }
      if (this.currentGlobalMessage.map == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // alloc_array@333
        // <none>@334
        // keys@536
        while (this.currentGlobalMessage.map.keys().hasNext()) {
          // push@64
        }
        // addInt@5121
        ctx.addInt(reg10.length + 1);
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          // addString@5139
          ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
          // get@532
          // addString@5139
          ctx.addString(this.currentGlobalMessage.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
        }
      }
    }
    if (b1 && 16384 != 0) {
      // addFloat@5124
      ctx.addFloat(this.globalProduceTimeFactor);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // set_quadrant@12797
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
          var e0 = ctx.usedStructs(ent.$System, ent.$System.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      // set_systems@12800
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        while (ctx.getInt() > 0) {
          ctx.getInt()--;
          // getString@5142
          var k0 = ctx.getString();
          var v0 = ctx.usedStructs(st.$Corpo, st.$Corpo.__clid);
          // set@533
          new haxe.ds.StringMap@137().set(k0, v0);
        }
      }
      // set_factions@12803
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg15++;
          e0 = ctx.usedStructs(st.$Player, st.$Player.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_players@12806
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // set_missionManager@12809
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_time@12812
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_gameSpeed@12815
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_slowDown@12818
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg15++;
          e0 = ctx.usedStructs(st.$GameService, st.$GameService.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_services@12821
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // doUnserialize@36254
      var __e = doUnserialize(ctx);
      // set_throttle@12824
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2048 != 0) {
      this.__host.isSyncingProperty = 11;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_throttleTime@12827
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getDouble@357
      ctx.inPos = ctx.inPos + 8;
      // set_worldTimeReference@12830
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        while (ctx.getInt() > 0) {
          ctx.getInt()--;
          // getString@5142
          k0 = ctx.getString();
          // getString@5142
          v0 = ctx.getString();
          // set@533
          new haxe.ds.StringMap@137().set(k0, v0);
        }
      }
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137() == null) {
        } else {
          if (new haxe.ds.StringMap@137(). == null) {
          }
        }
      }
      // set_currentGlobalMessage@12833
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_globalProduceTimeFactor@12836
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 32766;
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_players@12806
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_services@12821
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminSyncPrefs__impl@12767
        this.adminSyncPrefs__impl();
      case 2:
        var filename = null;
        // getString@5142
        filename = __ctx.getString();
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminSaveDB__impl@12768
        var result = this.adminSaveDB__impl(filename);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 3:
        var msg = null;
        var kind = null;
        // getString@5142
        msg = __ctx.getString();
        // doUnserialize@36270
        var __e = doUnserialize(__ctx);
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminAlert__impl@12769
        this.adminAlert__impl(msg, __e);
      case 4:
        msg = null;
        kind = null;
        // getString@5142
        msg = __ctx.getString();
        // doUnserialize@36270
        __e = doUnserialize(__ctx);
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
        // dispatchAlert__impl@12770
        this.dispatchAlert__impl(msg, __e);
      case 5:
        filename = null;
        var broadcast = null;
        // getString@5142
        filename = __ctx.getString();
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        broadcast = false;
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminReloadDB__impl@12771
        this.adminReloadDB__impl(filename, broadcast);
      case 6:
        var uid = null;
        var name = null;
        // getString@5142
        var v0 = __ctx.getString();
        uid = v0;
        // getString@5142
        name = __ctx.getString();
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminCreateUser__impl@12772
        result = this.adminCreateUser__impl(uid, name);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        if (result == null) {
        } else {
          if (result. == null) {
            result. = result;
          }
        }
        // addKnownRef@5305
        __ctx.addKnownRef(result);
      case 7:
        var count = null;
        // getInt@5133
        count = __ctx.getInt();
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminSpawnShips__impl@12773
        result = this.adminSpawnShips__impl(count);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 8:
        var deltaTime = null;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        deltaTime = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@12766
            if (!this.networkAllow(0, 8, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (this. == null) {
              this. = this;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(this, 8);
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
              if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, null)) {
                continue;
              }
              // addFloat@5124
              this.__host.clients.array[0].ctx.addFloat(deltaTime);
              // endRPC@5264
              this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, null));
            }
          }
        }
        // adminSetServerDeltaTime__impl@12774
        this.adminSetServerDeltaTime__impl(deltaTime);
      case 9:
        var value = null;
        // getFloat@358
        value = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 9, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminSetSpeed__impl@12775
        this.adminSetSpeed__impl(value);
      case 10:
        value = null;
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        value = false;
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 10, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminSlowDown__impl@12776
        this.adminSlowDown__impl(value);
      case 11:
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 11, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminRecordStats__impl@12777
        this.adminRecordStats__impl();
      case 12:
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 12, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminShowStats__impl@12778
        result = this.adminShowStats__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addString@5139
        __ctx.addString(result);
      case 13:
        var text = null;
        // getString@5142
        text = __ctx.getString();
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 13, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminEchoBroadcast__impl@12779
        this.adminEchoBroadcast__impl(text);
      case 14:
        name = null;
        // getString@5142
        name = __ctx.getString();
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 14, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // checkPurity__impl@12780
        result = this.checkPurity__impl(name);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        if (result == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          var fbits = 0;
          if (result.purifiedName != null) {
            fbits = fbits || 1;
          }
          // addInt@5121
          __ctx.addInt(fbits + 1);
          // addBool@5126
          __ctx.addBool(result.isPure);
          if (fbits && 1 != 0) {
            // addString@5139
            __ctx.addString(result.purifiedName);
          }
        }
      case 15:
        var className = null;
        // getString@5142
        className = __ctx.getString();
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 15, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminRemoveEntities__impl@12781
        this.adminRemoveEntities__impl(className);
      case 16:
        var dt = null;
        // getFloat@358
        dt = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 16, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminOffsetWorldTime__impl@12782
        result = this.adminOffsetWorldTime__impl(dt);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 17:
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 17, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminExportResources__impl@12786
        result = this.adminExportResources__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBytes@5140
        __ctx.addBytes(result);
      case 18:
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 18, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminEvalClose__impl@12787
        this.adminEvalClose__impl();
      case 19:
        var code = null;
        var preview = null;
        var pointedEntity = null;
        // getString@5142
        code = __ctx.getString();
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        preview = false;
        // getRef@5162
        pointedEntity = __ctx.getRef(ent.$Entity, ent.$Entity.__clid);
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
            // networkAllow@12766
          }
        }
        if (!this.networkAllow(1, 19, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminEval__impl@12788
        result = this.adminEval__impl(code, preview, pointedEntity);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        if (result == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          fbits = 0;
          if (result.v != null) {
            fbits = fbits || 1;
          }
          // addInt@5121
          __ctx.addInt(fbits + 1);
          // addBool@5126
          __ctx.addBool(result.isError);
          if (fbits && 1 != 0) {
            // addString@5139
            __ctx.addString(result.v);
          }
        }
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PEnum("ui.win.AlertKind");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PEnum("ui.win.AlertKind");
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
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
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
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "isPure", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "purifiedName", opt: false, type: [unknown enum variant]};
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
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = PSerializable("ent.Entity");
    // <none>@334
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "isError", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "v", opt: false, type: [unknown enum variant]};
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
        return "quadrant";
        return "systems";
        return "factions";
        return "players";
        return "missionManager";
        return "time";
        return "gameSpeed";
        return "slowDown";
        return "services";
        return "throttle";
        return "throttleTime";
        return "worldTimeReference";
        return "currentGlobalMessage";
        return "globalProduceTimeFactor";
        return "adminSyncPrefs";
        return "adminSaveDB";
        return "adminAlert";
        return "dispatchAlert";
        return "adminReloadDB";
        return "adminCreateUser";
        return "adminSpawnShips";
        return "adminSetServerDeltaTime";
        return "adminSetSpeed";
        return "adminSlowDown";
        return "adminRecordStats";
        return "adminShowStats";
        return "adminEchoBroadcast";
        return "checkPurity";
        return "adminRemoveEntities";
        return "adminOffsetWorldTime";
        return "adminExportResources";
        return "adminEvalClose";
        return "adminEval";
    }
  }
}

static function <none>(v: hl.types.ArrayObj, _: Dynamic) {
  // string@388
  // push@64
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

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getRef@5162
  _v = reg1.getRef(st.$Player, st.$Player.__clid);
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
  // getString@5142
  _v = reg1.getString();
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
  // getInt@5133
  var fbits = reg1.getInt();
  _v = if (fbits == 0) {
    null;
  } else {
    fbits--;
    var purifiedName_ = null;
    reg7++;
    reg1.inPos = reg7;
    // get@351
    var isPure_ = if (reg1.input.get(reg1.inPos) != 0) {
      true;
    } else {
      false;
    };
    if (fbits && 1 != 0) {
      // getString@5142
      purifiedName_ = reg1.getString();
    }
    {isPure: isPure_, purifiedName: purifiedName_};
  };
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
  // getBytes@5143
  _v = reg1.getBytes();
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
  // getInt@5133
  var fbits = reg1.getInt();
  _v = if (fbits == 0) {
    null;
  } else {
    fbits--;
    var v_ = null;
    reg7++;
    reg1.inPos = reg7;
    // get@351
    var isError_ = if (reg1.input.get(reg1.inPos) != 0) {
      true;
    } else {
      false;
    };
    if (fbits && 1 != 0) {
      // getString@5142
      v_ = reg1.getString();
    }
    {isError: isError_, v: v_};
  };
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

