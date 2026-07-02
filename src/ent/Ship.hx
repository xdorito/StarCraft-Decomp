// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.Ship extends ent.Unit {
  var storage: st.Storage;
  var systems: st.ShipSystems;
  var status: other;
  var validModel: Bool;
  var lastUser: st.Player;
  var thrustControl: Float;
  var speedGear: Int;
  var braking: Bool;
  var boosting: Float;
  var boost: Float;
  var autoThrust: Bool;
  var maxThrust: Float;
  var collisionEffectDuration: Float;
  var strafeX: Float;
  var strafeY: Float;
  var strafeZ: Float;
  var strafeDirX: Float;
  var strafeDirY: Float;
  var strafeDirZ: Float;
  var strafeTargetX: Float;
  var strafeTargetY: Float;
  var strafeTargetZ: Float;
  var strafeBraking: Float;
  var forceX: Float;
  var forceY: Float;
  var forceZ: Float;
  var remainingForceTime: Float;
  var collidedThisFrame: Bool;
  var towingPendingCost: Float;
  var teleportBackLocation: ent.Building;
  var skillLastUseTime: hxbit.MapData;
  var pathToTargetSystem: hl.types.ArrayObj;
  var targetSystem: ent.System;
  var sequence: ent.ux.CinematicSequence;
  var fx: gfx.ShipFxManager;
  var engines: ent.ux.ship.EngineController;
  var lights: ent.ux.ship.LightsController;
  var ftlShield: gfx.FtlShield;
  var prevSpeed: Float;
  var landedPos: h3d.VectorImpl;
  var landedLevitateOffset: h3d.VectorImpl;
  var landingPoints: hl.types.ArrayObj;
  var timeSinceLastAsteroidHit: Float;
  var asteroidHits: hl.types.ArrayObj;
  var wasOuterSpace: Bool;
  var wasNearOuterSpace: Bool;
  var clientLastLocationId: Int;
  var onBoardSmelter: logic.OnBoardCrafter;
  var needsBatcherUpdate: Bool;
  var : other;
  static var serverUpdate__x_34068: shiro.debug.GenWatchObj;
  static var serverUpdate__y_34115: shiro.debug.GenWatchObj;
  static var serverUpdate__z_34162: shiro.debug.GenWatchObj;
  static var __clid: Int;

  static function checkPlayerTravelTo(ship: ent.Ship, to: ent.System, withPathway: other): other {
    withPathway = if (withPathway == null) {
      false;
    } else {
      withPathway;
    };
    if (ship != null) {
    }
    if (to == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // isOverweight@9074
    if (ship.isOverweight()) {
      return InvalidAction("Travel", "Overweight", null);
    }
    if (!withPathway) {
      if (ship.cinematicSystem != null) {
      }
      // canReachFTL@5554
      if (!to.canReachFTL(ship.currentSystem)) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
      if (ship.cinematicSystem != null) {
      }
      if (to == ship.currentSystem) {
        // isOuterSpace@9112
        if (!ship.isOuterSpace(null)) {
          return InvalidAction("GenericMessage", "OperationFailed", null);
        }
      }
    }
    if (ship.lastUser != null) {
    }
    var player = if (null == ship) {
      ship.lastUser;
    } else {
      null;
    };
    if (player == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // getModule@10905
    var mod = ship.modules.getModule("Travel");
    if (mod == null) {
      return InvalidAction("Travel", "NoFTLEngine", null);
    }
    // hasActiveItem@10707
    if (!mod.hasActiveItem()) {
      return InvalidAction("Travel", "NoFTLActive", null);
    }
    if (!withPathway) {
      // checkSystemTravelTo@11040
      var error = checkSystemTravelTo(player, to);
      if (error != null) {
        return error;
      }
      if (ship.planet != null) {
        return InvalidAction("Travel", "NoFTLOrbit", null);
      }
    }
    return null;
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.Ship) {
    if (__ctx.visibilityGroups && 2 != 0) {
      // set_storage@9124
    } else {
      // set_storage@9124
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // set_systems@9127
    } else {
      // set_systems@9127
    }
    // doUnserialize@23500
    var __e = doUnserialize(__ctx);
    // set_status@9130
    reg4++;
    __ctx.inPos = reg4;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_validModel@9133
    // set_lastUser@9136
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_maxThrust@9020
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_collisionEffectDuration@9141
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_strafeDirX@9144
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_strafeDirY@9147
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_strafeDirZ@9150
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_strafeBraking@9153
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_forceX@9156
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_forceY@9159
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_forceZ@9162
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_remainingForceTime@9165
    reg4++;
    __ctx.inPos = reg4;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_collidedThisFrame@9168
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_towingPendingCost@9171
    // set_teleportBackLocation@9174
    if (__ctx.visibilityGroups && 2 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        while (__ctx.getInt() > 0) {
          __ctx.getInt()--;
          // getString@5142
          var k0 = __ctx.getString();
          // getFloat@358
          var v0 = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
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
      // set_skillLastUseTime@9177
    } else {
      // set_skillLastUseTime@9177
    }
    // set_targetSystem@9180
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.Ship) {
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.storage == null) {
      } else {
        if (__this.storage. == null) {
          __this.storage. = __this.storage;
        }
      }
      __ctx.input(__this.storage);
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.systems == null) {
      } else {
        if (__this.systems. == null) {
          __this.systems. = __this.systems;
        }
      }
      __ctx.input(__this.systems);
    }
    // set@533
    __ctx.usedEnums.set("ent.ShipStatus", true);
    // doSerialize@23499
    doSerialize(__ctx, __this.status);
    // addBool@5126
    __ctx.addBool(__this.validModel);
    if (__this.lastUser == null) {
    } else {
      if (__this.lastUser. == null) {
        __this.lastUser. = __this.lastUser;
      }
    }
    __ctx.input(__this.lastUser);
    // addFloat@5124
    __ctx.addFloat(__this.maxThrust);
    // addFloat@5124
    __ctx.addFloat(__this.collisionEffectDuration);
    // addFloat@5124
    __ctx.addFloat(__this.strafeDirX);
    // addFloat@5124
    __ctx.addFloat(__this.strafeDirY);
    // addFloat@5124
    __ctx.addFloat(__this.strafeDirZ);
    // addFloat@5124
    __ctx.addFloat(__this.strafeBraking);
    // addFloat@5124
    __ctx.addFloat(__this.forceX);
    // addFloat@5124
    __ctx.addFloat(__this.forceY);
    // addFloat@5124
    __ctx.addFloat(__this.forceZ);
    // addFloat@5124
    __ctx.addFloat(__this.remainingForceTime);
    // addBool@5126
    __ctx.addBool(__this.collidedThisFrame);
    // addFloat@5124
    __ctx.addFloat(__this.towingPendingCost);
    if (__this.teleportBackLocation == null) {
    } else {
      if (__this.teleportBackLocation. == null) {
        __this.teleportBackLocation. = __this.teleportBackLocation;
      }
    }
    __ctx.input(__this.teleportBackLocation);
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.skillLastUseTime == null) {
      }
      if (__this.skillLastUseTime.map == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // alloc_array@333
        // <none>@334
        // keys@536
        while (__this.skillLastUseTime.map.keys().hasNext()) {
          // push@64
        }
        // addInt@5121
        __ctx.addInt(reg23.length + 1);
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          // addString@5139
          __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
          // get@532
          // addFloat@5124
          __ctx.addFloat(__this.skillLastUseTime.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
        }
      }
    }
    if (__this.targetSystem == null) {
    } else {
      if (__this.targetSystem. == null) {
        __this.targetSystem. = __this.targetSystem;
      }
    }
    __ctx.input(__this.targetSystem);
  }

  static function __constructor__(modelKind: ent.Ship, player: other, system: st.Player, onCreate: ent.System, equipmentStates: Function, _: haxe.ds.IntMap) {
    this.needsBatcherUpdate = true;
    this.clientLastLocationId = 0;
    // alloc_array@333
    // <none>@334
    this.asteroidHits = <none>(alloc_array([missing expr], 0));
    this.timeSinceLastAsteroidHit = 0;
    this.towingPendingCost = 0;
    this.collidedThisFrame = false;
    this.remainingForceTime = 0;
    this.collisionEffectDuration = 0;
    this.thrustControl = 1;
    this.validModel = true;
    this.systems = null;
    this.storage = null;
    // set_lastUser@9136
    // set_status@9130
    this.databaseFlags = this.databaseFlags || 1024;
    // __constructor__@8985
    __constructor__(this, modelKind, player.selfCorpo, system, equipmentStates);
    // set_systems@9127
    // get_owner@8835
    // push@64
    if (this.get_owner().ownedShips.obj != null) {
    }
    onCreate(this);
    // getClass@15771
    if (getClass(this) == ent.$Ship) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function checkSystemTravelTo(player: st.Player, to: ent.System): other {
    if (to.sector.inf.props.requirements != null) {
      while (to.sector.inf.props.requirements.length > 0) {
        reg7++;
        if (to.sector.inf.props.requirements.length <= 0) {
          var r = null;
        }
        r = to.sector.inf.props.requirements.array[0];
        var reduction = 0;
        if (r.attribute == "Exploration") {
          if (player.currentShip != null) {
            // getAttribute@8863
          }
          reduction = null;
        }
        // getAttributeLevel@11332
        return RequiredAttribute(r.attribute, r.level);
      }
    }
    return null;
  }

  function setSystemTarget(_: ent.System) {
    // isMine@9032
    if (!this.isMine()) {
      return;
    }
    // netSetTargetSystem@9183
    this.netSetTargetSystem(s);
  }

  function netSetTargetSystem__impl(_: ent.System) {
    // set_targetSystem@9180
  }

  function get_statusAccess(): other {
    return this.status;
  }

  function isCurrentServer(): Bool {
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
    } else {
      if (this.cinematicSystem != null) {
      }
    }
    if (!this.currentSystem.<field22>()) {
    }
    if (this.databaseFlags && 1024 == 0) {
    }
    return true;
  }

  function clientAuthority(_: st.Player): Bool {
    if (this.status == null) {
      return false;
    }
    if (player != null) {
      // allowAccess@9059
      if (!this.allowAccess(player)) {
        return false;
      }
    }
    switch (this.status.constructorIndex) {
      case 0:
        if (player != null) {
          if (this.lastUser != null) {
          }
          if (null == this) {
          }
          if (null == player) {
          }
          return false;
        }
        return true;
        if (this.lastUser != null) {
        }
        if (null == this) {
        }
        if (null == null) {
        }
        return false;
        var p = this.status.0;
        var landingPad = this.status.1;
        if (p != null) {
          if (landingPad != null) {
            if (this.lastUser != null) {
            }
            if (null == this) {
            }
            if (null == null) {
            }
            return false;
          }
        }
        return false;
    }
    return false;
  }

  function executeLocalRPC(_: Int): Bool {
    // networkGetName@9215
    var rpcName = this.networkGetName(rpcId, true);
    if (rpcName == "onModelChanged") {
      return true;
    }
    if (rpcName == "onDockTo") {
      if (this.cinematicSystem != null) {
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
      if (this.currentSystem == get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem) {
        if (this.inWorldDistance > 0) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
          }
          // rawDistance@5420
        }
      }
    }
    if (false) {
      return true;
    }
    if (rpcName == "onUndockFrom") {
      if (this.cinematicSystem != null) {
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
      if (this.currentSystem == get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.persona.location.constructorIndex == 1) {
        }
      }
      if (false) {
        return true;
      }
    }
    // executeLocalRPC@5364
    return this.executeLocalRPC(rpcId);
  }

  function isInWorld(): Bool {
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == get_value(st.$State.CURRENT_MODE).0.me) {
      return true;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.solo) {
      // get_owner@8835
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.get_owner() != get_value(st.$State.CURRENT_MODE).0.me.selfCorpo) {
      }
    }
    if (false) {
      return false;
    }
    // get_owner@8835
    if (this.get_owner().singlePlayer != null) {
    }
    if (null) {
      // get_owner@8835
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.get_owner() != get_value(st.$State.CURRENT_MODE).0.me.selfCorpo) {
      }
    }
    if (false) {
      return false;
    }
    if (this.status == [unknown enum variant]) {
      if (this.lastUser != null) {
      }
      if (null == this) {
      }
      if (null != null) {
      }
    }
    if (false) {
      if (this.lastUser != null) {
      }
      if (null == this) {
      }
    }
    if (false) {
      return false;
    }
    if (this.sequence != null) {
      return true;
    }
    // isInWorld@5363
    return this.isInWorld();
  }

  function getName(): <none> {
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
      // getName@6895
    }
    if (null != null) {
      return null;
    }
    // getName@8884
    return this.getName();
  }

  function set_currentSystem(_: ent.System): ent.System {
    // set_currentSystem@8729
    if (this.lastUser != null) {
    }
    if (null == this) {
      if (this.lastUser != null) {
        // onSystemChanged@6971
        this.lastUser.onSystemChanged();
      }
    }
    return s;
  }

  function setStatus(_: other): other {
    if (this.status.constructorIndex == 1) {
      var b = this.status.0;
      var access = this.status.1;
      // check@14
      var st = if (ent.b.$Station.check(b)) {
        b;
      } else {
        null;
      };
      if (st != null) {
        // freeSlot@9486
        if (!st.freeSlot(this, access)) {
          if (this.lastUser != null) {
          }
          if (!null) {
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Failed to free slot");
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
            logError("spacecraft", getVersion(), "Failed to free slot", false, new dynobj@10325(), null, null);
          }
        }
      }
    }
    // changeLocationId@8742
    this.changeLocationId();
    // set_status@9130
    if (this.status.constructorIndex == 1) {
      b = this.status.0;
      access = this.status.1;
      // check@14
      st = if (ent.b.$Station.check(b)) {
        b;
      } else {
        null;
      };
      if (st != null) {
        if (access.room && 63 == 61) {
          // isCurrentServer@5430
        }
        if (st.isCurrentServer()) {
          // get_value@15807
          switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
            case 0:
            case 1:
          }
          // getService@12765
          // playerDock@16898
          playerDock(get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$ShipPersona), this.lastUser, st, access.room >> 8 && 255, null);
        } else {
          // getRoomInstance@9453
          // set_instanceID@5367
          // isCurrentServer@5430
          if (st.isCurrentServer()) {
            // assignSlot@9479
            if (!st.assignSlot(this, access)) {
              // __add__@21
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 101;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace("[ERROR] " + "Failed to assign slot");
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
              logError("spacecraft", getVersion(), "Failed to assign slot", false, new dynobj@10325(), null, null);
            }
          }
        }
      }
    } else {
      // set_instanceID@5367
    }
    if (this.status != [unknown enum variant]) {
      // stop@9004
      this.stop();
      if (this.toolTarget != null) {
        this.toolTarget = null;
      }
    }
    // syncServerRegularUpdate@5087
    this.syncServerRegularUpdate();
    return this.status;
  }

  function getStatus(): other {
    return this.status;
  }

  function get_currentUser(): st.Player {
    if (this.lastUser != null) {
    }
    if (null == this) {
      return this.lastUser;
    }
    return null;
  }

  function onCdbReload() {
    // calcStats@10816
    this.stats.calcStats();
    if (this.systems != null) {
      // refreshStats@10608
      this.systems.refreshStats();
    }
  }

  function init() {
    // init@8853
    this.init();
    this.prevSpeed = this.maxSpeed * this.thrust;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // setStatus@8995
      // set_maxThrust@9020
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      this.onBoardSmelter = new logic.OnBoardCrafter@1226(this);
      switch (this.status.constructorIndex) {
        case 1:
          this.__host = null;
          // anchorTo@9053
          this.anchorTo();
          this.__host = this.__host;
        case 2:
          if (this.status.0 != null) {
            if (this.status.1 == null) {
              this.landedPos = new h3d.VectorImpl@664(this.x, this.y, this.z);
              this.landedLevitateOffset = new h3d.VectorImpl@664(0, 0, 0);
            }
          }
      }
    }
  }

  function serverResetData() {
    if (this.status.constructorIndex == 1) {
      var sta = this.status.0;
      var access = this.status.1;
      // isCurrentServer@5430
      if (sta.isCurrentServer()) {
        if (access.room && 63 == 61) {
          this.stateFlags = this.stateFlags && -3;
        }
      }
    }
  }

  function initCullingCollider(_: h3d.scene.Object) {
    // closure : <none>@23501
    // recursiveInitCullingCollider@5383
    this.recursiveInitCullingCollider(o, (c: h3d.scene.Object) -> {
      // isOfType@387
      return !isOfType(c, h3d.scene.pbr.$Light);
    });
  }

  function updatePosition(y: Float, z: Float, _: Float): Bool {
    if (this.sequence == null) {
      // updatePosition@8709
      return true;
    }
    return false;
  }

  function update(_: Float) {
    // update@8902
    reg2.update(dt);
    if (this.needsBatcherUpdate) {
      // getBounds@8900
      // batch@23363
      this.obj.batch(reg2.getBounds(null));
      this.needsBatcherUpdate = false;
    }
    if (this.lastUser != null) {
    }
    if (null == reg2) {
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == get_value(st.$State.CURRENT_MODE).0.me) {
      // updateMaxThrust@9021
      reg2.updateMaxThrust(dt);
    }
    this.boost = this.boosting;
    this.boost = this.boost - dt;
    if (this.planet == null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // hasDisplayResources@12248
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // clearResources@12250
      get_value(st.$State.CURRENT_MODE).0.discovery.clearResources();
    }
    // isOverweight@9074
    if (reg2.isOverweight()) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (null == null) {
      } else {
        // closure : <none>@15766
      }
      // getWindow@13701
      if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Intercom, null.<none>) == null) {
      }
    }
    if (false) {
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
      // getKeyCode@4949
      // closure : <none>@23502
      // warnSkill@13740
    }
    if (this.sequence != null) {
      // update@9416
      this.sequence.update(dt);
      if (this.sequence.ended) {
        this.sequence = null;
      }
    }
    if (this.systems != null) {
      // update@10611
      this.systems.update(dt);
    }
    if (this.engines != null) {
      // update@9359
      this.engines.update(dt);
    }
    this.prevSpeed = this.maxSpeed * this.thrust;
    if (this.lights != null) {
      // update@9251
      this.lights.update(dt);
    }
    if (this.fx != null) {
      // update@9373
      this.fx.update(dt);
    }
    // clientUpdateAsteroidFieldDamage@9110
    reg2.clientUpdateAsteroidFieldDamage(dt);
    if (this.lastUser != null) {
    }
    if (null == reg2) {
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == get_value(st.$State.CURRENT_MODE).0.me) {
      // isOuterSpace@9112
      var outerSpace = reg2.isOuterSpace(null);
      if (this.wasOuterSpace != outerSpace) {
        this.wasOuterSpace = outerSpace;
        if (this.cinematicSystem != null) {
        }
        // initInteractive@5395
        this.currentSystem.initInteractive();
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // hasSkill@13875
      if (!get_value(st.$State.CURRENT_MODE).0.ui.skillBar.hasSkill("Travel")) {
        var margin = $Const.OuterSpaceIntercomWarningDistance;
        // isOuterSpace@9112
        var near = reg2.isOuterSpace(-margin);
        if (near) {
          if (!this.wasNearOuterSpace) {
            this.__host = null;
            // stop@9004
            reg2.stop();
            this.__host = this.__host;
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            } else {
              // thrown@23
              throw thrown("Can't access game on server")
            }
            // playIntercom@13745
            var aimPos = new h3d.VectorImpl@664(0, 0, 0);
            if (this.cinematicSystem != null) {
            }
            if (this.currentSystem.planets.array.length > 0) {
              if (this.cinematicSystem != null) {
              }
              if (this.currentSystem.planets == null) {
              }
              while (this.currentSystem.planets.array.length > 0) {
                reg19++;
                if (this.currentSystem.planets.array.length <= 0) {
                  var planet = null;
                }
                planet = this.currentSystem.planets.array.array[0];
                aimPos = new h3d.VectorImpl@664(aimPos.x + planet.x, aimPos.y + planet.y, aimPos.z + planet.z);
              }
              if (this.cinematicSystem != null) {
              }
              aimPos.x = aimPos.x * 1 / this.currentSystem.planets.array.length;
              aimPos.y = aimPos.y * 1 / this.currentSystem.planets.array.length;
              aimPos.z = aimPos.z * 1 / this.currentSystem.planets.array.length;
            }
            var turnBackDistance = $Const.OuterSpaceTurnBackDistance;
            var pos = new h3d.VectorImpl@664(this.x, this.y, this.z);
          } else {
            // math_sqrt@15808
          }
          var dstDir = new h3d.VectorImpl@664(aimPos.x - pos.x * 1 / math_sqrt(0), aimPos.y - pos.y * 1 / math_sqrt(0), aimPos.z - pos.z * 1 / math_sqrt(0));
          var dstPos = new h3d.VectorImpl@664(pos.x + dstDir.x * turnBackDistance, pos.y + dstDir.y * turnBackDistance, pos.z + dstDir.z * turnBackDistance);
          this.sequence = new ent.ux.seq.GoFromToSequence@15365(reg2, pos, dstPos, dstDir, $Const.OuterSpaceTurnBackDuration);
        }
        this.wasNearOuterSpace = near;
      }
      if (this.clientLastLocationId != this.locationId) {
        this.clientLastLocationId = this.locationId;
        var shipObj = if (near) {
          this.obj;
        } else {
          null;
        };
        if (shipObj != null) {
          while (shipObj.trails.length > 0) {
            if (shipObj.trails.length <= 0) {
              var trail = null;
            }
            trail = shipObj.trails.array[0];
            0++;
          }
        }
      }
      if (this.onBoardSmelter != null) {
      }
    }
    switch (this.status.constructorIndex) {
      case 1:
        if (this.lastUser != null) {
        }
        if (null == reg2) {
        }
        if (null == null) {
        }
      case 2:
        planet = this.status.0;
        var landingPad = this.status.1;
        if (planet != null) {
          if (landingPad == null) {
            if (this.landedPos != null) {
              var freq = $Const.Landing_LevitateFrequency;
              var amp = $Const.Landing_LevitateAxisAmplitude;
              var offsetTime = this.landedPos.x + this.landedPos.y + sys_time();
              if (amp.length <= 0) {
              }
              if (amp.length <= 1) {
              }
              if (amp.length <= 2) {
              }
              if (amp.length <= 2) {
              }
              this.__host = null;
              this.__host = this.__host;
            }
          }
        }
        if (planet != null) {
          if (this.lastUser != null) {
          }
          if (null == reg2) {
          }
          if (null == null) {
          }
        }
        if (false) {
        }
    }
  }

  function stop() {
    // stop@8749
    this.stop();
    // set_thrust@8726
    // clearForce@9009
    this.clearForce();
    this.strafeZ = 0;
    this.strafeY = 0;
    this.strafeX = 0;
    // set_strafeDirX@9144
    // set_strafeDirY@9147
    // set_strafeDirZ@9150
    this.strafeTargetZ = 0;
    this.strafeTargetY = 0;
    this.strafeTargetX = 0;
  }

  function getVelocity(): h3d.VectorImpl {
    // getVelocity@8735
    var baseVelocity = this.getVelocity();
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    if (this.strafeX == 0) {
      if (this.strafeY == 0) {
      }
    }
    if (this.strafeZ != 0) {
      _this.x = this.strafeX * $Const.NANOPARSEC_TO_DISTANCE;
      _this.y = this.strafeY * $Const.NANOPARSEC_TO_DISTANCE;
      _this.z = this.strafeZ * $Const.NANOPARSEC_TO_DISTANCE;
      var q = new h3d.Quat@656(null, null, null, null);
      q = new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), [missing expr]);
      // toMatrix@4363
      _this.x = _this.x * q.toMatrix(null)._11 + _this.y * q.toMatrix(null)._21 + _this.z * q.toMatrix(null)._31;
      _this.y = _this.x * q.toMatrix(null)._12 + _this.y * q.toMatrix(null)._22 + _this.z * q.toMatrix(null)._32;
      _this.z = _this.x * q.toMatrix(null)._13 + _this.y * q.toMatrix(null)._23 + _this.z * q.toMatrix(null)._33;
    }
    var dot = baseVelocity.x * _this.x + baseVelocity.y * _this.y + baseVelocity.z * _this.z;
    var baseSpeedSq = baseVelocity.x * baseVelocity.x + baseVelocity.y * baseVelocity.y + baseVelocity.z * baseVelocity.z;
    var strafeSpeedSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var det = dot * dot - baseSpeedSq * strafeSpeedSq - baseSpeedSq;
    // math_sqrt@15808
    var k = -dot + math_sqrt(det) / baseSpeedSq;
    baseVelocity.x = baseVelocity.x * k;
    baseVelocity.y = baseVelocity.y * k;
    baseVelocity.z = baseVelocity.z * k;
    var collisionForce = new h3d.VectorImpl@664(0, 0, 0);
    var ratio = 0;
    ratio = 1;
    ratio = this.remainingForceTime / $Const.ShipCollisionForceDuration;
    var force = ratio * $Const.NANOPARSEC_TO_DISTANCE;
    collisionForce.x = this.forceX * force;
    collisionForce.y = this.forceY * force;
    collisionForce.z = this.forceZ * force;
    if (this.collidedThisFrame) {
      return collisionForce;
    }
    return new h3d.VectorImpl@664(baseVelocity.x + _this.x + collisionForce.x, baseVelocity.y + _this.y + collisionForce.y, baseVelocity.z + _this.z + collisionForce.z);
  }

  function alignToLocalUp(_: Float) {
    var _this.x = this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY;
    var _this.y = this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ;
    var _this.z = this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX;
    // getLocalUp@5499
    var targetUp = this.getLocalUp();
    var targetFwd.x = _this.y * targetUp.z - _this.z * targetUp.y;
    var targetFwd.y = _this.z * targetUp.x - _this.x * targetUp.z;
    var targetFwd.z = _this.x * targetUp.y - _this.y * targetUp.x;
    var k = 0.01;
    // math_pow@620
    var rotX = this.rotateX + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * targetFwd.x - this.rotateX;
    // math_pow@620
    var rotY = this.rotateY + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * targetFwd.y - this.rotateY;
    // math_pow@620
    var rotZ = this.rotateZ + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * targetFwd.z - this.rotateZ;
    // math_pow@620
    var rotUpX = this.rotateUpX + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * targetUp.x - this.rotateUpX;
    // math_pow@620
    var rotUpY = this.rotateUpY + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * targetUp.y - this.rotateUpY;
    // math_pow@620
    var rotUpZ = this.rotateUpZ + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * targetUp.z - this.rotateUpZ;
    // math_pow@620
    var tx = this.tiltX + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * 0 - this.tiltX;
    // math_pow@620
    var ty = this.tiltY + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * 0 - this.tiltY;
    this.__host = null;
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
    if (this.tiltX != tx) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.tiltX = tx;
    if (this.tiltY != ty) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.tiltY = ty;
    this.__host = this.__host;
  }

  function applyCollisionForce(_: h3d.VectorImpl) {
    // set_forceX@9156
    // set_forceY@9159
    // set_forceZ@9162
    // set_remainingForceTime@9165
    // set_collidedThisFrame@9168
  }

  function hasLineOfSight(ignoredPlanet: ent.SpaceObject, _: ent.Planet): Bool {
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
    var _this.x = get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.x - get_value(st.$State.CURRENT_MODE).0.s3d.x;
    var _this.y = get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.y - get_value(st.$State.CURRENT_MODE).0.s3d.y;
    var _this.z = get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.z - get_value(st.$State.CURRENT_MODE).0.s3d.z;
    // isOfType@387
    if (isOfType(to, ent.$System)) {
    }
    if (this.cinematicSystem != null) {
    }
    // isOfType@387
    if (isOfType(this.currentSystem, ent.$System)) {
    }
    var toPos.x = new h3d.VectorImpl@664(to.x + to.<field45>().x, to.y + to.<field45>().y, to.z + to.<field45>().z).x - new h3d.VectorImpl@664(this.currentSystem.x + this.currentSystem.planets().x, this.currentSystem.y + this.currentSystem.planets().y, this.currentSystem.z + this.currentSystem.planets().z).x;
    var toPos.y = new h3d.VectorImpl@664(to.x + to.<field45>().x, to.y + to.<field45>().y, to.z + to.<field45>().z).y - new h3d.VectorImpl@664(this.currentSystem.x + this.currentSystem.planets().x, this.currentSystem.y + this.currentSystem.planets().y, this.currentSystem.z + this.currentSystem.planets().z).y;
    var toPos.z = new h3d.VectorImpl@664(to.x + to.<field45>().x, to.y + to.<field45>().y, to.z + to.<field45>().z).z - new h3d.VectorImpl@664(this.currentSystem.x + this.currentSystem.planets().x, this.currentSystem.y + this.currentSystem.planets().y, this.currentSystem.z + this.currentSystem.planets().z).z;
    var rayLenSq = toPos.x - _this.x * toPos.x - _this.x + toPos.y - _this.y * toPos.y - _this.y + toPos.z - _this.z * toPos.z - _this.z;
    new h3d.col.Ray@1406().px = _this.x;
    new h3d.col.Ray@1406().py = _this.y;
    new h3d.col.Ray@1406().pz = _this.z;
    new h3d.col.Ray@1406().lx = toPos.x - _this.x;
    new h3d.col.Ray@1406().ly = toPos.y - _this.y;
    new h3d.col.Ray@1406().lz = toPos.z - _this.z;
    // normalize@7425
    new h3d.col.Ray@1406().normalize();
    var ray = new h3d.col.Ray@1406();
    // check@14
    var building = if (ent.$Building.check(to)) {
      to;
    } else {
      null;
    };
    if (this.cinematicSystem != null) {
    }
    if (this.currentSystem.planets == null) {
    }
    while (this.currentSystem.planets.array.length > 0) {
      reg10++;
      if (this.currentSystem.planets.array.length <= 0) {
        var planet = null;
      }
      planet = this.currentSystem.planets.array.array[0];
      if (planet == ignoredPlanet) {
        continue;
      }
      if (planet != to) {
        // getSize@7218
        // math_sqrt@15808
      }
      if (false) {
        _this.x = planet.x;
        _this.y = planet.y;
        _this.z = planet.z;
        if (building != null) {
          if (building.planet == planet) {
            var buildingPos.x = building.x;
            var buildingPos.y = building.y;
            var buildingPos.z = building.z;
            _this.x = buildingPos.x - _this.x;
            _this.y = buildingPos.y - _this.y;
            _this.z = buildingPos.z - _this.z;
            var buildingToMe.x = _this.x - buildingPos.x;
            var buildingToMe.y = _this.y - buildingPos.y;
            var buildingToMe.z = _this.z - buildingPos.z;
            var dp = _this.x * buildingToMe.x + _this.y * buildingToMe.y + _this.z * buildingToMe.z;
            return false;
          }
        }
        var ds = _this.x - _this.x * _this.x - _this.x + _this.y - _this.y * _this.y - _this.y + _this.z - _this.z * _this.z - _this.z;
        return false;
      }
    }
    return true;
  }

  function clearForce() {
    // set_remainingForceTime@9165
    // set_forceZ@9162
    // set_forceY@9159
    // set_forceX@9156
  }

  function strafe(braking: other, _: Float): Bool {
    // isNearlyZero@17607
    if (isNearlyZero(dir.x - this.strafeDirX, null)) {
      // isNearlyZero@17607
      if (isNearlyZero(dir.y - this.strafeDirY, null)) {
        // isNearlyZero@17607
        if (isNearlyZero(dir.z - this.strafeDirZ, null)) {
          // isNearlyZero@17607
          if (isNearlyZero(braking - this.strafeBraking, null)) {
            return false;
          }
        }
      }
    }
    // _strafe@9184
    this._strafe(this.locationId, dir, braking);
    return true;
  }

  function _strafe__impl(dir: Int, braking: other, _: Float) {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(29)) {
      return;
    }
    if (this.locationId != loc) {
      return;
    }
    this.__host = null;
    // set_strafeDirX@9144
    // set_strafeDirY@9147
    // set_strafeDirZ@9150
    // set_strafeBraking@9153
    this.__host = this.__host;
  }

  function get_strafeThrust(): Float {
    // math_sqrt@15808
    return math_sqrt(this.strafeX * this.strafeX + this.strafeY * this.strafeY + this.strafeZ * this.strafeZ);
  }

  function getFlightRadarRange(): Float {
    return $Const.ShipRadarDetectDistance;
  }

  function canBoost(): Bool {
    return false;
  }

  function hasTag(_: <none>): Bool {
    while (this.modules._modules.length > 0) {
      if (this.modules._modules.length <= 0) {
        var module = null;
      }
      module = this.modules._modules.array[0];
      0++;
      // hasTag@10726
      if (module.hasTag(t)) {
        return true;
      }
    }
    return false;
  }

  function getNosePosition(): h3d.VectorImpl {
    if (this.model.size != null) {
    }
    return new h3d.VectorImpl@664(null / 2, 0, 0);
  }

  function getBackPosition(): h3d.VectorImpl {
    if (this.model.size != null) {
    }
    return new h3d.VectorImpl@664(-null / 2, 0, 0);
  }

  function getGearPosition(): h3d.VectorImpl {
    if (this.model.size != null) {
    }
    return new h3d.VectorImpl@664(0, 0, -null / 2);
  }

  function onRemove() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // get_owner@8835
      if (this.get_owner() != null) {
        // get_owner@8835
        // remove@74
        if (this.get_owner().ownedShips.array.remove(this)) {
          if (this.get_owner().ownedShips.obj != null) {
          }
        }
      }
      if (this.status.constructorIndex == 2) {
        // remove@74
        if (this.status.0.emptyShips.array.remove(this)) {
          if (this.status.0.emptyShips.obj != null) {
          }
        }
      }
    }
    // onRemove@8859
    this.onRemove();
  }

  function set_maxThrust(_: Float): Float {
    // math_isnan@622
    if (math_isnan(v)) {
      // thrown@23
      throw thrown("assert")
    }
    if (this.maxThrust != v) {
      // networkSetBit@5031
      this.networkSetBit(31);
    }
    this.maxThrust = v;
    return this.maxThrust;
  }

  function updateMaxThrust(_: Float) {
    var targetThrust = this.maxThrust;
    targetThrust = targetThrust + $Const.ShipMaxThrust.max - targetThrust * this.boost;
    // isOverweight@9074
    var overweight = if (this.isOverweight()) {
      $Const.ShipMaxThrustOverweight;
    } else {
      1;
    };
    targetThrust = overweight;
    var lowPower = $Const.ShipMaxThrustLowPower;
    lowPower = 1;
    targetThrust = lowPower;
    // math_pow@620
    this.thrustControl = this.thrustControl + 1 - math_pow(1 - $Const.ShipMaxThrustControlLag, dt * hxd.$Timer.wantedFPS) * targetThrust - this.thrustControl;
  }

  function setMaxThrust__impl(_: Float) {
    // set_maxThrust@9020
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    if (op == 2) {
      var p = client;
      if (p != null) {
        // allowAccess@9059
        if (this.allowAccess(p)) {
          if (p.currentShip != this) {
          }
          if (p.currentShip == null) {
          }
        }
      }
      if (this.lastUser == p) {
      }
      return false;
    }
    // networkAllow@5488
    return this.networkAllow(op, propId, client);
  }

  function onPlanetCrashed__impl() {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(31)) {
      return;
    }
    this.__host = null;
    // getSnappedTerrainPositionFromPos@22218
    // getNormal@23509
    // getLocalUp@5499
    // _setPosOrient@8809
    this._setPosOrient(this.locationId, {qw: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().z - this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().y, this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().x - this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().z, this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().y - this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().x), getNormal(getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, null), this.planet)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().z - this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().y, this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().x - this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().z, this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().y - this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().x), getNormal(getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, null), this.planet)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().z - this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().y, this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().x - this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().z, this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().y - this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().x), getNormal(getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, null), this.planet)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().z - this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().y, this.rotateUpX * this.rotateY - this.rotateUpY * this.rotateX * this.getLocalUp().x - this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().z, this.rotateUpY * this.rotateZ - this.rotateUpZ * this.rotateY * this.getLocalUp().y - this.rotateUpZ * this.rotateX - this.rotateUpX * this.rotateZ * this.getLocalUp().x), getNormal(getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, null), this.planet)).z, x: getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, null).x, y: getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, null).y, z: getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, null).z});
    // changeLocationId@8742
    this.changeLocationId();
    if (this.obj.children.length <= 0) {
    }
    while (this.obj.children.array[0].children.length > 0) {
      reg42++;
      if (this.obj.children.array[0].children.length <= 0) {
      }
      // srand@20919
      // srand@20919
      // srand@20919
      if (this.obj.children.array[0].children.array[0].x != this.obj.children.array[0].children.array[0].x + srand(null) * 0.1) {
        if (true) {
          this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags || 1;
        }
        this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags && 1 ^ -1;
        if (true) {
          if (this.obj.children.array[0].children.array[0].flags && 131072 != 0) {
            this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags || 262144;
          }
        }
      }
      this.obj.children.array[0].children.array[0].x = this.obj.children.array[0].children.array[0].x + srand(null) * 0.1;
      if (this.obj.children.array[0].children.array[0].y != this.obj.children.array[0].children.array[0].y + srand(null) * 0.1) {
        if (true) {
          this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags || 1;
        }
        this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags && 1 ^ -1;
        if (true) {
          if (this.obj.children.array[0].children.array[0].flags && 131072 != 0) {
            this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags || 262144;
          }
        }
      }
      this.obj.children.array[0].children.array[0].y = this.obj.children.array[0].children.array[0].y + srand(null) * 0.1;
      if (this.obj.children.array[0].children.array[0].z != this.obj.children.array[0].children.array[0].z + srand(null) * 0.1) {
        if (true) {
          this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags || 1;
        }
        this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags && 1 ^ -1;
        if (true) {
          if (this.obj.children.array[0].children.array[0].flags && 131072 != 0) {
            this.obj.children.array[0].children.array[0].flags = this.obj.children.array[0].children.array[0].flags || 262144;
          }
        }
      }
      this.obj.children.array[0].children.array[0].z = this.obj.children.array[0].children.array[0].z + srand(null) * 0.1;
      // srand@20919
      // srand@20919
      // srand@20919
      // rotate@3947
      rotate(this.obj.children.array[0].children.array[0], srand(3.141592653589793) * 0.05, srand(3.141592653589793) * 0.05, srand(3.141592653589793) * 0.05, null);
    }
    this.__host = this.__host;
  }

  function serverOnDestroyed(immediateFeedback: ent.Unit, _: other) {
    immediateFeedback = if (immediateFeedback == null) {
      true;
    } else {
      immediateFeedback;
    };
    // serverOnDestroyed@8875
    this.serverOnDestroyed(by, null);
    this.boosting = 0;
  }

  function rpcClientOnDestroyed__impl(immediateFeedback: other, _: other) {
    immediateFeedback = if (immediateFeedback == null) {
      true;
    } else {
      immediateFeedback;
    };
    if (!immediateFeedback) {
      return;
    }
    // rpcClientOnDestroyed__impl@8877
    this.rpcClientOnDestroyed__impl(by, null);
  }

  function applyOnDestroyed(_: ent.Unit) {
    // applyOnDestroyed@8878
    this.applyOnDestroyed(by);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.lastUser != null) {
      }
      if (null == this) {
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (null == get_value(st.$State.CURRENT_MODE).0.me) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // closure : <none>@23510
        // warnSkill@13740
      }
    }
  }

  function takeDamage__impl(source: Float, immediateFeedback: other, _: other): Float {
    immediateFeedback = if (immediateFeedback == null) {
      true;
    } else {
      immediateFeedback;
    };
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
      if (this.lastUser != null) {
      }
      if (null == this) {
      }
    }
    if (false) {
      amount = 0;
    }
    return amount;
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
      // hasCheat@6951
    }
    if (null) {
      amount = 0;
    }
    // takeDamage__impl@8872
    amount = this.takeDamage__impl(amount, source, immediateFeedback);
    return amount;
  }

  function getDelayedClientHullDamage(): Float {
    return 0;
    var d = 0;
    while (this.asteroidHits.length > 0) {
      if (this.asteroidHits.length <= 0) {
        var h = null;
      }
      h = this.asteroidHits.array[0];
      0++;
      d = d + h.hullDamage;
    }
    return d;
  }

  function getDelayedClientShieldDamage(): Float {
    return 0;
    var d = 0;
    while (this.asteroidHits.length > 0) {
      if (this.asteroidHits.length <= 0) {
        var h = null;
      }
      h = this.asteroidHits.array[0];
      0++;
      d = d + h.shieldDamage;
    }
    return d;
  }

  function onModelChanged__impl() {
    // onModelChanged__impl@8887
    this.onModelChanged__impl();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // getAttribute@8863
      if (this.storage == null) {
        if (this == null) {
        } else {
          if (this. == null) {
          }
        }
        // set_storage@9124
      } else {
        // set_capacity@7161
      }
      // getAttribute@8863
      if (this.systems != null) {
        // refreshTanks@10618
        this.systems.refreshTanks();
      }
    } else {
      if (this.systems != null) {
        // set_tanks@10662
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.systems != null) {
        // onModelChanged@10607
        this.systems.onModelChanged();
      }
    }
  }

  function isMine(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip == this) {
    }
    return false;
  }

  function onTakeDamages__impl(shieldDamage: Float, fxsOpt: Float, _: other) {
    // onTakeDamages__impl@8873
    this.onTakeDamages__impl(hullDamage, shieldDamage, fxsOpt);
    // isMine@9032
    if (this.isMine()) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // warnSkill@13740
    }
    // set@533
    new haxe.ds.StringMap@137().set("Value", hullDamage / this.stats.hull);
    // playSfx@9034
  }

  function playSfx(follow: <none>, params: h3d.scene.Object, _: haxe.ds.StringMap): shiro.audio.SoundObject {
    if (this.fx != null) {
      // isActive@9374
    }
    if (!null) {
      return shiro.audio.$Audio.NULL_SO;
    }
    // playSfx@5433
    return this.playSfx(kind, follow, params);
  }

  function onDockTo__impl(access: other, immediate: other, fromMat: other, _: other) {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(32)) {
      return;
    }
    // resolve@23394
    sta = resolve(sta);
    if (sta == null) {
      return;
    }
    // isInWorld@8992
    if (!this.isInWorld()) {
      return;
    }
    if (!immediate) {
      // bypassSequence@23511
      if (!bypassSequence(null)) {
        this.sequence = new ent.ux.seq.StationDockingSequence@15385(this, sta, access, fromMat);
      }
    }
  }

  function onUndockFrom__impl(access: other, instanceBeforeTakeOff: other, immediate: Int, _: Bool) {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(33)) {
      return;
    }
    // resolve@23394
    sta = resolve(sta);
    if (sta == null) {
      return;
    }
    // isInWorld@8992
    if (!this.isInWorld()) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      if (instanceBeforeTakeOff != get_value(st.$State.CURRENT_MODE).0.me.persona.instanceID) {
      }
    }
    if (false) {
      return;
    }
    if (!immediate) {
      // bypassSequence@23511
      if (!bypassSequence(null)) {
        // isInWorld@9449
        if (sta.isInWorld()) {
          this.sequence = new ent.ux.seq.StationUndockingSequence@15387(this, sta, access, instanceBeforeTakeOff);
          if (thrown("Can't access game on server").constructorIndex == 1) {
          } else {
            throw thrown("Can't access game on server")
          }
        }
      }
    }
  }

  function onPlanetLanded__impl() {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(34)) {
      return;
    }
    this.landedPos = new h3d.VectorImpl@664(this.x, this.y, this.z);
    this.landedLevitateOffset = new h3d.VectorImpl@664(0, 0, 0);
  }

  function onLandToPad__impl(from: other, _: other) {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(35)) {
      return;
    }
    // isInWorld@8992
    if (!this.isInWorld()) {
      return;
    }
    // resolve@23394
    b = resolve(b);
    if (b == null) {
      return;
    }
    // bypassSequence@23511
    if (!bypassSequence(null)) {
      this.sequence = new ent.ux.seq.LandingPadDockingSequence@15389(this, b, from);
    }
  }

  function onLiftOff__impl(_: other) {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(36)) {
      return;
    }
    // resolve@23394
    b = resolve(b);
    if (b == null) {
      return;
    }
    this.landedPos = null;
  }

  function hasStorageAccess(p: st.Storage, kind: st.Player, _: other): Bool {
    // allowAccess@9059
    if (this.allowAccess(p)) {
      if (p.currentShip != null) {
      }
      // rawDistance@5420
    }
    return false;
  }

  function getTitle(): <none> {
    // getName@8993
    return this.getName();
  }

  function mining__impl(planet: Float, resId: ent.Planet, skillKind: Int, _: <none>): hl.types.ArrayObj {
    // getPlayer@9057
    var p = this.getPlayer();
    // isResourceScanned@11362
    if (!p.progress.isResourceScanned(planet, resId)) {
      return null;
    }
    var res = new st.PlanetResourceProxy@15393(planet.res, resId);
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    if (res.mgr.resourceInfs.array[res.s.guidIndex].type == 2) {
      // _getCount@23586
      if (_getCount(res.mgr, res.id, res.d, p) <= 0) {
        return null;
      }
    } else {
      return null;
    }
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    // _isAtRange@23589
    if (!_isAtRange(res.mgr, res.s, res.mgr.resourceInfs.array[res.s.guidIndex], this, 10)) {
      return null;
    }
    // getModule@10905
    var mod = this.modules.getModule(skillKind);
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    // _mining@23573
    var items = _mining(res, res.mgr, res.d, res.mgr.resourceInfs.array[res.s.guidIndex], res.id, dt, mod);
    if (items != null) {
      if (p.storage == null) {
      } else {
        if (p.storage. == null) {
          p.storage. = p.storage;
        }
      }
      // storeAll@22109
      var row = new haxe.iterators.ArrayIterator@8845(items);
      while (row.hasNext()) {
        row = row.next();
        // event@6967
        p.event(ObtainResource(row.it, row.count, planet, resId));
      }
      // event@6967
      p.event(GatherResource(planet, resId));
    }
    return items;
  }

  function gatherGeyser__impl(planet: Float, resId: ent.Planet, skillKind: Int, _: <none>): Int {
    // getPlayer@9057
    var p = this.getPlayer();
    // isResourceScanned@11362
    if (!p.progress.isResourceScanned(planet, resId)) {
      return -1;
    }
    var res.mgr = planet.res;
    if (res.mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (res.mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + res.mgr.resources.count)
    }
    if (res.mgr.resources.staticChunks.array.length <= reg16 >> 7) {
    }
    if (0 <= reg16 && 127) {
    }
    if (128 <= reg16 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var res.s = res.mgr.resources.staticChunks.array.array[reg16 >> 7].data[reg16 && 127];
    if (res.mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg16) {
    }
    if (res.mgr.resources.count <= reg16) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg16 + "; count: " + res.mgr.resources.count)
    }
    if (res.mgr.resources.dynamicChunks.array.length <= reg17 >> 7) {
    }
    if (0 <= reg17 && 127) {
    }
    if (128 <= reg17 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var res.d = res.mgr.resources.dynamicChunks.array.array[reg17 >> 7].data[reg17 && 127];
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    if (res.mgr.resourceInfs.array[res.s.guidIndex].type == 5) {
      // _getCount@23586
      if (_getCount(res.mgr, reg17, res.d, p) <= 0) {
        return -1;
      }
    } else {
      return -1;
    }
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    // _isAtRange@23589
    if (!_isAtRange(res.mgr, res.s, res.mgr.resourceInfs.array[res.s.guidIndex], this, 10)) {
      return -1;
    }
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    var fluid = if (res.mgr.resourceInfs.array[res.s.guidIndex].props.geyser != null) {
      res.mgr.resourceInfs.array[res.s.guidIndex].props.geyser.fluid;
    } else {
      null;
    };
    if (fluid == null) {
      return -1;
    }
    // findTankToFill@10619
    var tank = this.systems.findTankToFill(fluid);
    if (tank == null) {
      return -1;
    }
    var max = tank.capacity - tank.quantity;
    // getModule@10905
    var mod = this.modules.getModule(skillKind);
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    // _gatherFluid@23598
    var amt = _gatherFluid(res.mgr, res.d, res.mgr.resourceInfs.array[res.s.guidIndex], reg17, dt, mod, max);
    if (amt <= 0) {
      return -1;
    }
    // store@20102
    tank.store(fluid, amt);
    if (fluid == null) {
    } else {
      // getCache@17608
    }
    // event@6967
    p.event(ObtainResource(getCache(fluid), amt, planet, reg17));
    // event@6967
    p.event(GatherResource(planet, reg17));
    return amt;
  }

  function gatherWater__impl(planet: Float, skillKind: ent.Planet, _: <none>): Int {
    // getWaterLiquid@7235
    var fluid = planet.getWaterLiquid();
    if (fluid == null) {
      return -1;
    }
    // findTankToFill@10619
    var tank = this.systems.findTankToFill(fluid);
    if (tank == null) {
      return -1;
    }
    var max = tank.capacity - tank.quantity;
    // getModule@10905
    var mod = this.modules.getModule(skillKind);
    // getAttribute@10723
    // math_ceil@621
    var amt = math_ceil(mod.getAttribute("FluidPumpingSpeed") * $Const.PlanetWaterPumpingRatio * dt);
    if (amt > max) {
      amt = max;
    }
    if (amt <= 0) {
      return -1;
    }
    // store@20102
    tank.store(fluid, amt);
    // getPlayer@9057
    // discoverItem@11365
    this.getPlayer().progress.discoverItem(fluid, null);
    return amt;
  }

  function shellBomb__impl(resId: ent.Planet, _: Int): hl.types.ArrayObj {
    // getPlayer@9057
    var p = this.getPlayer();
    // isResourceScanned@11362
    if (!p.progress.isResourceScanned(planet, resId)) {
      return null;
    }
    var res.mgr = planet.res;
    if (res.mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (res.mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + res.mgr.resources.count)
    }
    if (res.mgr.resources.staticChunks.array.length <= reg14 >> 7) {
    }
    if (0 <= reg14 && 127) {
    }
    if (128 <= reg14 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var res.s = res.mgr.resources.staticChunks.array.array[reg14 >> 7].data[reg14 && 127];
    if (res.mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg14) {
    }
    if (res.mgr.resources.count <= reg14) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg14 + "; count: " + res.mgr.resources.count)
    }
    if (res.mgr.resources.dynamicChunks.array.length <= reg15 >> 7) {
    }
    if (0 <= reg15 && 127) {
    }
    if (128 <= reg15 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var res.d = res.mgr.resources.dynamicChunks.array.array[reg15 >> 7].data[reg15 && 127];
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    if (res.mgr.resourceInfs.array[res.s.guidIndex].type == 4) {
      // _getCount@23586
      if (_getCount(res.mgr, reg15, res.d, p) <= 0) {
        return null;
      }
    } else {
      return null;
    }
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    // _isAtRange@23589
    if (!_isAtRange(res.mgr, res.s, res.mgr.resourceInfs.array[res.s.guidIndex], this, 10)) {
      return null;
    }
    if (res.mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    // _shellBomb@23605
    var items = _shellBomb(res.mgr, res.d, res.mgr.resourceInfs.array[res.s.guidIndex], reg15);
    if (items == null) {
      return null;
    }
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
      // store@7144
      p.storage.store(i.it, i.count);
      // event@6967
      p.event(ObtainResource(i.it, i.count, planet, reg15));
    }
    // event@6967
    p.event(GatherResource(planet, reg15));
    return items;
  }

  function consumeAmmo__impl(amount: <none>, _: Int) {
    // getPlayer@9057
    var p = this.getPlayer();
    // hasCheat@6951
    if (p.hasCheat([unknown enum variant])) {
      return;
    }
    // isItemOfType@20588
    if (isItemOfType(kind, "Fluid")) {
      if (p.lastShip != null) {
      }
      if (null != null) {
        // consumableFluidCount@10620
      }
      var count = if (null != null) {
        null;
      } else {
        0;
      };
      if (amount > count) {
        return;
      }
      if (p.lastShip != null) {
      }
      if (null != null) {
        // consumeFluid@10676
        null.consumeFluid(kind, amount);
      }
    } else {
      // hasAmmo@11291
      if (!p.storage.hasAmmo(kind, reg14)) {
        return;
      }
      if (kind == null) {
      } else {
        // getCache@17608
      }
      // consume@7145
      p.storage.consume(getCache(kind), reg14);
    }
  }

  function scanResource__impl(resId: ent.Planet, _: Int): Bool {
    // getPlayer@9057
    // event@6967
    this.getPlayer().event(ScanResource(planet, resId));
    return true;
  }

  function isDocked(_: ent.b.Station): Bool {
    if (this.status.constructorIndex == 1) {
      var sta2 = this.status.0;
      var access = this.status.1;
      if (sta != null) {
      }
      if (sta == sta2) {
        return true;
      }
    }
    return false;
  }

  function isValidOnLastEdit(): Bool {
    return this.validModel;
  }

  function isValid(): Bool {
    if (this.validModel) {
      // isValid@10806
    }
    if (isValid(this.model)) {
    }
    return false;
  }

  function getDockAccess(_: ent.b.Station): other {
    if (this.status.constructorIndex == 1) {
      var sta2 = this.status.0;
      var access = this.status.1;
      if (sta == sta2) {
        return access;
      }
    }
    return null;
  }

  function getDockedBuilding(): ent.b.Station {
    if (this.status.constructorIndex == 1) {
      var sta = this.status.0;
      return sta;
    }
    return null;
  }

  function anchorTo() {
    // getDockedBuilding@9052
    var b = this.getDockedBuilding();
    if (b == null) {
      return;
    }
    // getDockAccess@9051
    var access = this.getDockAccess(b);
    var po = if (access == null) {
      {qw: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(0, 0, 1)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(0, 0, 1)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(0, 0, 1)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(0, 0, 1)).z, x: b.x, y: b.y, z: b.z};
    } else {
      // getDockPos@9472
      b.getDockPos(this, access);
    };
    var dz = $Const.DockingShipBaseZ;
    po.x = po.x + 2 * po.qx * po.qz + po.qy * po.qw * dz;
    po.y = po.y + 2 * po.qy * po.qz - po.qx * po.qw * dz;
    po.z = po.z + 1 - 2 * po.qx * po.qx + po.qy * po.qy * dz;
    // _setPosOrient@8809
    this._setPosOrient(this.locationId, po);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // changeLocationId@8742
      this.changeLocationId();
    }
  }

  function unlinkFromLandingPad(_: ent.b.LandingPad) {
    if (this.status.constructorIndex == 2) {
      var p = this.status.0;
      var landingPad = this.status.1;
      if (landingPad == pad) {
        // set_landedShip@10589
        // setStatus@8995
        // onPlanetLanded@9189
        this.onPlanetLanded();
      }
    }
  }

  function endFlight() {
    // stop@9004
    this.stop();
    // set_maxSpeed@8792
    if (this.shield != null) {
      // setActive@10892
      this.shield.setActive(false);
    }
  }

  function getDockingAccess(): other {
    if (this.status.constructorIndex == 1) {
      var access = this.status.1;
      return access;
    }
    return null;
  }

  function getPlayer(): st.Player {
    // getPlayer@5073
    var p = this.getPlayer();
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      default:
        return p;
        if (p.currentShip != this) {
          if (this.lastUser != p) {
            if (p.currentShip == null) {
            }
            // thrown@23
            throw thrown("Player does not control ship")
          }
        }
        return p;
        if (this.lastUser != null) {
        }
        if (null == this) {
        }
        if (null != null) {
          if (this.lastUser != null) {
          }
          if (null == this) {
            return this.lastUser;
          }
          return null;
        }
        return p;
    }
  }

  function updateMovement(_: Float) {
    // canMove@9073
    if (this.canMove()) {
      var zAccel = $Const.ShipStrafeLandingAccelZ + this.strafeBraking * $Const.ShipStrafeAccelZ - $Const.ShipStrafeLandingAccelZ;
      if (this.strafeTargetX != this.strafeDirX * this.strafeBraking) {
      }
      if (1 > 0) {
      }
    }
    this.strafeTargetX = this.strafeTargetX + $Const.ShipStrafeAccelX * dt - $Const.ShipStrafeAccelX * dt;
    if (this.strafeTargetY != this.strafeDirY * this.strafeBraking) {
    }
    if (1 > 0) {
    }
    this.strafeTargetY = this.strafeTargetY + $Const.ShipStrafeAccelY * dt - $Const.ShipStrafeAccelY * dt;
    if (this.strafeTargetZ != this.strafeDirZ * this.strafeBraking) {
    }
    if (1 > 0) {
    }
    this.strafeTargetZ = this.strafeTargetZ + zAccel * dt - zAccel * dt;
    var magSq = this.strafeTargetX * this.strafeTargetX + this.strafeTargetY * this.strafeTargetY + this.strafeTargetZ * this.strafeTargetZ;
    // math_sqrt@15808
    var mag = math_sqrt(magSq);
    mag = 1;
    this.strafeX = this.strafeTargetX / mag;
    this.strafeY = this.strafeTargetY / mag;
    this.strafeZ = this.strafeTargetZ / mag;
    this.strafeX = this.strafeTargetX;
    this.strafeY = this.strafeTargetY;
    this.strafeZ = this.strafeTargetZ;
    var speedStrafeX = $Const.ShipStrafeXSpeed + this.inLiquidRatio * $Const.ShipStrafeXLiquidSpeed - $Const.ShipStrafeXSpeed;
    var speedStrafeY = $Const.ShipStrafeXSpeed + this.inLiquidRatio * $Const.ShipStrafeXLiquidSpeed - $Const.ShipStrafeXSpeed;
    var speedStrafeZ = $Const.ShipStrafeZSpeed + this.inLiquidRatio * $Const.ShipStrafeZLiquidSpeed - $Const.ShipStrafeZSpeed;
    this.strafeX = this.strafeX * speedStrafeX;
    this.strafeY = this.strafeY * speedStrafeY;
    this.strafeZ = this.strafeZ * speedStrafeZ;
    this.strafeX = 0;
    this.strafeY = 0;
    this.strafeZ = 0;
    // updateMovement@8767
    this.updateMovement(dt);
  }

  function allowAccess(_: st.Player): Bool {
    // get_owner@8835
    // isMember@6725
    return this.get_owner().isMember(player);
  }

  function hasServerUpdate(): Bool {
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
      return null.connected;
    }
    return null;
  }

  function hasServerRegularUpdate(): Bool {
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
      return null.connected;
    }
    return null;
  }

  function serverRegularUpdate(_: Float) {
    // serverRegularUpdate@8856
    this.serverRegularUpdate(dt);
    if (this.planet != null) {
      // rawDistanceSq@5421
      var distSq = this.planet.rawDistanceSq(this);
      // getOrbitSize@7220
      var orbitSize = this.planet.getOrbitSize([unknown enum variant]);
      if (distSq <= orbitSize * orbitSize) {
        // get_system@5483
        if (this.cinematicSystem != null) {
        }
        if (this.planet.get_system() != this.currentSystem) {
        }
      }
      if (true) {
        var prev = this.planet;
        // set_planet@5511
        if (this.lastUser != null) {
        }
        if (null == this) {
        }
        if (null != null) {
          if (this.lastUser != null) {
          }
          if (null == this) {
          }
          // event@6967
          null.event(LeaveOrbit(prev));
        }
      }
    }
    if (this.planet == null) {
      var planet = null;
      if (this.cinematicSystem != null) {
      }
      if (this.currentSystem.planets == null) {
      }
      while (this.currentSystem.planets.array.length > 0) {
        reg25++;
        if (this.currentSystem.planets.array.length <= 0) {
          var p = null;
        }
        p = this.currentSystem.planets.array.array[0];
        // rawDistanceSq@5421
        distSq = p.rawDistanceSq(this);
        // getOrbitSize@7220
        orbitSize = p.getOrbitSize([unknown enum variant]);
        planet = p;
        // generate@8060
        if (!planet.res.generate(null)) {
          // checkPerformShipWreckCycle@8074
          planet.res.checkPerformShipWreckCycle();
        }
        break;
      }
      if (this.planet != planet) {
        prev = this.planet;
        // set_planet@5511
        if (this.lastUser != null) {
        }
        p = if (null == this) {
          this.lastUser;
        } else {
          null;
        };
        if (p != null) {
          if (prev != null) {
            // event@6967
            p.event(LeaveOrbit(prev));
          }
          if (planet != null) {
            // event@6967
            p.event(EnterOrbit(planet));
          }
        }
      }
    }
    if (this.planet != null) {
      if (!this.planet.<field92>()) {
        var lenSq = this.x - this.planet.x * this.x - this.planet.x + this.y - this.planet.y * this.y - this.planet.y + this.z - this.planet.z * this.z - this.planet.z;
        // getSize@7218
        var size = this.planet.getSize() * 0.7;
      } else {
        // math_sqrt@15808
      }
      var p.x = this.x - this.planet.x * 1 / math_sqrt(0);
      var p.y = this.y - this.planet.y * 1 / math_sqrt(0);
      var p.z = this.z - this.planet.z * 1 / math_sqrt(0);
      p.x = p.x * size;
      p.y = p.y * size;
      p.z = p.z * size;
      // set_x@8754
      // set_y@8755
      // set_z@8756
    }
    if (this.status.constructorIndex == 1) {
      // rechargeAll@9068
      this.rechargeAll();
    }
  }

  function serverUpdate(_: Float) {
    // get_enable@9410
    if (ent.$Ship.serverUpdate__x_34068.get_enable()) {
      // set@9406
      ent.$Ship.serverUpdate__x_34068.set(this.x, null);
    }
    // get_enable@9410
    if (ent.$Ship.serverUpdate__y_34115.get_enable()) {
      // set@9406
      ent.$Ship.serverUpdate__y_34115.set(this.y, null);
    }
    // get_enable@9410
    if (ent.$Ship.serverUpdate__z_34162.get_enable()) {
      // set@9406
      ent.$Ship.serverUpdate__z_34162.set(this.z, null);
    }
    // stop@9004
    this.stop();
    // set_collisionEffectDuration@9141
    // set_remainingForceTime@9165
    // serverUpdate@8770
    this.serverUpdate(dt);
    // clearForce@9009
    this.clearForce();
    // set_collidedThisFrame@9168
    if (this.systems.heatState != [unknown enum variant]) {
    }
    if (this.systems.heatState == [unknown enum variant]) {
      var threshold = if (this.systems.heatState == [unknown enum variant]) {
        $Const.CriticalHeatTemperature;
      } else {
        $Const.CriticalColdTemperature;
      };
      // math_pow@620
      var mod = math_pow($Const.HeatToTemperatureRatio * this.systems.heat / this.systems.ship.stats.heatCapacity / threshold - 1, $Const.HullHeatDamagePower);
      // takeDamage@8958
      takeDamage(this, $Const.HullHeatDamageScale * mod * this.stats.hull * dt, [unknown enum variant], null, null);
    }
    // serverUpdateAsteroidFieldDamage@9108
    this.serverUpdateAsteroidFieldDamage(dt);
    var deathByStarDistance = $Const.DeathByStarDistance;
    var deathByStarDistanceSq = deathByStarDistance * deathByStarDistance;
    var starDistanceSq = this.x * this.x + this.y * this.y + this.z * this.z;
    // takeDamage@8958
    takeDamage(this, this.stats.hull, [unknown enum variant], null, null);
  }

  function clientRegularUpdate(_: Float) {
    // clientRegularUpdate@5389
    this.clientRegularUpdate(dt);
    // isMine@9032
    if (this.isMine()) {
      if (this.targetSystem != null) {
        if (this.cinematicSystem != null) {
        }
        if (this.currentSystem == this.targetSystem) {
          // setSystemTarget@8986
          this.setSystemTarget(null);
          this.pathToTargetSystem = null;
        } else {
          if (this.pathToTargetSystem != null) {
            if (this.pathToTargetSystem.length <= 0) {
            }
            if (this.cinematicSystem != null) {
            }
            if (this.pathToTargetSystem.array[0] != this.currentSystem) {
            }
          }
          if (!true) {
            if (this.pathToTargetSystem.length <= this.pathToTargetSystem.length - 1) {
            }
          }
          if (this.pathToTargetSystem.array[this.pathToTargetSystem.length - 1] != this.targetSystem) {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            } else {
              // thrown@23
              throw thrown("Can't access game on server")
            }
            // findPathToTarget@9072
            this.pathToTargetSystem = this.findPathToTarget(this.targetSystem, get_value(st.$State.CURRENT_MODE).0.me);
          }
        }
      }
      // canMove@9073
      if (this.canMove()) {
        if (this.sequence == null) {
          // isOuterSpace@9112
          if (this.isOuterSpace(null)) {
            // clientCheckSystemChangeByPosition@8765
            this.clientCheckSystemChangeByPosition();
          }
        }
      }
    }
  }

  function dispose() {
    // dispose@8854
    this.dispose();
    while (this.asteroidHits.length > 0) {
      if (this.asteroidHits.length <= 0) {
        var h = null;
      }
      h = this.asteroidHits.array[0];
      0++;
      // dispose@9231
      h.dispose();
    }
    // resize@83
    this.asteroidHits.resize(0);
  }

  function applyEngineColors(_: other) {
    if (this.obj == null) {
      return;
    }
    // applyEngineColors@23382
    applyEngineColors(this.obj, c);
  }

  function clientApplyEngineColors__impl(_: <none>) {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(43)) {
      return;
    }
    if (this.obj == null) {
      return;
    }
    // get@532
    // applyEngineColors@9066
    this.applyEngineColors($Data.custo.byId.get(id));
  }

  function rechargeAll() {
    // fillPower@10626
    this.systems.fillPower();
    // set_heat@10603
    if (this.shield != null) {
      // set_currentCharge@10880
    }
  }

  function travelTo(toPosOrient: ent.System, initialHull: other, cutscene: other, _: other) {
    cutscene = if (cutscene == null) {
      true;
    } else {
      cutscene;
    };
    // setCombat@8846
    this.setCombat(null);
    var prevSystem = if (this.cinematicSystem != null) {
      this.cinematicSystem;
    } else {
      this.currentSystem;
    };
    var prevPos = new h3d.VectorImpl@664(this.x, this.y, this.z);
    if (this.cinematicSystem != null) {
    }
    if (this.currentSystem == to) {
      // isOuterSpace@9112
      if (!this.isOuterSpace(null)) {
        if (toPosOrient == null) {
          return;
        }
      }
    }
    if (this.cinematicSystem != null) {
    }
    // getPlayer@9057
    // isDiscovered@11312
    var isNewSys = this.getPlayer().progress.isDiscovered(this.currentSystem);
    // set_currentSystem@8994
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
      if (this.lastUser != null) {
      }
      if (null == this) {
      }
      // set_currentSystem@8729
    }
    var entry = if (toPosOrient != null) {
      toPosOrient;
    } else {
      // getEntryPoint@5557
      to.getEntryPoint(prevSystem, prevPos);
    };
    // _setPosOrient@8809
    this._setPosOrient(this.locationId, entry);
    // changeLocationId@8742
    this.changeLocationId();
    if (cutscene) {
      if (initialHull != null) {
      }
      // playFtlSequence@9199
      playFtlSequence(this, prevSystem, prevPos, this.hull, isNewSys, entry);
    }
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
      // onSystemChange@6917
      null.onSystemChange(!cutscene);
    }
  }

  function playFtlSequence__impl(fromPos: ent.System, initialHull: other, discoverSystem: Float, toPO: Bool, _: other) {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(44)) {
      return;
    }
    this.sequence = new ent.ux.seq.FtlSequence@15408(this, from, new h3d.VectorImpl@664(fromPos.x, fromPos.y, fromPos.z), initialHull, discoverSystem, toPO);
  }

  function isInFTL(): Bool {
    // isOfType@387
    return isOfType(this.sequence, ent.ux.seq.$FtlSequence);
  }

  function findPathToTarget(player: ent.System, _: st.Player): hl.types.ArrayObj {
    if (this.cinematicSystem != null) {
    }
    // closure : <none>@23628
    // findPath@11732
    var path = findPath(this, this.currentSystem, target, player.<none>);
    return path;
  }

  function canMove(): Bool {
    if (this.status == [unknown enum variant]) {
    }
    return false;
  }

  function isOverweight(): Bool {
    // getStorageWeight@9075
    // get_capacityValue@7133
    return false;
  }

  function getStorageWeight(): Float {
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    var st = if (null == null) {
      0;
    } else {
      if (this.lastUser != null) {
      }
      if (null == this) {
      }
      null.storage.contentStorage;
    };
    st = st + this.storage.contentStorage;
    return st;
  }

  function calcBoost(sb: Float, _: Float): Float {
    if (this.boost == 0) {
      return s;
    }
    return sb;
    return s + this.boost * this.boost * sb - s;
  }

  function calcUpwardsBonus(pitch: Float, _: Float): Float {
    if (0 <= pitch) {
    }
    if (pitch <= 3.141592653589793) {
      if (this.planet != null) {
      }
    }
    if (true) {
      return s;
    }
    var pitchScale = 2 * pitch / 3.141592653589793;
    pitchScale = 2 - 2 * pitch / 3.141592653589793;
    return s * 1 + this.stats.thrustBonusUpwards * pitchScale;
  }

  function get_maxSpaceSpeed(): Float {
    // get_maxSpaceSpeed@8830
    var s = this.get_maxSpaceSpeed();
    if (this.boost == 0) {
      return s;
    }
    return this.stats.maxSpaceBoostSpeed;
    return s + this.boost * this.boost * this.stats.maxSpaceBoostSpeed - s;
  }

  function get_maxOrbitSpeed(): Float {
    // get_maxOrbitSpeed@8831
    var s = this.get_maxOrbitSpeed();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (0 <= get_value(st.$State.CURRENT_MODE).0.shipCtrl.pitch) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.shipCtrl.pitch <= 3.141592653589793) {
      if (this.planet != null) {
      }
    }
    if (!true) {
    }
    s = s * 1 + this.stats.thrustBonusUpwards * 2 - 2 * get_value(st.$State.CURRENT_MODE).0.shipCtrl.pitch / 3.141592653589793;
    if (this.boost == 0) {
      return s;
    }
    return this.stats.maxOrbitBoostSpeed;
    return s + this.boost * this.boost * this.stats.maxOrbitBoostSpeed - s;
  }

  function get_maxLiquidSpeed(): Float {
    // get_maxLiquidSpeed@8832
    var s = this.get_maxLiquidSpeed();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (0 <= get_value(st.$State.CURRENT_MODE).0.shipCtrl.pitch) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.shipCtrl.pitch <= 3.141592653589793) {
      if (this.planet != null) {
      }
    }
    if (!true) {
    }
    s = s * 1 + this.stats.thrustBonusUpwards * 2 - 2 * get_value(st.$State.CURRENT_MODE).0.shipCtrl.pitch / 3.141592653589793;
    if (this.boost == 0) {
      return s;
    }
    return this.stats.maxLiquidBoostSpeed;
    return s + this.boost * this.boost * this.stats.maxLiquidBoostSpeed - s;
  }

  function get_maxCombatSpeed(): Float {
    // get_maxCombatSpeed@8833
    var s = this.get_maxCombatSpeed();
    if (this.boost == 0) {
      return s;
    }
    return this.stats.maxCombatBoostSpeed;
    return s + this.boost * this.boost * this.stats.maxCombatBoostSpeed - s;
  }

  function getMaxSpeed(): Float {
    // getMaxSpeed@8886
    var s = this.getMaxSpeed();
    return s * this.systems.toolEfficiency + s * this.systems.toolEfficiency;
    return s + s;
  }

  function hasNavigator(): Bool {
    // getAttribute@8863
    return false;
  }

  function calcFTLMaxDamages(to: ent.System, _: ent.System): other {
    var ratio = $Const.FTLMaxUsefulOverflowRatio;
    var maxCritDamage = $Const.FTLMaxCritDamageRatio;
    var offset = 0;
    // hasFTLAttribute@11729
    var hasAnomaly = hasFTLAttribute("LinkMagneticAnomaly", from, to);
    if (hasAnomaly) {
      ratio = $Const.FTLMaxUsefulOverflowRatioAnomaly;
      maxCritDamage = $Const.FTLMaxCritDamageRatioAnomaly;
      offset = $Const.FTLOilUsageOffsetAnomaly;
    }
    var val = 1 - this.systems.ftoilAdjust;
    // getAttribute@8863
    var fac = 0;
    fac = 1;
    fac = 1 - this.getAttribute("FTLDamageAbsorption") / 100;
    // getAttribute@8863
    var proba = $Const.FTLMaxCritProba * val + ratio / 1 + ratio * 1 - this.getAttribute("FTLMaxCritProbaReduction");
    var dLowMin = fac * $Const.FTLMinDamageRatio * val + offset;
    var dLowMax = fac * $Const.FTLMaxDamageRatio * val + offset;
    var dHighMin = fac * $Const.FTLMinCritDamageRatio * val + ratio;
    var dHighMax = fac * maxCritDamage * val + ratio;
    return {highMax: dHighMax, highMin: dHighMin, lowMax: dLowMax, lowMin: dLowMin, proba: proba};
  }

  function teleportBack__impl(): Bool {
    if (this.teleportBackLocation == null) {
      return false;
    }
    // isOverweight@9074
    if (this.isOverweight()) {
      return false;
    }
    // get_system@5483
    var newSystem = this.teleportBackLocation.get_system();
    var dst = null;
    // check@14
    var dstStation = if (ent.b.$Station.check(this.teleportBackLocation)) {
      this.teleportBackLocation;
    } else {
      null;
    };
    if (dstStation != null) {
      // _hx_new@17116
      // getUndockPos@9474
      dst = dstStation.getUndockPos(this, {room: _hx_new(0, null, null, null), slot: 0});
    }
    // check@14
    var dstBB = if (ent.b.$BaseBuilding.check(this.teleportBackLocation)) {
      this.teleportBackLocation;
    } else {
      null;
    };
    if (dstBB != null) {
      // check@14
      if (ent.$SpaceBase.check(dstBB.parentState)) {
      }
    }
    if (null != null) {
      // check@14
      if (ent.$SpaceBase.check(dstBB.parentState)) {
      }
      // contains@73
      if (null.buildings.array.contains(dstBB)) {
        // check@14
        if (ent.$SpaceBase.check(dstBB.parentState)) {
        }
        if (null != null) {
        }
      }
      if (null != null) {
      }
      if (null) {
      }
    }
    if (false) {
      var bpos.x = dstBB.x;
      var bpos.y = dstBB.y;
      var bpos.z = dstBB.z;
    } else {
      // math_sqrt@15808
    }
    var up = new h3d.VectorImpl@664(bpos.x - dstBB.planet.x * 1 / math_sqrt(0), bpos.y - dstBB.planet.y * 1 / math_sqrt(0), bpos.z - dstBB.planet.z * 1 / math_sqrt(0));
    var epos.x = bpos.x + up.x * $Const.DockingPadZPathAnchor + 10;
    var epos.y = bpos.y + up.y * $Const.DockingPadZPathAnchor + 10;
    var epos.z = bpos.z + up.z * $Const.DockingPadZPathAnchor + 10;
    dst = {qw: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * dstBB.().y * dstBB.().y + dstBB.().z * dstBB.().z, 2 * dstBB.().x * dstBB.().y + dstBB.().z * dstBB.().w, 2 * dstBB.().x * dstBB.().z - dstBB.().y * dstBB.().w), up).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * dstBB.().y * dstBB.().y + dstBB.().z * dstBB.().z, 2 * dstBB.().x * dstBB.().y + dstBB.().z * dstBB.().w, 2 * dstBB.().x * dstBB.().z - dstBB.().y * dstBB.().w), up).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * dstBB.().y * dstBB.().y + dstBB.().z * dstBB.().z, 2 * dstBB.().x * dstBB.().y + dstBB.().z * dstBB.().w, 2 * dstBB.().x * dstBB.().z - dstBB.().y * dstBB.().w), up).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * dstBB.().y * dstBB.().y + dstBB.().z * dstBB.().z, 2 * dstBB.().x * dstBB.().y + dstBB.().z * dstBB.().w, 2 * dstBB.().x * dstBB.().z - dstBB.().y * dstBB.().w), up).z, x: epos.x, y: epos.y, z: epos.z};
    if (dst == null) {
      // set_teleportBackLocation@9174
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    if (this.skillLastUseTime.obj != null) {
    }
    // set@533
    this.skillLastUseTime.map.set("TeleportBack", get_value(st.$State.CURRENT_MODE).0.state.time);
    // travelTo@9069
    travelTo(this, newSystem, dst, null, true);
    return true;
  }

  function playerTravelTo__impl(adjust: ent.System, pathwayPointInfo: Float, _: other): Bool {
    // getPlayer@9057
    var p = this.getPlayer();
    if (pathwayPointInfo != null) {
    }
    // checkPlayerTravelTo@11039
    var error = checkPlayerTravelTo(this, to, false);
    if (error != null) {
      // notifyError@6920
      p.notifyError(error);
      return false;
    }
    var dst = null;
    if (pathwayPointInfo != null) {
      if (pathwayPointInfo.holder == null) {
        return false;
      }
      // check@14
      var sb = if (ent.$SpaceBase.check(pathwayPointInfo.holder.parentState)) {
        pathwayPointInfo.holder.parentState;
      } else {
        null;
      };
      var sd = sb.sharedData;
      // getPathwayFromHolder@17393
      var pw = sd.getPathwayFromHolder(pathwayPointInfo.holder);
      if (pw != null) {
        if (pw.available) {
          if (pw.system != null) {
            // get_owner@17122
            // isMember@6725
          }
        }
      }
      if (!sb.get_owner().isMember(p)) {
        return false;
      }
      if (pathwayPointInfo.toHolder) {
        // getRotation@5721
        var q = pw.holder.getRotation();
        // getPositionNearHolder@11643
        dst = {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: getPositionNearHolder(pw.holder).x, y: getPositionNearHolder(pw.holder).y, z: getPositionNearHolder(pw.holder).z};
        var _this.x = 0;
        var _this.y = 0;
        if (this.model.size != null) {
        }
        var _this.z = -null / 2;
        // toMatrix@4363
        var mat = pw.holder.().toMatrix(null);
        mat._41 = pw.holder.x;
        mat._42 = pw.holder.y;
        mat._43 = pw.holder.z;
        _this.x = _this.x * mat._11 + _this.y * mat._21 + _this.z * mat._31;
        _this.y = _this.x * mat._12 + _this.y * mat._22 + _this.z * mat._32;
        _this.z = _this.x * mat._13 + _this.y * mat._23 + _this.z * mat._33;
        dst.x = dst.x - _this.x;
        dst.y = dst.y - _this.y;
        dst.z = dst.z - _this.z;
      } else {
        var pos = new h3d.VectorImpl@664(pw.x, pw.y, pw.z);
        // getNearPlanet@11642
        var pla = getNearPlanet(pw.system, pos);
        dst = if (pla != null) {
          // getOrbitalRotation@20782
          q = getOrbitalRotation(pos, pla, 0);
          {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: pos.x, y: pos.y, z: pos.z};
        } else {
          {qw: new h3d.Quat@656(new h3d.VectorImpl@664(1, 0, 0), null).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(1, 0, 0), null).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(1, 0, 0), null).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(1, 0, 0), null).z, x: pos.x, y: pos.y, z: pos.z};
        };
      }
    }
    var fromSystem = if (this.cinematicSystem != null) {
      this.cinematicSystem;
    } else {
      this.currentSystem;
    };
    // getTravelCost@9101
    var cost = this.getTravelCost(fromSystem, to);
    if (cost == -1) {
      return false;
    }
    if (0 <= adjust) {
    }
    return false;
    // math_ceil@621
    var used = math_ceil(cost * adjust);
    if (used > this.systems.ftoil) {
      return false;
    }
    // set_ftoilAdjust@10659
    // consumeFTL@10616
    // calcFTLMaxDamages@9084
    var dmg = this.calcFTLMaxDamages(fromSystem, to);
    if (dmg.proba > 0) {
    }
    var hit = random() * dmg.lowMax - dmg.lowMin + dmg.lowMin * cost * $Const.FTLDamageFactor;
    hit = random() * dmg.highMax - dmg.highMin + dmg.highMin * cost * $Const.FTLDamageFactor;
    var withCutscene = true;
    // math_ceil@621
    hit = math_ceil(hit);
    var initialHull = this.hull;
    // takeDamage@8958
    takeDamage(this, hit, [unknown enum variant], !withCutscene, null);
    // set_solo@7076
    // travelTo@9069
    travelTo(this, to, dst, initialHull, withCutscene);
    // event@6967
    p.event(FTL(fromSystem, to));
    return true;
  }

  function shouldStop(_: Float): Bool {
    var collisionThreshold = $Const.ShipCollisionThreshold;
    if (collisionThreshold > dot) {
    }
    if (this.thrust > 0) {
    }
    return true;
  }

  function hitBody__impl(normalY: Float, normalZ: Float, _: Float) {
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(47)) {
      return;
    }
    // getVelocity@9005
    var rawVelocity = this.getVelocity();
    // math_sqrt@15808
    var _this.x = rawVelocity.x * 1 / math_sqrt(0);
    var _this.y = rawVelocity.y * 1 / math_sqrt(0);
    var _this.z = rawVelocity.z * 1 / math_sqrt(0);
    var dot = -1;
    dot = 0;
    dot = _this.x * normalX + _this.y * normalY + _this.z * normalZ;
    // shouldStop@9087
    var shouldStop = this.shouldStop(dot);
    var power = dot * this.thrust;
    power = 0;
    // math_sqrt@15808
    var currentSpeed = math_sqrt(rawVelocity.x * rawVelocity.x + rawVelocity.y * rawVelocity.y + rawVelocity.z * rawVelocity.z) * $Const.DISTANCE_TO_NANOPARSEC;
    var force = currentSpeed * $Const.ShipBounceThrustRatio;
    var forceDirection = new h3d.VectorImpl@664(normalX * force, normalY * force, normalZ * force);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // takeDamage@8958
      takeDamage(this, power * $Const.GroundDamages * this.stats.hull, [unknown enum variant], null, null);
      // applyCollisionForce@9007
      this.applyCollisionForce(forceDirection);
      // set_collisionEffectDuration@9141
      if (this.planet != null) {
        // onPlanetCrashed@9186
        this.onPlanetCrashed();
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // isMine@9032
      if (this.isMine()) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
      }
      // shakeImpulse@14187
      get_value(st.$State.CURRENT_MODE).0.shake.shakeImpulse("ShipCollision", power * 5);
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["world"] = true;
      // playFx@5432
      if (this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).dx != -this.rotateX) {
        this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).changed = true;
      }
      this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).dx = -this.rotateX;
      if (this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).dy != -this.rotateY) {
        this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).changed = true;
      }
      this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).dy = -this.rotateY;
      if (this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).dz != -this.rotateZ) {
        this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).changed = true;
      }
      this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Collision/Ship_Collison_Floor.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).dz = -this.rotateZ;
      // set@533
      new haxe.ds.StringMap@137().set("Value", this.thrust);
      // play@16634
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
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // setPosition@8249
      play("Ship_Damages_Collision", null, new haxe.ds.StringMap@137()).setPosition(new h3d.VectorImpl@664(this.x + get_value(st.$State.CURRENT_MODE).0.s3d.x, this.y + get_value(st.$State.CURRENT_MODE).0.s3d.y, this.z + get_value(st.$State.CURRENT_MODE).0.s3d.z));
    }
    this.__host = null;
    // set_thrust@8726
    this.autoThrust = false;
    // math_acos@16705
    // normalize@4350
    new h3d.Quat@656(new h3d.VectorImpl@664(reg82 + 0, 0, [missing expr]), null).normalize();
    // toMatrix@4363
    // lerpMatrix@22927
    // initRotateMatrix@4349
    new h3d.Quat@656(new h3d.VectorImpl@664(reg82 + 0, 0, [missing expr]), null).initRotateMatrix(lerpMatrix(null, new h3d.Quat@656(new h3d.VectorImpl@664(reg82 + 0, 0, [missing expr]), null).toMatrix(null), this.thrust));
    // multiply@4352
    new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)), new h3d.Quat@656(new h3d.VectorImpl@664(reg82 + 0, 0, [missing expr]), null));
    // normalize@4350
    new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ)).normalize();
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    if (shouldStop) {
      // set_thrust@8726
      this.strafeX = 0;
      this.strafeY = 0;
      this.strafeZ = 0;
    }
    this.__host = this.__host;
  }

  function getInteraction(): other {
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
    if (get_value(st.$State.CURRENT_MODE).0.ctrl != get_value(st.$State.CURRENT_MODE).0.persoCtrl) {
      return null;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var dmax = if (get_value(st.$State.CURRENT_MODE).0.me.persona.planet != null) {
      $Const.PersonaShipBoardDistancePlanet;
    } else {
      $Const.PersonaShipBoardDistance;
    };
    if (this.status.constructorIndex == 2) {
      var planet = this.status.0;
      var landingPad = this.status.1;
      dmax = if (landingPad != null) {
        dmax * 2;
      } else {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // math_sqrt@15808
        var planetUp.x = get_value(st.$State.CURRENT_MODE).0.me.persona.x - planet.x * 1 / math_sqrt(0);
        var planetUp.y = get_value(st.$State.CURRENT_MODE).0.me.persona.y - planet.y * 1 / math_sqrt(0);
        var planetUp.z = get_value(st.$State.CURRENT_MODE).0.me.persona.z - planet.z * 1 / math_sqrt(0);
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        var _this.x = 0;
        var _this.y = 0;
        var _this.z = 0;
        if (get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions == null) {
          get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions = new h3d.MatrixImpl@649();
        }
        if (get_value(st.$State.CURRENT_MODE).0.s3d.camera.initFlag && 8 == 0) {
          // calcDirections@4116
          get_value(st.$State.CURRENT_MODE).0.s3d.camera.calcDirections();
        }
        _this.x = get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions._11;
        _this.y = get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions._12;
        _this.z = get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions._13;
        var dp = _this.x * planetUp.x + _this.y * planetUp.y + _this.z * planetUp.z;
        dmax * 1 + 3 * dp * dp;
      };
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // allowAccess@9059
    var mine = this.allowAccess(get_value(st.$State.CURRENT_MODE).0.me);
    var act = if (mine) {
      "ActBoardShip";
    } else {
      "ActInspectShip";
    };
    var error = null;
    if (act == "ActBoardShip") {
      // isValidOnLastEdit@9049
      if (!this.isValidOnLastEdit()) {
        error = $Texts.ship_cannot_board_invalid;
      }
    }
    new dynobj@10325()["action"] = act;
    if (!mine) {
    }
    if (this.lastUser == null) {
      // getName@8993
    } else {
      // getName@6895
    }
    new dynobj@10325()["details"] = $Texts.tips_ship_user({user: this.lastUser.getName()});
    new dynobj@10325()["maxDistance"] = dmax;
    new dynobj@10325()["error"] = error;
    return new dynobj@10325();
  }

  function activate() {
    switch (this.status.constructorIndex) {
      case 0:
        return;
        var station = this.status.0;
        var access = this.status.1;
        var building = station;
      case 2:
        var p = this.status.0;
        var landingPad = this.status.1;
        building = landingPad;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // allowAccess@9059
    if (!this.allowAccess(get_value(st.$State.CURRENT_MODE).0.me)) {
      // inspect@9095
      this.inspect();
      return;
    }
    if (building != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip == null) {
      }
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // closure : <none>@23629
      if (building.<none> == null) {
      } else {
        // closure : <none>@23630
      }
      // getEntity@4953
      var elt = get_value(st.$State.CURRENT_MODE).0.getEntity(ent.$Element, building.<none>.<none>, null);
      if (elt != null) {
        elt.parentState.elementsLocalContext.targetShip = this;
        elt.inf();
        return;
      }
      // string@388
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Ship services not found in " + string(building));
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
      logError("spacecraft", getVersion(), "Ship services not found in " + string(building), false, new dynobj@10325(), null, null);
    }
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null == null) {
      var prevStatus = this.status;
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      // getService@12765
      // closure capture
      <construct0>().0 = prevStatus;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@23631
      // enterShip@16903
      get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$ShipPersona).enterShip(this, (success: other, _: Bool) -> {
        if (reg1) {
          // playSfx@9034
          if (success.0.constructorIndex == 2) {
            if (success.1.status == [unknown enum variant]) {
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
              } else {
                // thrown@23
                throw thrown("Can't access game on server")
              }
              // startTakeOff@13525
              get_value(st.$State.CURRENT_MODE).0.shipCtrl.startTakeOff(false);
            }
          }
        }
      });
    } else {
      if (this.lastUser != null) {
      }
      if (null == this) {
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (null == get_value(st.$State.CURRENT_MODE).0.me) {
        if (this.status.constructorIndex == 2) {
          // get_value@15807
          switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
            case 0:
            case 1:
          }
          // getService@12765
          // undock@16906
          get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$ShipPersona).undock(null, null);
        }
      }
    }
  }

  function initObject() {
    // initObject@8899
    this.initObject();
    var reg = this.obj.cullingCollider("region");
    if (reg != null) {
      // getMeshes@3905
      while (reg.getMeshes(null).length > 0) {
        if (reg.getMeshes(null).length <= 0) {
          var o = null;
        }
        o = reg.getMeshes(null).array[0];
        0++;
        o.flags = o.flags || 512;
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this == get_value(st.$State.CURRENT_MODE).0.me.currentShip) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      var shipCtrl = get_value(st.$State.CURRENT_MODE).0.shipCtrl;
      if (shipCtrl != null) {
        // set_ship@13565
      }
    }
    if (this.fx != null) {
      // dispose@9380
      this.fx.dispose();
    }
    this.fx = new gfx.ShipFxManager@1201(this);
    // init@9375
    this.engines = new ent.ux.ship.EngineController@1214(this);
    this.lights = new ent.ux.ship.LightsController@1215(this, this.obj.lightParts);
    this.ftlShield = new gfx.FtlShield@1225(this);
    this.needsBatcherUpdate = true;
  }

  function createObject() {
    // createObject@8851
    this.createObject();
    // calcLandingPoints@9096
    this.calcLandingPoints();
  }

  function removeObject() {
    // removeObject@5390
    this.removeObject();
    if (this.fx != null) {
      // dispose@9380
      this.fx.dispose();
    }
    this.fx = null;
  }

  function getSoundParam(_: <none>): Dynamic {
    if (kind == "SourceType") {
      // isMine@9032
      if (this.isMine()) {
        return "Player";
      }
      return "Other";
    }
    return null;
  }

  function inspect() {}

  function calcLandingPoints() {
    // alloc_array@333
    // <none>@334
    this.landingPoints = <none>(alloc_array([missing expr], 0));
    var eps = 0.1;
    var count = 3;
    // alloc_array@333
    // <none>@334
    var cells = <none>(alloc_array([missing expr], 0));
    var cellWidth = this.obj.collideBox.xMax - this.obj.collideBox.xMin / count;
    var cellHeight = this.obj.collideBox.yMax - this.obj.collideBox.yMin / count;
    // closure capture
    <construct0>().0 = eps;
    // closure capture
    <construct0>().1 = count;
    // closure capture
    <construct0>().2 = cellWidth;
    // closure capture
    <construct0>().3 = cellHeight;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@23660
    var getCellIndex = (x: other, y: Float, _: Float) -> {
      if (x.4.obj.collideBox.zMax <= x.4.obj.collideBox.zMin + x.0) {
        return -1;
      }
      x = y - x.4.obj.collideBox.xMin / x.2;
      y = reg2 - x.4.obj.collideBox.yMin / x.3;
      return y * x.1 + x;
    };
    // closure capture
    <construct0>().0 = cells;
    // closure capture
    <construct0>().1 = getCellIndex;
    // closure : <none>@23661
    var applyZMin = (x: other, y: Float, z: Float, _: Float) -> {
      var index = x.1(y, z);
      if (index == -1) {
        return;
      }
      if (x.0.length <= index) {
      }
      if (null.array[index] == null) {
        // alloc_array@333
        // <none>@334
        if (x.0.length <= index) {
          // __expand@84
          x.0.__expand(index);
        }
        x.0.array[index] = <none>(alloc_array([missing expr], 0));
      }
      var c = if (x.0.length <= index) {
        null;
      } else {
        c.array[index];
      };
      if (c.length != 0) {
        if (c.length <= 0) {
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new h3d.VectorImpl@664(y, z, reg3);
      // <none>@334
      c = <none>(alloc_array([missing expr], 1));
      if (c.length <= 0) {
      }
      if (reg21 == c.array[0].z) {
        // push@64
      }
      if (x.0.length <= index) {
        // __expand@84
        x.0.__expand(index);
      }
      x.0.array[index] = c;
    };
    while (this.obj.collideBoxes.length > 0) {
      if (this.obj.collideBoxes.length <= 0) {
        var b = null;
      }
      b = this.obj.collideBoxes.array[0];
      0++;
      var c.x = b.xMin + b.xMax * 0.5;
      var c.y = b.yMin + b.yMax * 0.5;
      var c.z = b.zMin + b.zMax * 0.5;
      applyZMin(c.x, c.y, b.zMin);
      applyZMin(b.xMin + eps, b.yMin + eps, b.zMin);
      applyZMin(b.xMin + eps, b.yMax - eps, b.zMin);
      applyZMin(b.xMax - eps, b.yMin + eps, b.zMin);
      applyZMin(b.xMax - eps, b.yMax - eps, b.zMin);
    }
    while (cells.length > 0) {
      if (cells.length <= 0) {
        var c = null;
      }
      c = cells.array[0];
      0++;
      if (c == null) {
        continue;
      }
      var x = 0;
      var y = 0;
      while (c.length > 0) {
        if (c.length <= 0) {
          var p = null;
        }
        p = c.array[0];
        0++;
        x = x + p.x;
        y = y + p.y;
      }
      x = x / c.length;
      y = y / c.length;
      if (c.length <= 0) {
      }
      // push@64
    }
    if (this.landingPoints.length == 0) {
      var center.x = this.obj.collideBox.xMin + this.obj.collideBox.xMax * 0.5;
      var center.y = this.obj.collideBox.yMin + this.obj.collideBox.yMax * 0.5;
      var center.z = this.obj.collideBox.zMin + this.obj.collideBox.zMax * 0.5;
      // push@64
      // push@64
      // push@64
      // push@64
      // push@64
    }
  }

  function makeHud(): h2d.Object {
    var soh = null;
    switch (this.status.constructorIndex) {
      case 0:
        // isMine@9032
        if (this.isMine()) {
          return new h2d.Object@425(null);
        }
        if (this.lastUser != null) {
        }
        if (null == this) {
        }
        if (null == null) {
          return null;
        }
        if (this.lastUser != null) {
        }
        if (null == this) {
        }
        soh = new ui.comp.hud.PlayerHud@15433(null, this, null);
      case 1:
        var b = this.status.0;
        var access = this.status.1;
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // allowAccess@9059
        if (!this.allowAccess(get_value(st.$State.CURRENT_MODE).0.me)) {
          return null;
        }
        soh = new ui.comp.hud.SpaceObjectHud@12247(null, "Can't access game on server", this, 0, null);
      case 2:
        if (thrown("Can't access game on server").constructorIndex == 1) {
        } else {
          throw thrown("Can't access game on server")
        }
        if (!this.allowAccess(get_value(st.$State.CURRENT_MODE).0.me)) {
          return null;
        }
        soh = new ui.comp.hud.SpaceObjectHud@12247(null, "Can't access game on server", this, 0, null);
    }
    return soh;
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    if (this.hud != null) {
      this.hud.offsetZ = 5;
      this.hud.cameraRelative = true;
    }
  }

  function canAggro(_: ent.Unit): Bool {
    // check@14
    if (ent.$Enemy.check(u)) {
    }
    if (null != null) {
    }
    return false;
  }

  function canEngage(_: ent.Unit): Bool {
    // check@14
    if (ent.$Enemy.check(u)) {
    }
    if (null != null) {
    }
    return false;
  }

  function getTravelCost(to: ent.System, _: ent.System): Int {
    var outerSpace = false;
    if (this.cinematicSystem != null) {
    }
    if (from != this.currentSystem) {
      if (this.cinematicSystem != null) {
      }
      if (to == this.currentSystem) {
      }
    }
    if (true) {
      // isOuterSpace@9112
      outerSpace = this.isOuterSpace(null);
    }
    if (from == to) {
      if (!outerSpace) {
        // math_ceil@621
        return math_ceil($Const.FTOilStaticCost);
      }
    }
    // getModule@10905
    var mod = this.modules.getModule("Travel");
    if (mod == null) {
      return -1;
    }
    // getAttribute@10723
    var ftlEngineWeightCapacity = mod.getAttribute("FTLEngineWeightCapacity");
    if (ftlEngineWeightCapacity == 0) {
      return -1;
    }
    var distance = 0;
    if (outerSpace) {
      if (this.cinematicSystem != null) {
      }
      var other = if (from == this.currentSystem) {
        to;
      } else {
        from;
      };
      if (this.cinematicSystem != null) {
      }
      // rawDistance@5420
      // rawDistance@5420
    }
    distance = this.rawDistance(this.currentSystem) + this.rawDistance(other) + $Const.PlanetMaxSunDistance + $Const.OuterSpacePlanetDistance;
    // rawDistance@5420
    distance = other.rawDistance(other);
    // getAttribute@10723
    var base = $Const.FTOilStaticCost + $Const.FTOilCostPerNP * distance * $Const.DISTANCE_TO_NANOPARSEC * mod.getAttribute("FTLEngineJumpCost");
    // math_pow@620
    var weightFactor = 1 + math_pow(this.stats.weight / ftlEngineWeightCapacity, $Const.FTOilWeightCostPower);
    // getAttribute@10723
    var reduction = 1 + mod.getAttribute("FTOilConsumptionFactor");
    // getPlayer@9057
    var player = this.getPlayer();
    // isFTLKnown@11315
    if (player.progress.isFTLKnown(other, other)) {
      // getAttribute@10723
      reduction = reduction + mod.getAttribute("FTOilConsumptionFactorOnVisitedPath");
    } else {
      weightFactor = weightFactor * $Const.FTOilCostUndiscovered;
    }
    reduction = 0;
    // math_ceil@621
    return math_ceil(base * weightFactor * reduction);
  }

  function getFrontOffset(): Float {
    return this.obj.collideBox.xMax - this.obj.collideBox.xMin / 2 + 1;
  }

  function skillsModified() {
    if (this.lastUser != null) {
    }
    if (null == this) {
      // event@6967
      this.lastUser.event(ShipSkillsModified(this));
    }
  }

  function rpcSetExplorationSkills__impl(_: hl.types.ArrayObj): Bool {
    // getAvailableSkills@8925
    // checkPresetWithContext@20612
    checkPresetWithContext(newPreset, this.getAvailableSkills(), [unknown enum variant]);
    if (newPreset == null) {
    } else {
      while (newPreset.length > 0) {
        if (newPreset.length <= 0) {
        }
        0++;
        if (newPreset.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(newPreset) == null) {
          }
          if (new hxbit.ArrayProxyData@935(newPreset). == null) {
            new hxbit.ArrayProxyData@935(newPreset). = new hxbit.ArrayProxyData@935(newPreset);
          }
          // bindHost@6884
          newPreset.array[0].bindHost(new hxbit.ArrayProxyData@935(newPreset), 0);
        }
      }
    }
    // set_explorationSkills@8946
    // skillsModified@9103
    this.skillsModified();
    return true;
  }

  function rpcSetCombatSkills__impl(_: hl.types.ArrayObj): Bool {
    // getAvailableSkills@8925
    // checkPresetWithContext@20612
    checkPresetWithContext(newPreset, this.getAvailableSkills(), [unknown enum variant]);
    if (newPreset == null) {
    } else {
      while (newPreset.length > 0) {
        if (newPreset.length <= 0) {
        }
        0++;
        if (newPreset.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(newPreset) == null) {
          }
          if (new hxbit.ArrayProxyData@935(newPreset). == null) {
            new hxbit.ArrayProxyData@935(newPreset). = new hxbit.ArrayProxyData@935(newPreset);
          }
          // bindHost@6884
          newPreset.array[0].bindHost(new hxbit.ArrayProxyData@935(newPreset), 0);
        }
      }
    }
    // set_combatSkills@8949
    // skillsModified@9103
    this.skillsModified();
    return true;
  }

  function rpcSetSkillItemEnabled__impl(skill: Int, enabled: <none>, _: Bool): Bool {
    // get@2580
    var eq = this.equipmentStates.map.get(equipmentId);
    if (eq == null) {
      return false;
    }
    // setSkillEnabled@10732
    eq.setSkillEnabled(skill, enabled);
    // skillsModified@9103
    this.skillsModified();
    return true;
  }

  function adminServerTriggerAsteroidDamage__impl(_: Float) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // closure capture
    <construct0>().0 = damage;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@23665
    // takeDamage@8958
    takeDamage(this, damage, [unknown enum variant], false, (d: other, _: Float) -> {
      var sd = if (d.1.shield != null) {
        d.0 - reg1;
      } else {
        0;
      };
      // rpcIncomingAsteroidHit@9207
      d.1.rpcIncomingAsteroidHit(reg1, sd);
    });
  }

  function serverUpdateAsteroidFieldDamage(_: Float) {
    if (this.lastUser != null) {
    }
    if (null == this) {
    }
    if (null != null) {
      if (this.lastUser != null) {
      }
      if (null == this) {
      }
    }
    if (false) {
      return;
    }
    var asteroidDensity = 0;
    if (this.planet != null) {
      // getAttributeValue@7236
      asteroidDensity = this.planet.getAttributeValue("AsteroidDensity");
    } else {
      if (this.cinematicSystem != null) {
      }
      // hasAttribute@5546
      if (this.currentSystem.hasAttribute("SystemDebris", null)) {
        asteroidDensity = $Const.SystemDebrisDensity;
      }
    }
    if (asteroidDensity == 0) {
      return;
    }
    this.timeSinceLastAsteroidHit = this.timeSinceLastAsteroidHit + dt;
    // math_sqrt@15808
    // math_exp@16702
    var generatingChance = 1 - math_exp(-math_sqrt(asteroidDensity) * dt / $Const.AsteroidDotAverageTimeBetweenHits);
    var averageDot = $Const.AsteroidAverageDot;
    var maxMultiplicator = $Const.AsteroidDotMaxMultiplicator;
    // math_log@624
    // math_exp@16702
    var damageMultiplier = -math_log(random()) + math_exp(-reg19);
    var hitDamage = averageDot * asteroidDensity * this.timeSinceLastAsteroidHit * damageMultiplier;
    hitDamage = 1;
    // closure capture
    <construct0>().0 = hitDamage;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@23666
    // takeDamage@8958
    takeDamage(this, hitDamage, [unknown enum variant], false, (d: other, _: Float) -> {
      var sd = if (d.1.shield != null) {
        d.0 - reg1;
      } else {
        0;
      };
      // rpcIncomingAsteroidHit@9207
      d.1.rpcIncomingAsteroidHit(reg1, sd);
    });
    this.timeSinceLastAsteroidHit = 0;
    // rpcIncomingAsteroidHit@9207
    this.rpcIncomingAsteroidHit(null, null);
  }

  function rpcIncomingAsteroidHit__impl(shieldDamage: other, _: other) {
    hullDamage = if (hullDamage == null) {
      -1;
    } else {
      hullDamage;
    };
    shieldDamage = if (shieldDamage == null) {
      -1;
    } else {
      shieldDamage;
    };
    // executeLocalRPC@8991
    if (!this.executeLocalRPC(52)) {
      return;
    }
    // push@64
  }

  function clientUpdateAsteroidFieldDamage(_: Float) {
    var i = this.asteroidHits.length;
    while (i > 0) {
      i--;
      if (this.asteroidHits.length <= i) {
        var h = null;
      }
      h = this.asteroidHits.array[i];
      // update@9229
      h.update(dt);
      // isDone@9230
      if (h.isDone()) {
        // dispose@9231
        h.dispose();
        if (this.asteroidHits.length <= this.asteroidHits.length - 1) {
        }
        if (this.asteroidHits.length <= i) {
          // __expand@84
          this.asteroidHits.__expand(i);
        }
        this.asteroidHits.array[i] = this.asteroidHits.array[this.asteroidHits.length - 1];
        // pop@63
      }
    }
  }

  function getOuterSpaceDistance(): Float {
    var outerSpaceStarDistance = $Const.OuterSpaceStarDistance;
    var outerSpaceStarDistanceSq = outerSpaceStarDistance * outerSpaceStarDistance;
    if (this.cinematicSystem != null) {
    }
    // rawDistanceSq@5421
    var distanceToStarSq = this.rawDistanceSq(this.currentSystem);
    return 0;
    var outerSpacePlanetDistance = $Const.OuterSpacePlanetDistance;
    var outerSpacePlanetDistanceSq = outerSpacePlanetDistance * outerSpacePlanetDistance;
    var closestPlanetDS = 1000000000000000000000000000000;
    if (this.cinematicSystem != null) {
    }
    if (this.currentSystem.planets == null) {
    }
    while (this.currentSystem.planets.array.length > 0) {
      reg16++;
      if (this.currentSystem.planets.array.length <= 0) {
        var planet = null;
      }
      planet = this.currentSystem.planets.array.array[0];
      // rawDistanceSq@5421
      var ds = this.rawDistanceSq(planet);
      return 0;
      closestPlanetDS = ds;
    }
    // math_sqrt@15808
    var distanceToStar = math_sqrt(distanceToStarSq) - outerSpaceStarDistance;
    // math_sqrt@15808
    var distanceToPlanet = math_sqrt(closestPlanetDS) - outerSpacePlanetDistance;
    return distanceToPlanet;
    return distanceToStar;
  }

  function isOuterSpace(_: other): Bool {
    margin = if (margin == null) {
      0;
    } else {
      margin;
    };
    var outerSpaceStarDistanceSq = $Const.OuterSpaceStarDistance + margin;
    outerSpaceStarDistanceSq = outerSpaceStarDistanceSq * outerSpaceStarDistanceSq;
    if (this.cinematicSystem != null) {
    }
    // rawDistanceSq@5421
    var distanceToStarSq = this.rawDistanceSq(this.currentSystem);
    return false;
    var outerSpacePlanetDistanceSq = $Const.OuterSpacePlanetDistance + margin;
    outerSpacePlanetDistanceSq = outerSpacePlanetDistanceSq * outerSpacePlanetDistanceSq;
    if (this.cinematicSystem != null) {
    }
    if (this.currentSystem.planets == null) {
    }
    while (this.currentSystem.planets.array.length > 0) {
      reg17++;
      if (this.currentSystem.planets.array.length <= 0) {
        var planet = null;
      }
      planet = this.currentSystem.planets.array.array[0];
      // rawDistanceSq@5421
      var ds = this.rawDistanceSq(planet);
      return false;
    }
    return true;
  }

  function getOnBoardSmelterProgress(): Float {
    if (this.onBoardSmelter != null) {
      // getProgress@9217
      return this.onBoardSmelter.getProgress();
    }
    return -1;
  }

  function finishOnBoardCraft__impl(_: <none>): Bool {
    // checkCraft@9220
    if (checkCraft(this, craftKind) != null) {
      return false;
    }
    if (this.lastUser != null) {
    }
    var player = if (null == this) {
      this.lastUser;
    } else {
      null;
    };
    // getPlayer@9057
    if (this.getPlayer() != player) {
      return false;
    }
    // get@532
    var craft = $Data.craft.byId.get(craftKind);
    // getInputItems@20634
    var inputs = getInputItems(craft);
    if (player.storage == null) {
    } else {
      if (player.storage. == null) {
        player.storage. = player.storage;
      }
    }
    // consumeAll@23667
    if (!consumeAll(player.storage, inputs)) {
      return false;
    }
    // getOutputItems@20635
    var outputs = getOutputItems(craft);
    if (player.storage == null) {
    } else {
      if (player.storage. == null) {
        player.storage. = player.storage;
      }
    }
    // storeAll@22109
    var o = new haxe.iterators.ArrayIterator@8845(outputs);
    while (o.hasNext()) {
      o = o.next();
      if (o.count > 0) {
        // event@6967
        player.event(Craft(o.it, o.count));
      }
    }
    return true;
  }

  function setTeleportBackLocation() {
    switch (this.status.constructorIndex) {
      default:
        var b = null;
      case 1:
        var station = this.status.0;
        b = station;
      case 2:
        var landingPad = this.status.1;
        b = landingPad;
    }
    if (b == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Can't set return location, not docked to a building");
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
      logError("spacecraft", getVersion(), "Can't set return location, not docked to a building", false, new dynobj@10325(), null, null);
      return;
    }
    // set_teleportBackLocation@9174
  }

  function getCLID(): Int {
    return ent.$Ship.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@8928
    this.serialize(__ctx);
    // doSerialize@11041
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@8929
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
    schema.isFinal = isClassFinal(ent.$Ship.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@8930
    this.markReferences(mark, from);
    if (this.status != null) {
      // doMarkReferences@23668
      doMarkReferences(this.status, mark, from);
    }
    if (this.lastUser != null) {
      // markReferences@6925
      this.lastUser.markReferences(mark, from);
    }
    if (this.teleportBackLocation != null) {
      this.teleportBackLocation.__bits1(mark, from);
    }
    if (this.targetSystem != null) {
      // markReferences@5561
      this.targetSystem.markReferences(mark, from);
    }
    if (from == null) {
      if (this.storage != null) {
        this.storage.__bits1(mark, from);
      }
      if (this.systems != null) {
        // markReferences@10651
        this.systems.markReferences(mark, from);
      }
    } else {
      if (from == null) {
      } else {
        // hi64get@14398
      }
      var groups = hi64get(from, this.__uid);
      if (groups && 2 != 0) {
        if (this.storage != null) {
          this.storage.__bits1(mark, from);
        }
        if (this.systems != null) {
          // markReferences@10651
          this.systems.markReferences(mark, from);
        }
      }
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@8931
    this.clearReferences(mark);
    if (this.storage != null) {
      if (this.storage.__mark && -2147483648 != 0) {
        // set_storage@9124
      } else {
        this.storage.__bits2(mark);
      }
    }
    if (this.systems != null) {
      if (this.systems.__mark && -2147483648 != 0) {
        // set_systems@9127
      } else {
        // clearReferences@10652
        this.systems.clearReferences(mark);
      }
    }
    // doClearReferences@23669
    var _e = doClearReferences(this.status, mark);
    if (_e != this.status) {
      // set_status@9130
    }
    if (this.lastUser != null) {
      if (this.lastUser.__mark && -2147483648 != 0) {
        // set_lastUser@9136
      } else {
        // clearReferences@7001
        this.lastUser.clearReferences(mark);
      }
    }
    if (this.teleportBackLocation != null) {
      if (this.teleportBackLocation.__mark && -2147483648 != 0) {
        // set_teleportBackLocation@9174
      } else {
        this.teleportBackLocation.__bits2(mark);
      }
    }
    if (this.targetSystem != null) {
      if (this.targetSystem.__mark && -2147483648 != 0) {
        // set_targetSystem@9180
      } else {
        // clearReferences@5562
        this.targetSystem.clearReferences(mark);
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@8932
    this.unserializeInit();
    // set_storage@9124
    // set_systems@9127
    // set_validModel@9133
    this.thrustControl = 1;
    // set_collisionEffectDuration@9141
    // set_remainingForceTime@9165
    // set_collidedThisFrame@9168
    // set_towingPendingCost@9171
    if (new haxe.ds.StringMap@137() == null) {
    } else {
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137(). == null) {
        }
      }
    }
    // set_skillLastUseTime@9177
    this.timeSinceLastAsteroidHit = 0;
    // alloc_array@333
    // <none>@334
    this.asteroidHits = <none>(alloc_array([missing expr], 0));
    this.clientLastLocationId = 0;
    this.needsBatcherUpdate = true;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@8933
    this.unserialize(__ctx);
    // doUnserialize@11042
    doUnserialize(__ctx, this);
  }

  function __net_mark_storage(_: st.Storage): st.Storage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(26);
    }
    return v;
  }

  function set_storage(_: st.Storage): st.Storage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(26);
    }
    this.storage = v;
    return v;
  }

  function get_networkPropStorage(): Int {
    return 26;
  }

  function __net_mark_systems(_: st.ShipSystems): st.ShipSystems {
    if (this.systems != v) {
      // networkSetBit@5031
      this.networkSetBit(27);
    }
    return v;
  }

  function set_systems(_: st.ShipSystems): st.ShipSystems {
    if (this.systems != v) {
      // networkSetBit@5031
      this.networkSetBit(27);
    }
    this.systems = v;
    return v;
  }

  function get_networkPropSystems(): Int {
    return 27;
  }

  function __net_mark_status(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.status, v)) {
      // networkSetBit@5031
      this.networkSetBit(28);
    }
    return v;
  }

  function set_status(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.status, v)) {
      // networkSetBit@5031
      this.networkSetBit(28);
    }
    this.status = v;
    return v;
  }

  function get_networkPropStatus(): Int {
    return 28;
  }

  function __net_mark_validModel(_: Bool): Bool {
    if (this.validModel != v) {
      // networkSetBit@5031
      this.networkSetBit(29);
    }
    return v;
  }

  function set_validModel(_: Bool): Bool {
    if (this.validModel != v) {
      // networkSetBit@5031
      this.networkSetBit(29);
    }
    this.validModel = v;
    return v;
  }

  function get_networkPropValidModel(): Int {
    return 29;
  }

  function __net_mark_lastUser(_: st.Player): st.Player {
    if (this.lastUser != v) {
      // networkSetBit@5031
      this.networkSetBit(30);
    }
    return v;
  }

  function set_lastUser(_: st.Player): st.Player {
    if (this.lastUser != v) {
      // networkSetBit@5031
      this.networkSetBit(30);
    }
    this.lastUser = v;
    return v;
  }

  function get_networkPropLastUser(): Int {
    return 30;
  }

  function __net_mark_maxThrust(_: Float): Float {
    if (this.maxThrust != v) {
      // networkSetBit@5031
      this.networkSetBit(31);
    }
    return v;
  }

  function get_networkPropMaxThrust(): Int {
    return 31;
  }

  function __net_mark_collisionEffectDuration(_: Float): Float {
    if (this.collisionEffectDuration != v) {
      // networkSetBit@5031
      this.networkSetBit(32);
    }
    return v;
  }

  function set_collisionEffectDuration(_: Float): Float {
    if (this.collisionEffectDuration != v) {
      // networkSetBit@5031
      this.networkSetBit(32);
    }
    this.collisionEffectDuration = v;
    return v;
  }

  function get_networkPropCollisionEffectDuration(): Int {
    return 32;
  }

  function __net_mark_strafeDirX(_: Float): Float {
    if (this.strafeDirX != v) {
      // networkSetBit@5031
      this.networkSetBit(33);
    }
    return v;
  }

  function set_strafeDirX(_: Float): Float {
    if (this.strafeDirX != v) {
      // networkSetBit@5031
      this.networkSetBit(33);
    }
    this.strafeDirX = v;
    return v;
  }

  function get_networkPropStrafeDirX(): Int {
    return 33;
  }

  function __net_mark_strafeDirY(_: Float): Float {
    if (this.strafeDirY != v) {
      // networkSetBit@5031
      this.networkSetBit(34);
    }
    return v;
  }

  function set_strafeDirY(_: Float): Float {
    if (this.strafeDirY != v) {
      // networkSetBit@5031
      this.networkSetBit(34);
    }
    this.strafeDirY = v;
    return v;
  }

  function get_networkPropStrafeDirY(): Int {
    return 34;
  }

  function __net_mark_strafeDirZ(_: Float): Float {
    if (this.strafeDirZ != v) {
      // networkSetBit@5031
      this.networkSetBit(35);
    }
    return v;
  }

  function set_strafeDirZ(_: Float): Float {
    if (this.strafeDirZ != v) {
      // networkSetBit@5031
      this.networkSetBit(35);
    }
    this.strafeDirZ = v;
    return v;
  }

  function get_networkPropStrafeDirZ(): Int {
    return 35;
  }

  function __net_mark_strafeBraking(_: Float): Float {
    if (this.strafeBraking != v) {
      // networkSetBit@5031
      this.networkSetBit(36);
    }
    return v;
  }

  function set_strafeBraking(_: Float): Float {
    if (this.strafeBraking != v) {
      // networkSetBit@5031
      this.networkSetBit(36);
    }
    this.strafeBraking = v;
    return v;
  }

  function get_networkPropStrafeBraking(): Int {
    return 36;
  }

  function __net_mark_forceX(_: Float): Float {
    if (this.forceX != v) {
      // networkSetBit@5031
      this.networkSetBit(37);
    }
    return v;
  }

  function set_forceX(_: Float): Float {
    if (this.forceX != v) {
      // networkSetBit@5031
      this.networkSetBit(37);
    }
    this.forceX = v;
    return v;
  }

  function get_networkPropForceX(): Int {
    return 37;
  }

  function __net_mark_forceY(_: Float): Float {
    if (this.forceY != v) {
      // networkSetBit@5031
      this.networkSetBit(38);
    }
    return v;
  }

  function set_forceY(_: Float): Float {
    if (this.forceY != v) {
      // networkSetBit@5031
      this.networkSetBit(38);
    }
    this.forceY = v;
    return v;
  }

  function get_networkPropForceY(): Int {
    return 38;
  }

  function __net_mark_forceZ(_: Float): Float {
    if (this.forceZ != v) {
      // networkSetBit@5031
      this.networkSetBit(39);
    }
    return v;
  }

  function set_forceZ(_: Float): Float {
    if (this.forceZ != v) {
      // networkSetBit@5031
      this.networkSetBit(39);
    }
    this.forceZ = v;
    return v;
  }

  function get_networkPropForceZ(): Int {
    return 39;
  }

  function __net_mark_remainingForceTime(_: Float): Float {
    if (this.remainingForceTime != v) {
      // networkSetBit@5031
      this.networkSetBit(40);
    }
    return v;
  }

  function set_remainingForceTime(_: Float): Float {
    if (this.remainingForceTime != v) {
      // networkSetBit@5031
      this.networkSetBit(40);
    }
    this.remainingForceTime = v;
    return v;
  }

  function get_networkPropRemainingForceTime(): Int {
    return 40;
  }

  function __net_mark_collidedThisFrame(_: Bool): Bool {
    if (this.collidedThisFrame != v) {
      // networkSetBit@5031
      this.networkSetBit(41);
    }
    return v;
  }

  function set_collidedThisFrame(_: Bool): Bool {
    if (this.collidedThisFrame != v) {
      // networkSetBit@5031
      this.networkSetBit(41);
    }
    this.collidedThisFrame = v;
    return v;
  }

  function get_networkPropCollidedThisFrame(): Int {
    return 41;
  }

  function __net_mark_towingPendingCost(_: Float): Float {
    if (this.towingPendingCost != v) {
      // networkSetBit@5031
      this.networkSetBit(42);
    }
    return v;
  }

  function set_towingPendingCost(_: Float): Float {
    if (this.towingPendingCost != v) {
      // networkSetBit@5031
      this.networkSetBit(42);
    }
    this.towingPendingCost = v;
    return v;
  }

  function get_networkPropTowingPendingCost(): Int {
    return 42;
  }

  function __net_mark_teleportBackLocation(_: ent.Building): ent.Building {
    if (this.teleportBackLocation != v) {
      // networkSetBit@5031
      this.networkSetBit(43);
    }
    return v;
  }

  function set_teleportBackLocation(_: ent.Building): ent.Building {
    if (this.teleportBackLocation != v) {
      // networkSetBit@5031
      this.networkSetBit(43);
    }
    this.teleportBackLocation = v;
    return v;
  }

  function get_networkPropTeleportBackLocation(): Int {
    return 43;
  }

  function __net_mark_skillLastUseTime(_: hxbit.MapData): hxbit.MapData {
    if (this.skillLastUseTime != v) {
      // networkSetBit@5031
      this.networkSetBit(44);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 44);
      }
    }
    return v;
  }

  function set_skillLastUseTime(_: hxbit.MapData): hxbit.MapData {
    if (this.skillLastUseTime != v) {
      // networkSetBit@5031
      this.networkSetBit(44);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 44);
      }
    }
    this.skillLastUseTime = v;
    return v;
  }

  function get_networkPropSkillLastUseTime(): Int {
    return 44;
  }

  function __net_mark_targetSystem(_: ent.System): ent.System {
    if (this.targetSystem != v) {
      // networkSetBit@5031
      this.networkSetBit(45);
    }
    return v;
  }

  function set_targetSystem(_: ent.System): ent.System {
    if (this.targetSystem != v) {
      // networkSetBit@5031
      this.networkSetBit(45);
    }
    this.targetSystem = v;
    return v;
  }

  function get_networkPropTargetSystem(): Int {
    return 45;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@8954
        this.networkSetBitCond(b);
      case 26:
        // networkSetBit@5031
        this.networkSetBit(26);
      case 27:
        // networkSetBit@5031
        this.networkSetBit(27);
      case 28:
        // networkSetBit@5031
        this.networkSetBit(28);
      case 29:
        // networkSetBit@5031
        this.networkSetBit(29);
      case 30:
        // networkSetBit@5031
        this.networkSetBit(30);
      case 31:
        // networkSetBit@5031
        this.networkSetBit(31);
      case 32:
        // networkSetBit@5031
        this.networkSetBit(32);
      case 33:
        // networkSetBit@5031
        this.networkSetBit(33);
      case 34:
        // networkSetBit@5031
        this.networkSetBit(34);
      case 35:
        // networkSetBit@5031
        this.networkSetBit(35);
      case 36:
        // networkSetBit@5031
        this.networkSetBit(36);
      case 37:
        // networkSetBit@5031
        this.networkSetBit(37);
      case 38:
        // networkSetBit@5031
        this.networkSetBit(38);
      case 39:
        // networkSetBit@5031
        this.networkSetBit(39);
      case 40:
        // networkSetBit@5031
        this.networkSetBit(40);
      case 41:
        // networkSetBit@5031
        this.networkSetBit(41);
      case 42:
        // networkSetBit@5031
        this.networkSetBit(42);
      case 43:
        // networkSetBit@5031
        this.networkSetBit(43);
      case 44:
        // networkSetBit@5031
        this.networkSetBit(44);
      case 45:
        // networkSetBit@5031
        this.networkSetBit(45);
    }
  }

  function netSetTargetSystem(_: ent.System) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 28, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(28, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 28);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 28, null)) {
          continue;
        }
        if (s == null) {
        }
        if (s. == null) {
          s. = s;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(s);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 28, null));
      }
      return;
    }
    // netSetTargetSystem__impl@8987
    this.netSetTargetSystem__impl(s);
  }

  function _strafe(dir: Int, braking: other, _: Float) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@9023
        if (!this.networkAllow(2, 29, this.__host.self.ownerObject)) {
          // networkGetName@9215
          var fieldName = this.networkGetName(29, true);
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
      this.__host.beforeRPC(this, 29);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 29, null)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(loc);
        if (dir == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(dir.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(dir.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(dir.z);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(braking);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 29, null));
      }
    }
    // _strafe__impl@9011
    this._strafe__impl(loc, dir, braking);
  }

  function setMaxThrust(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 30, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(30, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 30);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 30, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(v);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 30, null));
      }
      return;
    }
    // setMaxThrust__impl@9022
    this.setMaxThrust__impl(v);
  }

  function onPlanetCrashed() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 31);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 31, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 31, null));
        }
        return;
      }
    }
    // onPlanetCrashed__impl@9024
    this.onPlanetCrashed__impl();
  }

  function onDockTo(access: other, immediate: other, fromMat: other, _: other) {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 32);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 32, null)) {
            continue;
          }
          // addInt64@5123
          this.__host.clients.array[0].ctx.addInt64(sta);
          if (access == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(access.room);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(access.slot);
          // addBool@5126
          this.__host.clients.array[0].ctx.addBool(immediate);
          if (fromMat == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromMat.qw);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromMat.qx);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromMat.qy);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromMat.qz);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromMat.x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromMat.y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromMat.z);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 32, null));
        }
        return;
      }
    }
    // onDockTo__impl@9035
    onDockTo__impl(this, sta, access, immediate, fromMat);
  }

  function onUndockFrom(access: other, instanceBeforeTakeOff: other, immediate: Int, _: Bool) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 33);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 33, null)) {
            continue;
          }
          // addInt64@5123
          this.__host.clients.array[0].ctx.addInt64(sta);
          if (access == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(access.room);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(access.slot);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(instanceBeforeTakeOff);
          // addBool@5126
          this.__host.clients.array[0].ctx.addBool(immediate);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 33, null));
        }
        return;
      }
    }
    // onUndockFrom__impl@9036
    onUndockFrom__impl(this, sta, access, instanceBeforeTakeOff, immediate);
  }

  function onPlanetLanded() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 34);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 34, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 34, null));
        }
        return;
      }
    }
    // onPlanetLanded__impl@9037
    this.onPlanetLanded__impl();
  }

  function onLandToPad(from: other, _: other) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 35);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 35, null)) {
            continue;
          }
          // addInt64@5123
          this.__host.clients.array[0].ctx.addInt64(b);
          if (from == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(from.qw);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(from.qx);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(from.qy);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(from.qz);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(from.x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(from.y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(from.z);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 35, null));
        }
        return;
      }
    }
    // onLandToPad__impl@9038
    this.onLandToPad__impl(b, from);
  }

  function onLiftOff(_: other) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 36);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 36, null)) {
            continue;
          }
          // addInt64@5123
          this.__host.clients.array[0].ctx.addInt64(b);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 36, null));
        }
        return;
      }
    }
    // onLiftOff__impl@9039
    this.onLiftOff__impl(b);
  }

  function mining(planet: Float, resId: ent.Planet, skillKind: Int, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 37, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(37, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 37);
      // closure : <none>@23670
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 37, onResult.<none>.<none>)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(dt);
        if (planet == null) {
        }
        if (planet. == null) {
          planet. = planet;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(planet);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(resId);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(skillKind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 37, onResult.<none>.<none>));
      }
      return;
    }
    // mining__impl@9042
    var _v = mining__impl(this, dt, planet, resId, skillKind);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function gatherGeyser(planet: Float, resId: ent.Planet, skillKind: Int, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 38, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(38, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 38);
      // closure : <none>@23671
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 38, onResult.<none>.<none>)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(dt);
        if (planet == null) {
        }
        if (planet. == null) {
          planet. = planet;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(planet);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(resId);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(skillKind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 38, onResult.<none>.<none>));
      }
      return;
    }
    // gatherGeyser__impl@9043
    var _v = gatherGeyser__impl(this, dt, planet, resId, skillKind);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function gatherWater(planet: Float, skillKind: ent.Planet, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 39, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(39, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 39);
      // closure : <none>@23672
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 39, onResult.<none>.<none>)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(dt);
        if (planet == null) {
        }
        if (planet. == null) {
          planet. = planet;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(planet);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(skillKind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 39, onResult.<none>.<none>));
      }
      return;
    }
    // gatherWater__impl@9044
    var _v = this.gatherWater__impl(dt, planet, skillKind);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function shellBomb(resId: ent.Planet, onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 40, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(40, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 40);
      // closure : <none>@23673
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 40, onResult.<none>.<none>)) {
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
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 40, onResult.<none>.<none>));
      }
      return;
    }
    // shellBomb__impl@9045
    var _v = this.shellBomb__impl(planet, resId);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function consumeAmmo(amount: <none>, _: Int) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 41, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(41, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 41);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 41, null)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(kind);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(amount);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 41, null));
      }
      return;
    }
    // consumeAmmo__impl@9046
    this.consumeAmmo__impl(kind, amount);
  }

  function scanResource(resId: ent.Planet, onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 42, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(42, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 42);
      // closure : <none>@23674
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 42, onResult.<none>.<none>)) {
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
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 42, onResult.<none>.<none>));
      }
      return;
    }
    // scanResource__impl@9047
    var _v = this.scanResource__impl(planet, resId);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function clientApplyEngineColors(_: <none>) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@9023
        if (!this.networkAllow(2, 43, this.__host.self.ownerObject)) {
          // networkGetName@9215
          var fieldName = this.networkGetName(43, true);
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
      this.__host.beforeRPC(this, 43);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 43, null)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(id);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 43, null));
      }
    }
    // clientApplyEngineColors__impl@9067
    this.clientApplyEngineColors__impl(id);
  }

  function playFtlSequence(fromPos: ent.System, initialHull: other, discoverSystem: Float, toPO: Bool, _: other) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 44);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 44, null)) {
            continue;
          }
          if (from == null) {
          }
          if (from. == null) {
            from. = from;
          }
          // addKnownRef@5305
          this.__host.clients.array[0].ctx.addKnownRef(from);
          if (fromPos == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromPos.x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromPos.y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fromPos.z);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(initialHull);
          // addBool@5126
          this.__host.clients.array[0].ctx.addBool(discoverSystem);
          if (toPO == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(toPO.qw);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(toPO.qx);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(toPO.qy);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(toPO.qz);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(toPO.x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(toPO.y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(toPO.z);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 44, null));
        }
        return;
      }
    }
    // playFtlSequence__impl@9070
    playFtlSequence__impl(this, from, fromPos, initialHull, discoverSystem, toPO);
  }

  function teleportBack(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 45, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(45, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 45);
      // closure : <none>@23675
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 45, onResult.<none>.<none>)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 45, onResult.<none>.<none>));
      }
      return;
    }
    // teleportBack__impl@9085
    var _v = this.teleportBack__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function playerTravelTo(adjust: ent.System, pathwayPointInfo: Float, onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 46, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(46, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 46);
      // closure : <none>@23676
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 46, onResult.<none>.<none>)) {
          continue;
        }
        if (to == null) {
        }
        if (to. == null) {
          to. = to;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(to);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(adjust);
        if (pathwayPointInfo == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        if (pathwayPointInfo.holder != null) {
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 || 1 + 1);
        if (0 || 1 && 1 != 0) {
          if (pathwayPointInfo.holder == null) {
          }
          if (pathwayPointInfo.holder. == null) {
            pathwayPointInfo.holder. = pathwayPointInfo.holder;
          }
          // addKnownRef@5305
          this.__host.clients.array[0].ctx.addKnownRef(pathwayPointInfo.holder);
        }
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(pathwayPointInfo.toHolder);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 46, onResult.<none>.<none>));
      }
      return;
    }
    // playerTravelTo__impl@9086
    var _v = this.playerTravelTo__impl(to, adjust, pathwayPointInfo);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function hitBody(normalY: Float, normalZ: Float, _: Float) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@9023
        if (!this.networkAllow(2, 47, this.__host.self.ownerObject)) {
          // networkGetName@9215
          var fieldName = this.networkGetName(47, true);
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
      this.__host.beforeRPC(this, 47);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 47, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(normalX);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(normalY);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(normalZ);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 47, null));
      }
    }
    // hitBody__impl@9088
    this.hitBody__impl(normalX, normalY, normalZ);
  }

  function rpcSetExplorationSkills(onResult: hl.types.ArrayObj, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 48, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(48, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 48);
      // closure : <none>@23677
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 48, onResult.<none>.<none>)) {
          continue;
        }
        if (newPreset == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(newPreset.length + 1);
        while (newPreset.length > 0) {
          if (newPreset.length <= 0) {
          }
          0++;
          if (newPreset.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10220
          newPreset.array[0].serialize(this.__host.clients.array[0].ctx);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 48, onResult.<none>.<none>));
      }
      return;
    }
    // rpcSetExplorationSkills__impl@9104
    var _v = this.rpcSetExplorationSkills__impl(newPreset);
    if (onResult != null) {
    }
  }

  function rpcSetCombatSkills(onResult: hl.types.ArrayObj, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 49, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(49, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 49);
      // closure : <none>@23678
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 49, onResult.<none>.<none>)) {
          continue;
        }
        if (newPreset == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(newPreset.length + 1);
        while (newPreset.length > 0) {
          if (newPreset.length <= 0) {
          }
          0++;
          if (newPreset.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10220
          newPreset.array[0].serialize(this.__host.clients.array[0].ctx);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 49, onResult.<none>.<none>));
      }
      return;
    }
    // rpcSetCombatSkills__impl@9105
    var _v = this.rpcSetCombatSkills__impl(newPreset);
    if (onResult != null) {
    }
  }

  function rpcSetSkillItemEnabled(skill: Int, enabled: <none>, onResult: Bool, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 50, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(50, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 50);
      // closure : <none>@23679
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 50, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(equipmentId);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(skill);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(enabled);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 50, onResult.<none>.<none>));
      }
      return;
    }
    // rpcSetSkillItemEnabled__impl@9106
    var _v = this.rpcSetSkillItemEnabled__impl(equipmentId, skill, enabled);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminServerTriggerAsteroidDamage(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 51, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(51, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 51);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 51, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(damage);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 51, null));
      }
      return;
    }
    // adminServerTriggerAsteroidDamage__impl@9107
    this.adminServerTriggerAsteroidDamage__impl(damage);
  }

  function rpcIncomingAsteroidHit(shieldDamage: other, _: other) {
    hullDamage = if (hullDamage == null) {
      -1;
    } else {
      hullDamage;
    };
    shieldDamage = if (shieldDamage == null) {
      -1;
    } else {
      shieldDamage;
    };
    if (this.__host == null) {
      return;
    }
    if (this.__host.isAuth) {
      if (reg5. == null) {
        reg5. = reg5;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg5, 52);
      this.__host.totalSentBytes();
      this.__host.isDispatching = true;
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        reg15++;
        // networkAllow@9023
        if (this.networkAllow(2, 52, this.__host.clients.array[0].ownerObject)) {
          if (this.__host.clients.array[0] == null) {
            if (this.__host.isAuth) {
            }
          }
          this.__host.ctx = this.__host.clients.array[0].ctx;
          this.__host.targetClient = this.__host.clients.array[0];
          if (this == null) {
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 <= beginRPC(this.__host, this.__host.ctx, this, 52, null)) {
            // addFloat@5124
            this.__host.ctx.addFloat(hullDamage);
            // addFloat@5124
            this.__host.ctx.addFloat(shieldDamage);
            // endRPC@5264
            this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 52, null));
            if (!this.__host.isAuth) {
              // flushSend@5284
              this.__host.flushSend();
            }
          }
        }
      }
      this.__host.isDispatching = false;
      if (this.__host.targetClient == null) {
        if (this.__host.isAuth) {
        }
      }
      this.__host.ctx = this.__host.targetClient.ctx;
      this.__host.targetClient = this.__host.targetClient;
      // networkAllow@9023
      if (reg5.networkAllow(2, 52, this.__host.self.ownerObject)) {
        // rpcIncomingAsteroidHit__impl@9109
        reg5.rpcIncomingAsteroidHit__impl(hullDamage, shieldDamage);
      }
    } else {
      // networkAllow@9023
      if (!reg5.networkAllow(6, 52, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = reg5.networkGetName(52, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (reg5. == null) {
        reg5. = reg5;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg5, 52);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (reg5. == null) {
          reg5. = reg5;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, reg5, 52, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(reg24);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(reg25);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, reg5, 52, null));
      }
    }
  }

  function finishOnBoardCraft(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9023
      if (!this.networkAllow(1, 53, this.__host.self.ownerObject)) {
        // networkGetName@9215
        var fieldName = this.networkGetName(53, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 53);
      // closure : <none>@23680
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 53, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(craftKind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 53, onResult.<none>.<none>));
      }
      return;
    }
    // finishOnBoardCraft__impl@9114
    var _v = this.finishOnBoardCraft__impl(craftKind);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@8974
    this.networkFlush(ctx);
    if (b1 && 67108864 != 0) {
      if (this.storage == null) {
      } else {
        if (this.storage. == null) {
          this.storage. = this.storage;
        }
      }
      ctx.input(this.storage);
    }
    if (b1 && 134217728 != 0) {
      if (this.systems == null) {
      } else {
        if (this.systems. == null) {
          this.systems. = this.systems;
        }
      }
      ctx.input(this.systems);
    }
    if (b1 && 268435456 != 0) {
      // set@533
      ctx.usedEnums.set("ent.ShipStatus", true);
      // doSerialize@23499
      doSerialize(ctx, this.status);
    }
    if (b1 && 536870912 != 0) {
      // addBool@5126
      ctx.addBool(this.validModel);
    }
    if (b2 && 1 != 0) {
      if (this.lastUser == null) {
      } else {
        if (this.lastUser. == null) {
          this.lastUser. = this.lastUser;
        }
      }
      ctx.input(this.lastUser);
    }
    if (b2 && 2 != 0) {
      // addFloat@5124
      ctx.addFloat(this.maxThrust);
    }
    if (b2 && 4 != 0) {
      // addFloat@5124
      ctx.addFloat(this.collisionEffectDuration);
    }
    if (b2 && 8 != 0) {
      // addFloat@5124
      ctx.addFloat(this.strafeDirX);
    }
    if (b2 && 16 != 0) {
      // addFloat@5124
      ctx.addFloat(this.strafeDirY);
    }
    if (b2 && 32 != 0) {
      // addFloat@5124
      ctx.addFloat(this.strafeDirZ);
    }
    if (b2 && 64 != 0) {
      // addFloat@5124
      ctx.addFloat(this.strafeBraking);
    }
    if (b2 && 128 != 0) {
      // addFloat@5124
      ctx.addFloat(this.forceX);
    }
    if (b2 && 256 != 0) {
      // addFloat@5124
      ctx.addFloat(this.forceY);
    }
    if (b2 && 512 != 0) {
      // addFloat@5124
      ctx.addFloat(this.forceZ);
    }
    if (b2 && 1024 != 0) {
      // addFloat@5124
      ctx.addFloat(this.remainingForceTime);
    }
    if (b2 && 2048 != 0) {
      // addBool@5126
      ctx.addBool(this.collidedThisFrame);
    }
    if (b2 && 4096 != 0) {
      // addFloat@5124
      ctx.addFloat(this.towingPendingCost);
    }
    if (b2 && 8192 != 0) {
      if (this.teleportBackLocation == null) {
      } else {
        if (this.teleportBackLocation. == null) {
          this.teleportBackLocation. = this.teleportBackLocation;
        }
      }
      ctx.input(this.teleportBackLocation);
    }
    if (b2 && 16384 != 0) {
      if (this.skillLastUseTime == null) {
      }
      if (this.skillLastUseTime.map == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // alloc_array@333
        // <none>@334
        // keys@536
        while (this.skillLastUseTime.map.keys().hasNext()) {
          // push@64
        }
        // addInt@5121
        ctx.addInt(reg25.length + 1);
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          // addString@5139
          ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
          // get@532
          // addFloat@5124
          ctx.addFloat(this.skillLastUseTime.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
        }
      }
    }
    if (b2 && 32768 != 0) {
      if (this.targetSystem == null) {
      } else {
        if (this.targetSystem. == null) {
          this.targetSystem. = this.targetSystem;
        }
      }
      ctx.input(this.targetSystem);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@8975
    this.networkSync(ctx);
    if (this.__bits1 && 67108864 != 0) {
      this.__host.isSyncingProperty = 26;
      // set_storage@9124
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 134217728 != 0) {
      this.__host.isSyncingProperty = 27;
      // set_systems@9127
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 268435456 != 0) {
      this.__host.isSyncingProperty = 28;
      // doUnserialize@23500
      var __e = doUnserialize(ctx);
      // set_status@9130
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 536870912 != 0) {
      this.__host.isSyncingProperty = 29;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_validModel@9133
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 1 != 0) {
      this.__host.isSyncingProperty = 30;
      // set_lastUser@9136
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 2 != 0) {
      this.__host.isSyncingProperty = 31;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_maxThrust@9020
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 4 != 0) {
      this.__host.isSyncingProperty = 32;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_collisionEffectDuration@9141
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 8 != 0) {
      this.__host.isSyncingProperty = 33;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_strafeDirX@9144
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 16 != 0) {
      this.__host.isSyncingProperty = 34;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_strafeDirY@9147
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 32 != 0) {
      this.__host.isSyncingProperty = 35;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_strafeDirZ@9150
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 64 != 0) {
      this.__host.isSyncingProperty = 36;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_strafeBraking@9153
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 128 != 0) {
      this.__host.isSyncingProperty = 37;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_forceX@9156
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 256 != 0) {
      this.__host.isSyncingProperty = 38;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_forceY@9159
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 512 != 0) {
      this.__host.isSyncingProperty = 39;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_forceZ@9162
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 1024 != 0) {
      this.__host.isSyncingProperty = 40;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_remainingForceTime@9165
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 2048 != 0) {
      this.__host.isSyncingProperty = 41;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_collidedThisFrame@9168
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 4096 != 0) {
      this.__host.isSyncingProperty = 42;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_towingPendingCost@9171
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 8192 != 0) {
      this.__host.isSyncingProperty = 43;
      // set_teleportBackLocation@9174
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 16384 != 0) {
      this.__host.isSyncingProperty = 44;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        while (ctx.getInt() > 0) {
          ctx.getInt()--;
          // getString@5142
          var k0 = ctx.getString();
          // getFloat@358
          var v0 = ctx.input.getFloat(ctx.inPos);
          ctx.inPos = ctx.inPos + 4;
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
      // set_skillLastUseTime@9177
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits2 && 32768 != 0) {
      this.__host.isSyncingProperty = 45;
      // set_targetSystem@9180
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@8976
    var mask = this.getVisibilityMask(groups) || 12287 << 32 || -268435456 && haxe._Int64.$Int64_Impl_.MASK;
    if (groups && 2 != 0) {
      mask = mask || 4096 << 32 || 201326592 && haxe._Int64.$Int64_Impl_.MASK;
    }
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@8977
    this.networkInitProxys();
    if (new haxe.ds.StringMap@137() == null) {
    } else {
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137(). == null) {
        }
      }
    }
    // set_skillLastUseTime@9177
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (28 > __id) {
      // networkRPC@8978
      return reg4.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var s = null;
        // getRef@5162
        s = __ctx.getRef(ent.$System, ent.$System.__clid);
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 28, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // netSetTargetSystem__impl@8987
        reg4.netSetTargetSystem__impl(s);
      case 29:
        var loc = null;
        var dir = null;
        var braking = null;
        // getInt@5133
        loc = __ctx.getInt();
        // getInt@5133
        var fbits = __ctx.getInt();
        dir = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          var x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
        };
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        braking = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@9023
            if (!reg4.networkAllow(2, 29, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 29);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg24++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 29, null)) {
                  // addInt@5121
                  this.__host.ctx.addInt(loc);
                  if (dir == null) {
                    // addByte@5118
                    this.__host.ctx.addByte(0);
                  }
                  // addInt@5121
                  this.__host.ctx.addInt(0 + 1);
                  // addFloat@5124
                  this.__host.ctx.addFloat(dir.x);
                  // addFloat@5124
                  this.__host.ctx.addFloat(dir.y);
                  // addFloat@5124
                  this.__host.ctx.addFloat(dir.z);
                  // addFloat@5124
                  this.__host.ctx.addFloat(braking);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 29, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // _strafe__impl@9011
        reg4._strafe__impl(loc, dir, braking);
      case 30:
        var v = null;
        // getFloat@358
        v = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 30, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setMaxThrust__impl@9022
        reg4.setMaxThrust__impl(v);
      case 31:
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
        // onPlanetCrashed__impl@9024
        reg4.onPlanetCrashed__impl();
      case 32:
        var sta = null;
        var access = null;
        var immediate = null;
        var fromMat = null;
        // getInt64@362
        var v0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
        // getInt@5133
        fbits = __ctx.getInt();
        access = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getInt@5133
          var v1 = __ctx.getInt();
          var room_ = v1;
          // getInt@5133
          var slot_ = __ctx.getInt();
          {room: room_, slot: slot_};
        };
        reg7++;
        __ctx.inPos = reg7;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        immediate = false;
        // getInt@5133
        fbits = __ctx.getInt();
        v0 = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          var qw_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var qx_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var qy_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var qz_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {qw: qw_, qx: qx_, qy: qy_, qz: qz_, x: x_, y: y_, z: z_};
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
            return false;
          }
        }
        // onDockTo__impl@9035
        onDockTo__impl(reg4, v0, access, immediate, v0);
      case 33:
        sta = null;
        access = null;
        var instanceBeforeTakeOff = null;
        immediate = null;
        // getInt64@362
        v0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
        // getInt@5133
        fbits = __ctx.getInt();
        access = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getInt@5133
          v1 = __ctx.getInt();
          room_ = v1;
          // getInt@5133
          slot_ = __ctx.getInt();
          {room: room_, slot: slot_};
        };
        // getInt@5133
        instanceBeforeTakeOff = __ctx.getInt();
        reg24++;
        __ctx.inPos = reg24;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        immediate = false;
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
        // onUndockFrom__impl@9036
        onUndockFrom__impl(reg4, v0, access, instanceBeforeTakeOff, immediate);
      case 34:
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
        // onPlanetLanded__impl@9037
        reg4.onPlanetLanded__impl();
      case 35:
        var b = null;
        var from = null;
        // getInt64@362
        v0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
        // getInt@5133
        fbits = __ctx.getInt();
        v0 = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          qw_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qx_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qy_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qz_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {qw: qw_, qx: qx_, qy: qy_, qz: qz_, x: x_, y: y_, z: z_};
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
            return false;
          }
        }
        // onLandToPad__impl@9038
        reg4.onLandToPad__impl(v0, v0);
      case 36:
        b = null;
        // getInt64@362
        v0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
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
        // onLiftOff__impl@9039
        reg4.onLiftOff__impl(v0);
      case 37:
        var dt = null;
        var planet = null;
        var resId = null;
        var skillKind = null;
        // getFloat@358
        dt = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getRef@5162
        planet = __ctx.getRef(ent.$Planet, ent.$Planet.__clid);
        // getInt@5133
        resId = __ctx.getInt();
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 37, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // mining__impl@9042
        var result = mining__impl(reg4, dt, planet, resId, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        if (reg36 == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(reg36.length + 1);
          while (result.length > 0) {
            if (result.length <= 0) {
            }
            0++;
            if (result.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            // serialize@7176
            result.array[0].serialize(__ctx);
          }
        }
      case 38:
        dt = null;
        planet = null;
        resId = null;
        skillKind = null;
        // getFloat@358
        dt = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getRef@5162
        planet = __ctx.getRef(ent.$Planet, ent.$Planet.__clid);
        // getInt@5133
        resId = __ctx.getInt();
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 38, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // gatherGeyser__impl@9043
        result = gatherGeyser__impl(reg4, dt, planet, resId, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addInt@5121
        __ctx.addInt(result);
      case 39:
        dt = null;
        planet = null;
        skillKind = null;
        // getFloat@358
        dt = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getRef@5162
        planet = __ctx.getRef(ent.$Planet, ent.$Planet.__clid);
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 39, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // gatherWater__impl@9044
        result = reg4.gatherWater__impl(dt, planet, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addInt@5121
        __ctx.addInt(result);
      case 40:
        planet = null;
        resId = null;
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 40, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // shellBomb__impl@9045
        result = reg4.shellBomb__impl(planet, resId);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        if (reg36 == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(reg36.length + 1);
          while (result.length > 0) {
            if (result.length <= 0) {
            }
            0++;
            if (result.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            // serialize@7176
            result.array[0].serialize(__ctx);
          }
        }
      case 41:
        var kind = null;
        var amount = null;
        // getString@5142
        v0 = __ctx.getString();
        // getInt@5133
        amount = __ctx.getInt();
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 41, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // consumeAmmo__impl@9046
        reg4.consumeAmmo__impl(v0, amount);
      case 42:
        planet = null;
        resId = null;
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 42, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // scanResource__impl@9047
        result = reg4.scanResource__impl(planet, resId);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 43:
        var id = null;
        // getString@5142
        v0 = __ctx.getString();
        id = v0;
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
            // networkAllow@9023
            if (!reg4.networkAllow(2, 43, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 43);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 43, null)) {
                  // addString@5139
                  this.__host.ctx.addString(id);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 43, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // clientApplyEngineColors__impl@9067
        reg4.clientApplyEngineColors__impl(id);
      case 44:
        from = null;
        var fromPos = null;
        var initialHull = null;
        var discoverSystem = null;
        var toPO = null;
        // getRef@5162
        from = __ctx.getRef(ent.$System, ent.$System.__clid);
        // getInt@5133
        fbits = __ctx.getInt();
        fromPos = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
        };
        // getFloat@358
        initialHull = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        reg7++;
        __ctx.inPos = reg7;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        discoverSystem = false;
        // getInt@5133
        fbits = __ctx.getInt();
        v0 = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          qw_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qx_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qy_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qz_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {qw: qw_, qx: qx_, qy: qy_, qz: qz_, x: x_, y: y_, z: z_};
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
            return false;
          }
        }
        // playFtlSequence__impl@9070
        playFtlSequence__impl(reg4, from, fromPos, initialHull, discoverSystem, v0);
      case 45:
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 45, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // teleportBack__impl@9085
        result = reg4.teleportBack__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 46:
        var to = null;
        var adjust = null;
        var pathwayPointInfo = null;
        // getRef@5162
        to = __ctx.getRef(ent.$System, ent.$System.__clid);
        // getFloat@358
        adjust = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getInt@5133
        fbits = __ctx.getInt();
        pathwayPointInfo = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var holder_ = null;
          if (fbits && 1 != 0) {
            // getRef@5162
            holder_ = __ctx.getRef(ent.b.$PathwayHolder, ent.b.$PathwayHolder.__clid);
          }
          reg24++;
          __ctx.inPos = reg24;
          // get@351
          var toHolder_ = if (__ctx.input.get(__ctx.inPos) != 0) {
            true;
          } else {
            false;
          };
          {holder: holder_, toHolder: toHolder_};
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 46, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // playerTravelTo__impl@9086
        result = reg4.playerTravelTo__impl(to, adjust, pathwayPointInfo);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 47:
        var normalX = null;
        var normalY = null;
        var normalZ = null;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        normalX = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        normalY = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        normalZ = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@9023
            if (!reg4.networkAllow(2, 47, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 47);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              // get_rpcClient@5249
              if (this.__host.clients.array[0] != this.__host.get_rpcClient()) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 47, null)) {
                  // addFloat@5124
                  this.__host.ctx.addFloat(normalX);
                  // addFloat@5124
                  this.__host.ctx.addFloat(normalY);
                  // addFloat@5124
                  this.__host.ctx.addFloat(normalZ);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 47, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
          }
        }
        // hitBody__impl@9088
        reg4.hitBody__impl(normalX, normalY, normalZ);
      case 48:
        var newPreset = null;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          newPreset = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          newPreset = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg25++;
            reg42++;
            __ctx.inPos = reg42;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              var e0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@10226
            e0 = doUnserialize(__ctx);
            if (newPreset.length <= 0) {
              // __expand@84
              newPreset.__expand(0);
            }
            newPreset.array[0] = e0;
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 48, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcSetExplorationSkills__impl@9104
        result = reg4.rpcSetExplorationSkills__impl(newPreset);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 49:
        newPreset = null;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          newPreset = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          newPreset = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg25++;
            reg42++;
            __ctx.inPos = reg42;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              e0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@10226
            e0 = doUnserialize(__ctx);
            if (newPreset.length <= 0) {
              // __expand@84
              newPreset.__expand(0);
            }
            newPreset.array[0] = e0;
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 49, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcSetCombatSkills__impl@9105
        result = reg4.rpcSetCombatSkills__impl(newPreset);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 50:
        var equipmentId = null;
        var skill = null;
        var enabled = null;
        // getInt@5133
        v0 = __ctx.getInt();
        equipmentId = v0;
        // getString@5142
        v0 = __ctx.getString();
        reg24++;
        __ctx.inPos = reg24;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        enabled = false;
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 50, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcSetSkillItemEnabled__impl@9106
        result = reg4.rpcSetSkillItemEnabled__impl(equipmentId, v0, enabled);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 51:
        var damage = null;
        // getFloat@358
        damage = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 51, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminServerTriggerAsteroidDamage__impl@9107
        reg4.adminServerTriggerAsteroidDamage__impl(damage);
      case 52:
        var hullDamage = null;
        var shieldDamage = null;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        hullDamage = __ctx.input.getFloat(__ctx.inPos);
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        shieldDamage = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@9023
            if (!reg4.networkAllow(0, 52, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 52);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              // networkAllow@9023
              if (this.networkAllow(2, 52, this.__host.clients.array[0].ownerObject)) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 52, null)) {
                  // addFloat@5124
                  this.__host.ctx.addFloat(hullDamage);
                  // addFloat@5124
                  this.__host.ctx.addFloat(shieldDamage);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 52, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
            // networkAllow@9023
            if (!reg4.networkAllow(2, 52, this.__host.self.ownerObject)) {
              return true;
            }
          }
        }
        // rpcIncomingAsteroidHit__impl@9109
        reg4.rpcIncomingAsteroidHit__impl(hullDamage, shieldDamage);
      case 53:
        var craftKind = null;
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
            // networkAllow@9023
          }
        }
        if (!reg4.networkAllow(1, 53, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // finishOnBoardCraft__impl@9114
        result = reg4.finishOnBoardCraft__impl(v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@8979
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.System");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 3)[1] = PObj(<none>(alloc_array([missing expr], 3)));
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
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
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "room", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "slot", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 4)[1] = PObj(<none>(alloc_array([missing expr], 2)));
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {name: "qw", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {name: "qx", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[2] = {name: "qy", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[3] = {name: "qz", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[4] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[5] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[6] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 4)[3] = PObj(<none>(alloc_array([missing expr], 7)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "room", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "slot", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 4)[1] = PObj(<none>(alloc_array([missing expr], 2)));
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {name: "qw", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {name: "qx", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[2] = {name: "qy", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[3] = {name: "qz", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[4] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[5] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[6] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 2)[1] = PObj(<none>(alloc_array([missing expr], 7)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = PSerializable("ent.Planet");
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = PSerializable("ent.Planet");
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = PSerializable("ent.Planet");
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.Planet");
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
    alloc_array([missing expr], 2)[0] = PSerializable("ent.Planet");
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
    alloc_array([missing expr], 5)[0] = PSerializable("ent.System");
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 5)[1] = PObj(<none>(alloc_array([missing expr], 3)));
    alloc_array([missing expr], 5)[2] = [unknown enum variant];
    alloc_array([missing expr], 5)[3] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {name: "qw", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {name: "qx", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[2] = {name: "qy", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[3] = {name: "qz", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[4] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[5] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[6] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 5)[4] = PObj(<none>(alloc_array([missing expr], 7)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PSerializable("ent.System");
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "holder", opt: false, type: PSerializable("ent.b.PathwayHolder")};
    alloc_array([missing expr], 2)[1] = {name: "toHolder", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 3)[2] = PObj(<none>(alloc_array([missing expr], 2)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PArray(PStruct("st.dat.Skill"));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PArray(PStruct("st.dat.Skill"));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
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
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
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
    if (26 > id) {
      // networkGetName@8980
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "storage";
        return "systems";
        return "status";
        return "validModel";
        return "lastUser";
        return "maxThrust";
        return "collisionEffectDuration";
        return "strafeDirX";
        return "strafeDirY";
        return "strafeDirZ";
        return "strafeBraking";
        return "forceX";
        return "forceY";
        return "forceZ";
        return "remainingForceTime";
        return "collidedThisFrame";
        return "towingPendingCost";
        return "teleportBackLocation";
        return "skillLastUseTime";
        return "targetSystem";
        return "netSetTargetSystem";
        return "_strafe";
        return "setMaxThrust";
        return "onPlanetCrashed";
        return "onDockTo";
        return "onUndockFrom";
        return "onPlanetLanded";
        return "onLandToPad";
        return "onLiftOff";
        return "mining";
        return "gatherGeyser";
        return "gatherWater";
        return "shellBomb";
        return "consumeAmmo";
        return "scanResource";
        return "clientApplyEngineColors";
        return "playFtlSequence";
        return "teleportBack";
        return "playerTravelTo";
        return "hitBody";
        return "rpcSetExplorationSkills";
        return "rpcSetCombatSkills";
        return "rpcSetSkillItemEnabled";
        return "adminServerTriggerAsteroidDamage";
        return "rpcIncomingAsteroidHit";
        return "finishOnBoardCraft";
    }
  }
}

class ent.$ShipStatus extends hl.Enum {
  var InFlight: other;

  dynamic function Docked(_: other): other {
    return Docked(reg0, reg1);
  }

  dynamic function Landed(_: ent.b.LandingPad): other {
    return Landed(reg0, reg1);
  }
}

class ent.$Ship extends hl.Class {
  var serverUpdate__x_34068: shiro.debug.GenWatchObj;
  var serverUpdate__y_34115: shiro.debug.GenWatchObj;
  var serverUpdate__z_34162: shiro.debug.GenWatchObj;
  var __clid: Int;

  dynamic function checkPlayerTravelTo(to: ent.System, withPathway: other): other {
    withPathway = if (withPathway == null) {
      false;
    } else {
      withPathway;
    };
    if (ship != null) {
    }
    if (to == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // isOverweight@9074
    if (ship.isOverweight()) {
      return InvalidAction("Travel", "Overweight", null);
    }
    if (!withPathway) {
      if (ship.cinematicSystem != null) {
      }
      // canReachFTL@5554
      if (!to.canReachFTL(ship.currentSystem)) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
      if (ship.cinematicSystem != null) {
      }
      if (to == ship.currentSystem) {
        // isOuterSpace@9112
        if (!ship.isOuterSpace(null)) {
          return InvalidAction("GenericMessage", "OperationFailed", null);
        }
      }
    }
    if (ship.lastUser != null) {
    }
    var player = if (null == ship) {
      ship.lastUser;
    } else {
      null;
    };
    if (player == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // getModule@10905
    var mod = ship.modules.getModule("Travel");
    if (mod == null) {
      return InvalidAction("Travel", "NoFTLEngine", null);
    }
    // hasActiveItem@10707
    if (!mod.hasActiveItem()) {
      return InvalidAction("Travel", "NoFTLActive", null);
    }
    if (!withPathway) {
      // checkSystemTravelTo@11040
      var error = checkSystemTravelTo(player, to);
      if (error != null) {
        return error;
      }
      if (ship.planet != null) {
        return InvalidAction("Travel", "NoFTLOrbit", null);
      }
    }
    return null;
  }

  dynamic function doUnserialize(__this: ent.Ship) {
    if (__ctx.visibilityGroups && 2 != 0) {
      // set_storage@9124
    } else {
      // set_storage@9124
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      // set_systems@9127
    } else {
      // set_systems@9127
    }
    // doUnserialize@23500
    var __e = doUnserialize(__ctx);
    // set_status@9130
    reg4++;
    __ctx.inPos = reg4;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_validModel@9133
    // set_lastUser@9136
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_maxThrust@9020
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_collisionEffectDuration@9141
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_strafeDirX@9144
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_strafeDirY@9147
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_strafeDirZ@9150
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_strafeBraking@9153
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_forceX@9156
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_forceY@9159
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_forceZ@9162
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_remainingForceTime@9165
    reg4++;
    __ctx.inPos = reg4;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_collidedThisFrame@9168
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_towingPendingCost@9171
    // set_teleportBackLocation@9174
    if (__ctx.visibilityGroups && 2 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        while (__ctx.getInt() > 0) {
          __ctx.getInt()--;
          // getString@5142
          var k0 = __ctx.getString();
          // getFloat@358
          var v0 = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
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
      // set_skillLastUseTime@9177
    } else {
      // set_skillLastUseTime@9177
    }
    // set_targetSystem@9180
  }

  dynamic function doSerialize(__this: ent.Ship) {
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.storage == null) {
      } else {
        if (__this.storage. == null) {
          __this.storage. = __this.storage;
        }
      }
      __ctx.input(__this.storage);
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.systems == null) {
      } else {
        if (__this.systems. == null) {
          __this.systems. = __this.systems;
        }
      }
      __ctx.input(__this.systems);
    }
    // set@533
    __ctx.usedEnums.set("ent.ShipStatus", true);
    // doSerialize@23499
    doSerialize(__ctx, __this.status);
    // addBool@5126
    __ctx.addBool(__this.validModel);
    if (__this.lastUser == null) {
    } else {
      if (__this.lastUser. == null) {
        __this.lastUser. = __this.lastUser;
      }
    }
    __ctx.input(__this.lastUser);
    // addFloat@5124
    __ctx.addFloat(__this.maxThrust);
    // addFloat@5124
    __ctx.addFloat(__this.collisionEffectDuration);
    // addFloat@5124
    __ctx.addFloat(__this.strafeDirX);
    // addFloat@5124
    __ctx.addFloat(__this.strafeDirY);
    // addFloat@5124
    __ctx.addFloat(__this.strafeDirZ);
    // addFloat@5124
    __ctx.addFloat(__this.strafeBraking);
    // addFloat@5124
    __ctx.addFloat(__this.forceX);
    // addFloat@5124
    __ctx.addFloat(__this.forceY);
    // addFloat@5124
    __ctx.addFloat(__this.forceZ);
    // addFloat@5124
    __ctx.addFloat(__this.remainingForceTime);
    // addBool@5126
    __ctx.addBool(__this.collidedThisFrame);
    // addFloat@5124
    __ctx.addFloat(__this.towingPendingCost);
    if (__this.teleportBackLocation == null) {
    } else {
      if (__this.teleportBackLocation. == null) {
        __this.teleportBackLocation. = __this.teleportBackLocation;
      }
    }
    __ctx.input(__this.teleportBackLocation);
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.skillLastUseTime == null) {
      }
      if (__this.skillLastUseTime.map == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // alloc_array@333
        // <none>@334
        // keys@536
        while (__this.skillLastUseTime.map.keys().hasNext()) {
          // push@64
        }
        // addInt@5121
        __ctx.addInt(reg23.length + 1);
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          // addString@5139
          __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
          // get@532
          // addFloat@5124
          __ctx.addFloat(__this.skillLastUseTime.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
        }
      }
    }
    if (__this.targetSystem == null) {
    } else {
      if (__this.targetSystem. == null) {
        __this.targetSystem. = __this.targetSystem;
      }
    }
    __ctx.input(__this.targetSystem);
  }

  dynamic function __constructor__(player: other, system: st.Player, onCreate: ent.System, equipmentStates: Function, _: haxe.ds.IntMap) {
    this.needsBatcherUpdate = true;
    this.clientLastLocationId = 0;
    // alloc_array@333
    // <none>@334
    this.asteroidHits = <none>(alloc_array([missing expr], 0));
    this.timeSinceLastAsteroidHit = 0;
    this.towingPendingCost = 0;
    this.collidedThisFrame = false;
    this.remainingForceTime = 0;
    this.collisionEffectDuration = 0;
    this.thrustControl = 1;
    this.validModel = true;
    this.systems = null;
    this.storage = null;
    // set_lastUser@9136
    // set_status@9130
    this.databaseFlags = this.databaseFlags || 1024;
    // __constructor__@8985
    __constructor__(this, modelKind, player.selfCorpo, system, equipmentStates);
    // set_systems@9127
    // get_owner@8835
    // push@64
    if (this.get_owner().ownedShips.obj != null) {
    }
    onCreate(this);
    // getClass@15771
    if (getClass(this) == ent.$Ship) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function checkSystemTravelTo(to: ent.System): other {
    if (to.sector.inf.props.requirements != null) {
      while (to.sector.inf.props.requirements.length > 0) {
        reg7++;
        if (to.sector.inf.props.requirements.length <= 0) {
          var r = null;
        }
        r = to.sector.inf.props.requirements.array[0];
        var reduction = 0;
        if (r.attribute == "Exploration") {
          if (player.currentShip != null) {
            // getAttribute@8863
          }
          reduction = null;
        }
        // getAttributeLevel@11332
        return RequiredAttribute(r.attribute, r.level);
      }
    }
    return null;
  }
}

static function <none>(c: h3d.scene.Object): Bool {
  // isOfType@387
  return !isOfType(c, h3d.scene.pbr.$Light);
}

static function <none>(_: ent.Ship): Bool {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  if (null == null) {
  } else {
    // closure : <none>@15766
  }
  // getWindow@13701
  if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Intercom, null.<none>) == null) {
    // isOverweight@9074
  }
  if (reg0.isOverweight()) {
  }
  return true;
}

static function <none>(_: ent.Ship): Bool {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  if (get_value(st.$State.CURRENT_MODE).0.me.currentShip == null) {
  }
  return false;
  return true;
}

static function <none>(s: st.Player, _: ent.System): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  var nears = <none>(alloc_array([missing expr], 0));
  if (reg1.nears == null) {
  }
  while (reg1.nears.array.length > 0) {
    reg11++;
    if (reg1.nears.array.length <= 0) {
      var n = null;
    }
    n = reg1.nears.array.array[0];
    // isDiscovered@11312
    if (s.progress.isDiscovered(n)) {
      // checkSystemTravelTo@11040
      if (checkSystemTravelTo(s, n) == null) {
        // hasAttribute@5546
        if (!n.hasAttribute("SystemSecret", null)) {
          // push@64
        }
      }
    }
  }
  return nears;
}

static function <none>(e: ent.Building, _: ent.Element): Bool {
  if (reg1.parentState == e) {
    // getDialog@9687
  }
  if (reg1.getDialog("OnEnterShip", true) != null) {
  }
  return false;
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(success: other, _: Bool) {
  if (reg1) {
    // playSfx@9034
    if (success.0.constructorIndex == 2) {
      if (success.1.status == [unknown enum variant]) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // startTakeOff@13525
        get_value(st.$State.CURRENT_MODE).0.shipCtrl.startTakeOff(false);
      }
    }
  }
}

static function <none>(x: other, y: Float, _: Float): Int {
  if (x.4.obj.collideBox.zMax <= x.4.obj.collideBox.zMin + x.0) {
    return -1;
  }
  x = y - x.4.obj.collideBox.xMin / x.2;
  y = reg2 - x.4.obj.collideBox.yMin / x.3;
  return y * x.1 + x;
}

static function <none>(x: other, y: Float, z: Float, _: Float) {
  var index = x.1(y, z);
  if (index == -1) {
    return;
  }
  if (x.0.length <= index) {
  }
  if (null.array[index] == null) {
    // alloc_array@333
    // <none>@334
    if (x.0.length <= index) {
      // __expand@84
      x.0.__expand(index);
    }
    x.0.array[index] = <none>(alloc_array([missing expr], 0));
  }
  var c = if (x.0.length <= index) {
    null;
  } else {
    c.array[index];
  };
  if (c.length != 0) {
    if (c.length <= 0) {
    }
  }
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = new h3d.VectorImpl@664(y, z, reg3);
  // <none>@334
  c = <none>(alloc_array([missing expr], 1));
  if (c.length <= 0) {
  }
  if (reg21 == c.array[0].z) {
    // push@64
  }
  if (x.0.length <= index) {
    // __expand@84
    x.0.__expand(index);
  }
  x.0.array[index] = c;
}

static function <none>(d: other, _: Float) {
  var sd = if (d.1.shield != null) {
    d.0 - reg1;
  } else {
    0;
  };
  // rpcIncomingAsteroidHit@9207
  d.1.rpcIncomingAsteroidHit(reg1, sd);
}

static function <none>(d: other, _: Float) {
  var sd = if (d.1.shield != null) {
    d.0 - reg1;
  } else {
    0;
  };
  // rpcIncomingAsteroidHit@9207
  d.1.rpcIncomingAsteroidHit(reg1, sd);
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getInt@5133
  if (reg1.getInt() == 0) {
    var v0 = null;
  } else {
    reg1.getInt()--;
    // alloc_array@333
    // <none>@334
    v0 = <none>(alloc_array([missing expr], 0));
    while (reg1.getInt() > 0) {
      reg12++;
      reg15++;
      reg1.inPos = reg15;
      // get@351
      if (reg1.input.get(reg1.inPos) == 0) {
        var e1 = null;
      }
      reg1.inPos--;
      reg1.inPos = reg1.inPos;
      // doUnserialize@7183
      e1 = doUnserialize(reg1);
      if (v0.length <= 0) {
        // __expand@84
        v0.__expand(0);
      }
      v0.array[0] = e1;
    }
  }
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(v0);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getInt@5133
  _v = reg1.getInt();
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
  _v = reg1.getInt();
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
  if (reg1.getInt() == 0) {
    var v0 = null;
  } else {
    reg1.getInt()--;
    // alloc_array@333
    // <none>@334
    v0 = <none>(alloc_array([missing expr], 0));
    while (reg1.getInt() > 0) {
      reg12++;
      reg15++;
      reg1.inPos = reg15;
      // get@351
      if (reg1.input.get(reg1.inPos) == 0) {
        var e1 = null;
      }
      reg1.inPos--;
      reg1.inPos = reg1.inPos;
      // doUnserialize@7183
      e1 = doUnserialize(reg1);
      if (v0.length <= 0) {
        // __expand@84
        v0.__expand(0);
      }
      v0.array[0] = e1;
    }
  }
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(v0);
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

