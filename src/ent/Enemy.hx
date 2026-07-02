// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.$Enemy extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.Enemy) {
    if (__this.region == null) {
    } else {
      if (__this.region. == null) {
        __this.region. = __this.region;
      }
    }
    __ctx.input(__this.region);
    if (__this.group == null) {
    } else {
      if (__this.group. == null) {
        __this.group. = __this.group;
      }
    }
    __ctx.input(__this.group);
    if (__this._owner == null) {
    } else {
      if (__this._owner. == null) {
        __this._owner. = __this._owner;
      }
    }
    __ctx.input(__this._owner);
    // set@533
    __ctx.usedEnums.set("ent.JobKind", true);
    // doSerialize@23461
    doSerialize(__ctx, __this.currJob);
  }

  dynamic function doUnserialize(__this: ent.Enemy) {
    // set_region@23002
    // set_group@23048
    // set__owner@23051
    // doUnserialize@23462
    var __e = doUnserialize(__ctx);
    // set_currJob@23054
  }

  dynamic function __constructor__(system: other, owner: ent.System, stance: st.Corpo, region: <none>, soKind: ent.b.Region, _: <none>) {
    this.maxReaction = 0;
    this.minReaction = 0;
    // set__owner@23051
    // set_region@23002
    // set_soKind@5482
    if (region != null) {
    }
    // __constructor__@8985
    __constructor__(this, model, system, reg12, null);
    // set_group@23048
    if (stance != null) {
    } else {
      // get@532
    }
    this.defaultCombatStance = $Data.skill.byId.get("StandGround").id;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.cinematicSystem != null) {
      }
      // indexOf@75
      if (0 > this.currentSystem.npcUnits.array.indexOf(this, null)) {
        // push@64
        if (this.currentSystem.npcUnits.obj != null) {
        }
      }
    }
    // getClass@15771
    if (getClass(this) == ent.$Enemy) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.Enemy extends ent.Unit {
  var region: ent.b.Region;
  var group: ent.Enemy;
  var _owner: st.Corpo;
  var lockAutoPilot: ui.input.ship.LockAutopilot;
  var waypoint: h3d.VectorImpl;
  var defaultCombatStance: <none>;
  var minReaction: Float;
  var maxReaction: Float;
  var behavior: ent.nmy.Behavior;
  var updateFunc: Function;
  var currJob: other;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.Enemy) {
    if (__this.region == null) {
    } else {
      if (__this.region. == null) {
        __this.region. = __this.region;
      }
    }
    __ctx.input(__this.region);
    if (__this.group == null) {
    } else {
      if (__this.group. == null) {
        __this.group. = __this.group;
      }
    }
    __ctx.input(__this.group);
    if (__this._owner == null) {
    } else {
      if (__this._owner. == null) {
        __this._owner. = __this._owner;
      }
    }
    __ctx.input(__this._owner);
    // set@533
    __ctx.usedEnums.set("ent.JobKind", true);
    // doSerialize@23461
    doSerialize(__ctx, __this.currJob);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.Enemy) {
    // set_region@23002
    // set_group@23048
    // set__owner@23051
    // doUnserialize@23462
    var __e = doUnserialize(__ctx);
    // set_currJob@23054
  }

  static function __constructor__(model: ent.Enemy, system: other, owner: ent.System, stance: st.Corpo, region: <none>, soKind: ent.b.Region, _: <none>) {
    this.maxReaction = 0;
    this.minReaction = 0;
    // set__owner@23051
    // set_region@23002
    // set_soKind@5482
    if (region != null) {
    }
    // __constructor__@8985
    __constructor__(this, model, system, reg12, null);
    // set_group@23048
    if (stance != null) {
    } else {
      // get@532
    }
    this.defaultCombatStance = $Data.skill.byId.get("StandGround").id;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.cinematicSystem != null) {
      }
      // indexOf@75
      if (0 > this.currentSystem.npcUnits.array.indexOf(this, null)) {
        // push@64
        if (this.currentSystem.npcUnits.obj != null) {
        }
      }
    }
    // getClass@15771
    if (getClass(this) == ent.$Enemy) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_modelInf(): other {
    // get@532
    return $Data.shipModel.byId.get(this.model.kind);
  }

  function get_owner(): st.Corpo {
    return this._owner;
  }

  function set_region(_: ent.b.Region): ent.b.Region {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.region != null) {
        // unregister@13630
        this.region.unregister(this);
      }
    }
    if (this.region != r) {
      // networkSetBit@5031
      this.networkSetBit(26);
    }
    this.region = r;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.region != null) {
        // register@13629
        this.region.register(this);
      }
    }
    return this.region;
  }

  function get_isGroupLeader(): Bool {
    if (this.group == this) {
    }
    return false;
  }

  function get_isGroupMember(): Bool {
    if (this.group != this) {
    }
    return false;
  }

  function isHostileTo(_: ent.Unit): Bool {
    // isOfType@387
    return isOfType(u, ent.$Ship);
  }

  function updateStats() {
    // updateStats@8837
    this.updateStats();
    if (this.stats.hull == 0) {
      this.stats.hull = 100;
    }
  }

  function getInteraction(): other {
    new dynobj@10325()["maxDistance"] = $Const.ShipRadarDetectDistance;
    new dynobj@10325()["action"] = "ActNone";
    return new dynobj@10325();
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    if (this.hud != null) {
      this.hud.offsetZ = 0;
    }
  }

  function isInWorld(): Bool {
    // isInWorld@5363
    if (!this.isInWorld()) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // getStation@10098
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.getStation() != null) {
      return false;
    }
    return true;
  }

  function getDefaultCombatStance(): <none> {
    if (this.defaultCombatStance != null) {
      return this.defaultCombatStance;
    }
    return "StandGround";
  }

  function canAggro(_: ent.Unit): Bool {
    // check@14
    var ship = if (ent.$Ship.check(u)) {
      u;
    } else {
      null;
    };
    if (ship != null) {
      if (ship.lastUser != null) {
      }
      if (null == ship) {
      }
    }
    if (null != null) {
      // hasCheat@6951
    }
    if (null) {
      return false;
    }
    if (ship != null) {
    }
    return false;
  }

  function canEngage(_: ent.Unit): Bool {
    // check@14
    var ship = if (ent.$Ship.check(u)) {
      u;
    } else {
      null;
    };
    if (ship != null) {
    }
    if (null) {
      return false;
    }
    if (ship != null) {
      if (ship.lastUser != null) {
      }
      if (null == ship) {
      }
    }
    if (null != null) {
      // hasCheat@6951
    }
    if (null) {
      return false;
    }
    if (ship != null) {
    }
    return false;
  }

  function onCombatJoin() {
    if (this.cinematicSystem != null) {
    }
    // getAllUnits@5545
    if (this.currentSystem.getAllUnits() == null) {
    }
    while (this.currentSystem.getAllUnits().array.length > 0) {
      reg10++;
      if (this.currentSystem.getAllUnits().array.length <= 0) {
      }
      // check@14
      if (ent.$Enemy.check(this.currentSystem.getAllUnits().array.array[0])) {
      }
      if (null != null) {
        if (null.group == this.group) {
          if (!true) {
          }
          if (null != this.group) {
            if (this.combat != null) {
            }
            // setCombat@8846
            null.setCombat(null);
          }
        }
      }
    }
  }

  function setTargetLock__impl(_: other) {
    // setTargetLock__impl@8860
    reg2.setTargetLock__impl(u);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // resolve@23394
      if (resolve(u) == null) {
        reg2.lockAutoPilot = null;
      } else {
        reg2.lockAutoPilot = new ui.input.ship.LockAutopilot@2321(reg2);
      }
      if (reg2.group == reg2) {
        if (reg2.cinematicSystem != null) {
        }
        // getAllUnits@5545
        if (reg2.currentSystem.getAllUnits() == null) {
        }
        while (reg2.currentSystem.getAllUnits().array.length > 0) {
          reg10++;
          if (reg2.currentSystem.getAllUnits().array.length <= 0) {
          }
          // check@14
          if (ent.$Enemy.check(reg2.currentSystem.getAllUnits().array.array[0])) {
          }
          if (null != null) {
            if (null.group == this.group) {
              if (null != this.group) {
                if (resolve(u) != null) {
                }
                // setTargetLock@8956
                null.setTargetLock(null);
              }
            }
          }
        }
      }
    }
  }

  function isAtRadarRangeFrom(_: ent.Ship): Bool {
    // isAtRadarRangeFrom@8909
    if (this.isAtRadarRangeFrom(source)) {
      return true;
    }
    var atRange = false;
    var range = $Const.ShipRadarDetectDistance;
    if (this.cinematicSystem != null) {
    }
    // getAllUnits@5545
    if (this.currentSystem.getAllUnits() == null) {
    }
    while (this.currentSystem.getAllUnits().array.length > 0) {
      reg13++;
      if (this.currentSystem.getAllUnits().array.length <= 0) {
      }
      // check@14
      if (ent.$Enemy.check(this.currentSystem.getAllUnits().array.array[0])) {
      }
      if (null != null) {
        if (null.group == this.group) {
          if (!true) {
          }
          if (null != this.group) {
            // rawDistanceSq@5421
            atRange = true;
          }
        }
      }
    }
    return atRange;
  }

  function forEachGroupMembers(withLeader: Function, _: other) {
    withLeader = if (withLeader == null) {
      true;
    } else {
      withLeader;
    };
    if (this.cinematicSystem != null) {
    }
    // getAllUnits@5545
    if (this.currentSystem.getAllUnits() == null) {
    }
    while (this.currentSystem.getAllUnits().array.length > 0) {
      reg11++;
      if (this.currentSystem.getAllUnits().array.length <= 0) {
        var u = null;
      }
      u = this.currentSystem.getAllUnits().array.array[0];
      // check@14
      if (ent.$Enemy.check(u)) {
        var nmy = u;
      }
      nmy = null;
      if (nmy != null) {
        if (nmy.group == this.group) {
          if (!withLeader) {
          }
          if (nmy != this.group) {
            f(nmy);
          }
        }
      }
    }
  }

  function getGroupMembers(withLeader: Function, _: other): hl.types.ArrayObj {
    withLeader = if (withLeader == null) {
      true;
    } else {
      withLeader;
    };
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    if (this.cinematicSystem != null) {
    }
    // getAllUnits@5545
    if (this.currentSystem.getAllUnits() == null) {
    }
    while (this.currentSystem.getAllUnits().array.length > 0) {
      reg14++;
      if (this.currentSystem.getAllUnits().array.length <= 0) {
      }
      // check@14
      if (ent.$Enemy.check(this.currentSystem.getAllUnits().array.array[0])) {
      }
      if (null != null) {
        if (null.group == this.group) {
          if (!withLeader) {
          }
          if (null != this.group) {
            if (filter != null) {
            }
            if (filter(null)) {
              // push@64
            }
          }
        }
      }
    }
    return arr;
  }

  function getGroupSpeed(): Float {
    if (this.group == this) {
      var minSpeed = $Math.POSITIVE_INFINITY;
      if (this.cinematicSystem != null) {
      }
      // getAllUnits@5545
      if (this.currentSystem.getAllUnits() == null) {
      }
      while (this.currentSystem.getAllUnits().array.length > 0) {
        reg11++;
        if (this.currentSystem.getAllUnits().array.length <= 0) {
        }
        // check@14
        if (ent.$Enemy.check(this.currentSystem.getAllUnits().array.array[0])) {
        }
        if (null != null) {
          if (null.group == this.group) {
            if (!true) {
            }
            if (null != this.group) {
              // getBaseSpeed@23020
              minSpeed = null.getBaseSpeed();
            }
          }
        }
      }
      return minSpeed;
    }
    // getBaseSpeed@23020
    return this.getBaseSpeed();
  }

  function getPatrolType(): Int {
    if (this.region != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null != null) {
      return null;
    }
    return null;
  }

  function getBaseSpeed(): Float {
    return $Const.EnemyBaseTopSpeed;
  }

  function getOrientSpeed(): Float {
    return $Const.EnemyBaseOrientSpeed;
  }

  function getAttackRange(): Float {
    return $Const.EnemyBaseAttackRange * $Const.NANOPARSEC_TO_DISTANCE;
  }

  function getOrbitRange(): Float {
    // getAttackRange@23022
    return this.getAttackRange() * $Const.EnemyTargetOrbitRatio;
  }

  function getCollideRadius(): Float {
    return 15;
  }

  function init() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // generateSkillPresetsFromModel@8926
      this.generateSkillPresetsFromModel();
      if (this.region != null) {
        this.behavior = new ent.nmy.DefaultBehavior@15289(this);
      }
    }
    // init@8853
    this.init();
  }

  function onRemove() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.cinematicSystem != null) {
      }
      // remove@74
      if (this.currentSystem.npcUnits.array.remove(this)) {
        if (this.currentSystem.npcUnits.obj != null) {
        }
      }
      if (this.region != null) {
        // unregister@13630
        this.region.unregister(this);
      }
    }
    // onRemove@8859
    this.onRemove();
  }

  function hasServerUpdate(): Bool {
    return true;
  }

  function hasServerRegularUpdate(): Bool {
    return true;
  }

  function serverUpdate(_: Float) {
    if (this.cinematicSystem != null) {
    }
    // hasPlayers@5544
    if (!this.currentSystem.hasPlayers()) {
      return;
    }
    if (this.updateFunc != null) {
      this.updateFunc(dt);
    }
    if (this.lockAutoPilot != null) {
      if (this.lockAutoPilot.unit != null) {
        if (this.lockAutoPilot.unit != null) {
        }
        if (null != null) {
        }
      }
    }
    if (null) {
      var rotQ = new h3d.Quat@656(null, null, null, null);
      rotQ = new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ));
      // toMatrix@4363
      // update@13551
      this.lockAutoPilot.update(rotQ.toMatrix(null), dt);
      if (this.lockAutoPilot.output.targetDir != null) {
        // math_sqrt@15808
      }
      if (null != null) {
        // orient@23031
        this.orient(this.lockAutoPilot.output.targetDir, dt);
        // getMaxSpeed@13557
        // setSpeed@8762
      }
    }
    // serverUpdate@8770
    this.serverUpdate(dt);
  }

  function allowAccess(_: st.Player): Bool {
    return player.isAdmin;
  }

  function orient(dt: h3d.VectorImpl, _: Float) {
    var to = new h3d.Quat@656(null, null, null, null);
    to = new h3d.Quat@656(dir, null);
    var rotQ = new h3d.Quat@656(null, null, null, null);
    rotQ = new h3d.Quat@656(new h3d.VectorImpl@664(this.rotateX, this.rotateY, this.rotateZ), new h3d.VectorImpl@664(this.rotateUpX, this.rotateUpY, this.rotateUpZ));
    // getOrientSpeed@23021
    // math_pow@620
    rotQ.x = rotQ.x * 1 - 1 - math_pow(this.getOrientSpeed(), dt * hxd.$Timer.wantedFPS) + to.x * -1 - math_pow(this.getOrientSpeed(), dt * hxd.$Timer.wantedFPS);
    rotQ.y = rotQ.y * 1 - 1 - math_pow(this.getOrientSpeed(), dt * hxd.$Timer.wantedFPS) + to.y * -1 - math_pow(this.getOrientSpeed(), dt * hxd.$Timer.wantedFPS);
    rotQ.z = rotQ.z * 1 - 1 - math_pow(this.getOrientSpeed(), dt * hxd.$Timer.wantedFPS) + to.z * -1 - math_pow(this.getOrientSpeed(), dt * hxd.$Timer.wantedFPS);
    rotQ.w = rotQ.w * 1 - 1 - math_pow(this.getOrientSpeed(), dt * hxd.$Timer.wantedFPS) + to.w * -1 - math_pow(this.getOrientSpeed(), dt * hxd.$Timer.wantedFPS);
    // normalize@4350
    rotQ.normalize();
    // isNearlyZero@17607
    if (isNearlyZero(1 - 2 * rotQ.y * rotQ.y + rotQ.z * rotQ.z - this.rotateX, 0.0001)) {
      // isNearlyZero@17607
      if (isNearlyZero(2 * rotQ.x * rotQ.y + rotQ.z * rotQ.w - this.rotateY, reg34)) {
        // isNearlyZero@17607
        if (isNearlyZero(2 * rotQ.x * rotQ.z - rotQ.y * rotQ.w - this.rotateZ, reg35)) {
          // isNearlyZero@17607
          if (isNearlyZero(2 * rotQ.x * rotQ.z + rotQ.y * rotQ.w - this.rotateUpX, reg36)) {
            // isNearlyZero@17607
            if (isNearlyZero(2 * rotQ.y * rotQ.z - rotQ.x * rotQ.w - this.rotateUpY, reg37)) {
              // isNearlyZero@17607
              if (isNearlyZero(1 - 2 * rotQ.x * rotQ.x + rotQ.y * rotQ.y - this.rotateUpZ, reg38)) {
                // isNearlyZero@17607
                if (isNearlyZero(0 - this.tiltX, reg39)) {
                  // isNearlyZero@17607
                }
              }
            }
          }
        }
      }
    }
    if (!isNearlyZero(0 - this.tiltY, reg41)) {
      // _orientTo@8810
      _orientTo(this, this.locationId, 1 - 2 * rotQ.y * rotQ.y + rotQ.z * rotQ.z, 2 * rotQ.x * rotQ.y + rotQ.z * rotQ.w, 2 * rotQ.x * rotQ.z - rotQ.y * rotQ.w, 2 * rotQ.x * rotQ.z + rotQ.y * rotQ.w, 2 * rotQ.y * rotQ.z - rotQ.x * rotQ.w, 1 - 2 * rotQ.x * rotQ.x + rotQ.y * rotQ.y, 0, 0);
    }
  }

  function serverRegularUpdate(_: Float) {
    // serverRegularUpdate@8856
    this.serverRegularUpdate(dt);
    if (this.hull > 0) {
      this.behavior.unit();
    }
  }

  function serverOnDestroyed(immediateFeedback: ent.Unit, _: other) {
    immediateFeedback = if (immediateFeedback == null) {
      true;
    } else {
      immediateFeedback;
    };
    // serverOnDestroyed@8875
    this.serverOnDestroyed(by, null);
    if (this.group == this) {
      // getGroupMembers@23017
      var members = this.getGroupMembers(null, false);
      if (members.length > 0) {
        var newLeader = if (members.length <= 0) {
          null;
        } else {
          members.array[0];
        };
        newLeader.waypoint = this.waypoint;
        while (members.length > 0) {
          if (members.length <= 0) {
            var m = null;
          }
          m = members.array[0];
          0++;
          // set_group@23048
        }
      }
    }
  }

  function serverOnDeathSequenceEnded() {
    // serverOnDeathSequenceEnded@8876
    this.serverOnDeathSequenceEnded();
    // remove@5078
    this.remove();
  }

  function adminSetWaypoint__impl(y: Float, z: Float, _: Float) {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(28)) {
      return;
    }
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // For@22501
    // Permanent@22487
    // drawSTID@22503
    drawSTID(this, "waypoint", Sphere(new h3d.VectorImpl@664(x, y, z), 50, null), For(10).Permanent());
  }

  function adminSetPatrolPoint__impl(y: Float, z: Float, fx: Float, fy: Float, fz: Float, _: Float) {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(29)) {
      return;
    }
    // checkAdminAccess@5069
    this.checkAdminAccess();
    var radius = ent.nmy.$DefaultBehavior.COLLISION_RADIUS;
    // For@22501
    // Permanent@22487
    // drawSTID@22503
    drawSTID(this, "patrol_a", Sphere(new h3d.VectorImpl@664(x, y, z), radius, null), For(10).Permanent());
    // For@22501
    // Permanent@22487
    // White@22498
    // drawSTID@22503
    drawSTID(this, "patrol_b", Sphere(new h3d.VectorImpl@664(fx, fy, fz), radius, null), For(10).Permanent().White());
  }

  function adminSetOrbitPoint__impl(y: Float, z: Float, vx: Float, vy: Float, vz: Float, _: Float) {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(30)) {
      return;
    }
    // checkAdminAccess@5069
    this.checkAdminAccess();
    if (this._targetLock == null) {
      return;
    }
    // isEnabled@22117
    if (isEnabled(10)) {
      // For@22501
      // Permanent@22487
      // drawSTID@22503
      drawSTID(this, "orbit_point", Sphere(new h3d.VectorImpl@664(x, y, z), 10, null), For(10).Permanent());
      // getOrbitRange@23023
      // For@22501
      // Permanent@22487
      // drawSTID@22503
      drawSTID(this, "orbit_range", CircleUp(new h3d.VectorImpl@664(this._targetLock.x, this._targetLock.y, this._targetLock.z), new h3d.VectorImpl@664(vx, vy, vz), this.getOrbitRange()), For(10).Permanent());
      // For@22501
      // Permanent@22487
      // drawSTID@22503
      drawSTID(this, "orbit_dir", Vector(new h3d.VectorImpl@664(this._targetLock.x, this._targetLock.y, this._targetLock.z), new h3d.VectorImpl@664(reg27 * 10, reg28 * 10, reg29 * 10), null), For(10).Permanent());
    }
  }

  function getCLID(): Int {
    return ent.$Enemy.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@8928
    this.serialize(__ctx);
    // doSerialize@23071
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$Enemy.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@8930
    this.markReferences(mark, from);
    if (this.region != null) {
      // markReferences@13639
      this.region.markReferences(mark, from);
    }
    if (this.group != null) {
      // markReferences@23041
      this.group.markReferences(mark, from);
    }
    if (this._owner != null) {
      // markReferences@6775
      this._owner.markReferences(mark, from);
    }
    if (this.currJob != null) {
      // doMarkReferences@23480
      doMarkReferences(this.currJob, mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@8931
    this.clearReferences(mark);
    if (this.region != null) {
      if (this.region.__mark && -2147483648 != 0) {
        // set_region@23002
      } else {
        // clearReferences@13640
        this.region.clearReferences(mark);
      }
    }
    if (this.group != null) {
      if (this.group.__mark && -2147483648 != 0) {
        // set_group@23048
      } else {
        // clearReferences@23042
        this.group.clearReferences(mark);
      }
    }
    if (this._owner != null) {
      if (this._owner.__mark && -2147483648 != 0) {
        // set__owner@23051
      } else {
        // clearReferences@6776
        this._owner.clearReferences(mark);
      }
    }
    // doClearReferences@23481
    var _e = doClearReferences(this.currJob, mark);
    if (_e != this.currJob) {
      // set_currJob@23054
    }
  }

  function unserializeInit() {
    // unserializeInit@8932
    this.unserializeInit();
    this.minReaction = 0;
    this.maxReaction = 0;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@8933
    this.unserialize(__ctx);
    // doUnserialize@23072
    doUnserialize(__ctx, this);
  }

  function __net_mark_region(_: ent.b.Region): ent.b.Region {
    if (this.region != v) {
      // networkSetBit@5031
      this.networkSetBit(26);
    }
    return v;
  }

  function get_networkPropRegion(): Int {
    return 26;
  }

  function __net_mark_group(_: ent.Enemy): ent.Enemy {
    if (this.group != v) {
      // networkSetBit@5031
      this.networkSetBit(27);
    }
    return v;
  }

  function set_group(_: ent.Enemy): ent.Enemy {
    if (this.group != v) {
      // networkSetBit@5031
      this.networkSetBit(27);
    }
    this.group = v;
    return v;
  }

  function get_networkPropGroup(): Int {
    return 27;
  }

  function __net_mark__owner(_: st.Corpo): st.Corpo {
    if (this._owner != v) {
      // networkSetBit@5031
      this.networkSetBit(28);
    }
    return v;
  }

  function set__owner(_: st.Corpo): st.Corpo {
    if (this._owner != v) {
      // networkSetBit@5031
      this.networkSetBit(28);
    }
    this._owner = v;
    return v;
  }

  function get_networkProp_owner(): Int {
    return 28;
  }

  function __net_mark_currJob(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.currJob, v)) {
      // networkSetBit@5031
      this.networkSetBit(29);
    }
    return v;
  }

  function set_currJob(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.currJob, v)) {
      // networkSetBit@5031
      this.networkSetBit(29);
    }
    this.currJob = v;
    return v;
  }

  function get_networkPropCurrJob(): Int {
    return 29;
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
    }
  }

  function adminSetWaypoint(y: Float, z: Float, _: Float) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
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
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(z);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 28, null));
        }
        return;
      }
    }
    // adminSetWaypoint__impl@23035
    this.adminSetWaypoint__impl(x, y, z);
  }

  function adminSetPatrolPoint(y: Float, z: Float, fx: Float, fy: Float, fz: Float, _: Float) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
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
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(z);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fx);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fy);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(fz);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 29, null));
        }
        return;
      }
    }
    // adminSetPatrolPoint__impl@23036
    adminSetPatrolPoint__impl(this, x, y, z, fx, fy, fz);
  }

  function adminSetOrbitPoint(y: Float, z: Float, vx: Float, vy: Float, vz: Float, _: Float) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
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
          this.__host.clients.array[0].ctx.addFloat(x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(z);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(vx);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(vy);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(vz);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 30, null));
        }
        return;
      }
    }
    // adminSetOrbitPoint__impl@23037
    adminSetOrbitPoint__impl(this, x, y, z, vx, vy, vz);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@8974
    this.networkFlush(ctx);
    if (b1 && 67108864 != 0) {
      if (this.region == null) {
      } else {
        if (this.region. == null) {
          this.region. = this.region;
        }
      }
      ctx.input(this.region);
    }
    if (b1 && 134217728 != 0) {
      if (this.group == null) {
      } else {
        if (this.group. == null) {
          this.group. = this.group;
        }
      }
      ctx.input(this.group);
    }
    if (b1 && 268435456 != 0) {
      if (this._owner == null) {
      } else {
        if (this._owner. == null) {
          this._owner. = this._owner;
        }
      }
      ctx.input(this._owner);
    }
    if (b1 && 536870912 != 0) {
      // set@533
      ctx.usedEnums.set("ent.JobKind", true);
      // doSerialize@23461
      doSerialize(ctx, this.currJob);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@8975
    this.networkSync(ctx);
    if (this.__bits1 && 67108864 != 0) {
      this.__host.isSyncingProperty = 26;
      // set_region@23002
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 134217728 != 0) {
      this.__host.isSyncingProperty = 27;
      // set_group@23048
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 268435456 != 0) {
      this.__host.isSyncingProperty = 28;
      // set__owner@23051
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 536870912 != 0) {
      this.__host.isSyncingProperty = 29;
      // doUnserialize@23462
      var __e = doUnserialize(ctx);
      // set_currJob@23054
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@8976
    var mask = this.getVisibilityMask(groups) || 1006632960;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (28 > __id) {
      // networkRPC@8978
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var x = null;
        var y = null;
        var z = null;
        // getFloat@358
        x = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        y = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        z = __ctx.input.getFloat(__ctx.inPos);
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
            return false;
          }
        }
        // adminSetWaypoint__impl@23035
        this.adminSetWaypoint__impl(x, y, z);
      case 29:
        x = null;
        y = null;
        z = null;
        var fx = null;
        var fy = null;
        var fz = null;
        // getFloat@358
        x = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        y = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        z = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        fx = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        fy = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        fz = __ctx.input.getFloat(__ctx.inPos);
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
            return false;
          }
        }
        // adminSetPatrolPoint__impl@23036
        adminSetPatrolPoint__impl(this, x, y, z, fx, fy, fz);
      case 30:
        x = null;
        y = null;
        z = null;
        var vx = null;
        var vy = null;
        var vz = null;
        // getFloat@358
        x = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        y = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        z = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        vx = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        vy = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        vz = __ctx.input.getFloat(__ctx.inPos);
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
            return false;
          }
        }
        // adminSetOrbitPoint__impl@23037
        adminSetOrbitPoint__impl(this, x, y, z, vx, vy, vz);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@8979
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = [unknown enum variant];
    alloc_array([missing expr], 6)[1] = [unknown enum variant];
    alloc_array([missing expr], 6)[2] = [unknown enum variant];
    alloc_array([missing expr], 6)[3] = [unknown enum variant];
    alloc_array([missing expr], 6)[4] = [unknown enum variant];
    alloc_array([missing expr], 6)[5] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = [unknown enum variant];
    alloc_array([missing expr], 6)[1] = [unknown enum variant];
    alloc_array([missing expr], 6)[2] = [unknown enum variant];
    alloc_array([missing expr], 6)[3] = [unknown enum variant];
    alloc_array([missing expr], 6)[4] = [unknown enum variant];
    alloc_array([missing expr], 6)[5] = [unknown enum variant];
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
        return "region";
        return "group";
        return "_owner";
        return "currJob";
        return "adminSetWaypoint";
        return "adminSetPatrolPoint";
        return "adminSetOrbitPoint";
    }
  }
}

