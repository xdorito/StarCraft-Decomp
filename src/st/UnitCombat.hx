// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.UnitCombat extends st.State {
  var state: st.Combat;
  var stance: <none>;
  var positioning: other;
  var positioningOverride: other;
  var phaseKind: other;
  var phaseTime: Float;
  var phaseDuration: Float;
  var exitPositionings: hxbit.ArrayProxyData;
  var skillInfos: hl.types.ArrayObj;
  var sustains: haxe.ds.StringMap;
  var tempSkills: haxe.ds.StringMap;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.UnitCombat) {
    // set_state@10952
    // getString@5142
    var v0 = __ctx.getString();
    // set_stance@10955
    // doUnserialize@23459
    var __e = doUnserialize(__ctx);
    // set_positioning@10958
    // doUnserialize@23459
    __e = doUnserialize(__ctx);
    // set_positioningOverride@10961
    // doUnserialize@36219
    __e = doUnserialize(__ctx);
    // set_phaseKind@10964
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_phaseTime@10967
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_phaseDuration@10970
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg24++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
        }
        __ctx.getInt()--;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        if (__ctx.getInt() && 1 != 0) {
          // doUnserialize@23459
        }
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        e0 = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(__ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos), doUnserialize(__ctx), __ctx.input.getFloat(__ctx.inPos));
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
          e0 = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_exitPositionings@10973
  }

  static function __constructor__(unit: st.UnitCombat, combat: ent.Unit, _: st.Combat) {
    this.tempSkills = new haxe.ds.StringMap@137();
    this.sustains = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.skillInfos = <none>(alloc_array([missing expr], 0));
    this.phaseKind = [unknown enum variant];
    this.positioningOverride = [unknown enum variant];
    this.positioning = [unknown enum variant];
    this.databaseFlags = this.databaseFlags || 1;
    // __constructor__@5334
    __constructor__(this, unit);
    // set_state@10952
    // set_stance@10955
    // getClass@15771
    if (getClass(this) == st.$UnitCombat) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function toPositioning(kind: Int): other {
    switch (kind) {
      default:
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.UnitCombat) {
    if (__this.state == null) {
    } else {
      if (__this.state. == null) {
        __this.state. = __this.state;
      }
    }
    __ctx.input(__this.state);
    // addString@5139
    __ctx.addString(__this.stance);
    // set@533
    __ctx.usedEnums.set("st.Positioning", true);
    // doSerialize@23455
    doSerialize(__ctx, __this.positioning);
    // set@533
    __ctx.usedEnums.set("st.Positioning", true);
    // doSerialize@23455
    doSerialize(__ctx, __this.positioningOverride);
    // set@533
    __ctx.usedEnums.set("st.PositioningPhase", true);
    // doSerialize@36218
    doSerialize(__ctx, __this.phaseKind);
    // addFloat@5124
    __ctx.addFloat(__this.phaseTime);
    // addFloat@5124
    __ctx.addFloat(__this.phaseDuration);
    if (__this.exitPositionings == null) {
    }
    if (__this.exitPositionings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.exitPositionings.array.length + 1);
      while (__this.exitPositionings.array.length > 0) {
        if (__this.exitPositionings.array.length <= 0) {
        }
        0++;
        if (__this.exitPositionings.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.exitPositionings.array.array[0].pos != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 + 1);
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].affinity);
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].coeff);
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].cumulated);
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].cumulatedNorm);
        if (0 || 1 && 1 != 0) {
          // set@533
          __ctx.usedEnums.set("st.Positioning", true);
          // doSerialize@23455
          doSerialize(__ctx, __this.exitPositionings.array.array[0].pos);
        }
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].score);
      }
    }
  }

  static function getOpposedPositioning(pos: other): other {
    switch (pos.constructorIndex) {
      default:
        return pos;
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  function get_unit(): ent.Unit {
    return this.parentState;
  }

  function get_target(): ent.Unit {
    return this.parentState._targetLock;
  }

  function clear() {
    // set_state@10952
    // set_stance@10955
    // set_positioning@10958
    // set_positioningOverride@10961
    // set_phaseKind@10964
    // set_phaseDuration@10970
    // set_phaseTime@10967
    if (this.exitPositionings == null) {
    }
    // resize@83
    this.exitPositionings.array.resize(0);
    // mark@21203
    mark(this.exitPositionings);
    // remove@5078
    this.remove();
  }

  function initData() {
    // initData@5064
    this.initData();
    var skills = this.parentState.combatSkills;
    if (skills == null) {
    }
    while (skills.array.length > 0) {
      reg8++;
      if (skills.array.length <= 0) {
        var s = null;
      }
      s = skills.array.array[0];
      if (s != null) {
        // get@532
        if ($Data.skill.byId.get(s.kind).props.isCombatSkill) {
          // push@64
        }
      }
    }
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode == 0) {
      // check@14
      var ship = if (ent.$Ship.check(this.parentState)) {
        this.parentState;
      } else {
        null;
      };
      if (ship != null) {
        if (ship.lastUser != null) {
        }
        if (null == ship) {
        }
      }
      if (null == client) {
        return true;
      }
    }
    // networkAllow@5006
    return this.networkAllow(mode, prop, client);
  }

  function hasServerUpdate(): Bool {
    return true;
  }

  function serverUpdate(_: Float) {
    // serverUpdate@5088
    this.serverUpdate(dt);
    // updateTimeline@10922
    // updatePositioning@10933
    this.updatePositioning(dt);
    if (this.stance == "Evasion") {
      // getEnemies@10992
      var enemies = this.state.getEnemies(this.parentState, null);
      var exit = true;
      while (enemies.length > 0) {
        if (enemies.length <= 0) {
          var e = null;
        }
        e = enemies.array[0];
        0++;
        // rawDistanceSq@5421
        var distSq = this.parentState.rawDistanceSq(e);
        var threshold = $Const.CombatEvasionDistance;
        exit = false;
        break;
      }
      if (exit) {
        // setCombat@8846
        this.parentState.setCombat(null);
      }
    }
  }

  function clientUpdate(_: Float) {
    // updateTimeline@10922
  }

  function updateTimeline(_: Float): Bool {
    // clear@541
    this.tempSkills.clear();
    var skills = this.parentState.combatSkills;
    if (skills == null) {
    }
    while (skills.array.length > 0) {
      reg11++;
      if (skills.array.length <= 0) {
        var s = null;
      }
      s = skills.array.array[0];
      if (s != null) {
        // get@532
      }
      if (!$Data.skill.byId.get(s.kind).props.isCombatSkill) {
        continue;
      }
      // set@533
      this.tempSkills.set(s.kind, true);
      while (this.skillInfos.length > 0) {
        if (this.skillInfos.length <= 0) {
        }
        0++;
        if (this.skillInfos.array[0].kind == s.kind) {
          break;
        }
      }
      if (!true) {
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        // getModule@10905
        if (this.parentState.modules.getModule(s.kind) != null) {
          // getAttribute@10723
        }
        if (null != null) {
        }
        var end = get_value(st.$State.CURRENT_MODE).0.state.time + 0;
        var info = {endTime: end, kind: s.kind, state: [unknown enum variant]};
        // push@64
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          }
          // thrown@23
          throw thrown("Can't access game on server")
          // closure capture
          <construct0>().0 = info;
          // closure capture
          <construct0>().1 = this;
          // closure : <none>@41874
          // wait@10277
          get_value(st.$State.CURRENT_MODE).0.globalEvents.wait(0, (_: other) -> {
            // onSkillStateChanged@10932
            reg0.1.onSkillStateChanged(reg0.1.parentState, reg0.0, [unknown enum variant]);
          });
        }
      }
    }
    while (this.skillInfos.length > 0) {
      reg11--;
      if (this.skillInfos.length <= reg11) {
      }
      // exists@534
      if (!this.tempSkills.exists(this.skillInfos.array[reg11].kind)) {
        // remove@74
      }
    }
    while (this.skillInfos.length > 0) {
      if (this.skillInfos.length <= 0) {
        s = null;
      }
      s = this.skillInfos.array[0];
      0++;
      continue;
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      var prev = s.state;
      // nextState@10923
      reg2.nextState(s);
      // onSkillStateChanged@10932
      reg2.onSkillStateChanged(this.parentState, s, prev);
    }
    return false;
  }

  function nextState(_: other) {
    switch (s.state.constructorIndex) {
      case 0:
        s.state = [unknown enum variant];
        s.endTime = -1;
      case 1:
        s.state = [unknown enum variant];
        // getModule@10905
        if (this.parentState.modules.getModule(s.kind) != null) {
          // getAttribute@10723
        }
        var duration = if (null != null) {
          null;
        } else {
          0;
        };
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        s.endTime = get_value(st.$State.CURRENT_MODE).0.state.time + duration;
        if (duration == 0) {
          // nextState@10923
          this.nextState(s);
        }
      case 2:
        s.state = [unknown enum variant];
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        s.endTime = get_value(st.$State.CURRENT_MODE).0.state.time;
      case 3:
        s.state = [unknown enum variant];
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        // getModule@10905
        if (this.parentState.modules.getModule(s.kind) != null) {
          // getAttribute@10723
        }
        if (null != null) {
        }
        s.endTime = get_value(st.$State.CURRENT_MODE).0.state.time + 0;
    }
  }

  function getModule(_: <none>): logic.Module {
    // getModule@10905
    return this.parentState.modules.getModule(skill);
  }

  function getSkillAttribute(attr: <none>, _: <none>): Float {
    // getModule@10905
    if (this.parentState.modules.getModule(skill) != null) {
      // getAttribute@10723
    }
    if (null != null) {
      return null;
    }
    return 0;
  }

  function isSkillInSustain(_: <none>): Bool {
    // get@532
    var s = this.sustains.get(kind);
    if (s != null) {
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      if (s != null) {
      }
      return false;
    }
    return false;
  }

  function findSkill(_: <none>): other {
    while (this.skillInfos.length > 0) {
      if (this.skillInfos.length <= 0) {
      }
      0++;
      if (this.skillInfos.array[0].kind == kind) {
        break;
      }
    }
    return this.skillInfos.array[0];
  }

  function getSkillState(_: <none>): other {
    var s = null;
    while (this.skillInfos.length > 0) {
      if (this.skillInfos.length <= 0) {
      }
      0++;
      if (this.skillInfos.array[0].kind == kind) {
        s = this.skillInfos.array[0];
        break;
      }
    }
    if (s != null) {
      return s.state;
    }
    return null;
  }

  function activateSkill__impl(_: <none>) {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(1)) {
      return;
    }
    var s = null;
    while (this.skillInfos.length > 0) {
      if (this.skillInfos.length <= 0) {
      }
      0++;
      if (this.skillInfos.array[0].kind == kind) {
        s = this.skillInfos.array[0];
        break;
      }
    }
    if (s == null) {
      // string@388
      // __add__@21
      // __add__@21
      if (reg6 == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "" + string(this.parentState) + " trying to activate skill " + reg6 + " but not available");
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
      logError("spacecraft", getVersion(), "" + string(this.parentState) + " trying to activate skill " + reg6 + " but not available", false, new dynobj@10325(), null, null);
      return;
    }
    if (s.state != [unknown enum variant]) {
      return;
    }
    // nextState@10923
    this.nextState(s);
    // onSkillStateChanged@10932
    this.onSkillStateChanged(this.parentState, s, [unknown enum variant]);
  }

  function triggerCooldowns__impl() {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(2)) {
      return;
    }
    while (this.skillInfos.length > 0) {
      if (this.skillInfos.length <= 0) {
        var s = null;
      }
      s = this.skillInfos.array[0];
      0++;
      var prev = s.state;
      s.state = [unknown enum variant];
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      // getModule@10905
      if (this.parentState.modules.getModule(s.kind) != null) {
        // getAttribute@10723
      }
      if (null != null) {
      }
      s.endTime = get_value(st.$State.CURRENT_MODE).0.state.time + 0;
      // onSkillStateChanged@10932
      this.onSkillStateChanged(this.parentState, s, prev);
    }
  }

  function interruptCharges__impl() {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(3)) {
      return;
    }
    while (this.skillInfos.length > 0) {
      if (this.skillInfos.length <= 0) {
        var s = null;
      }
      s = this.skillInfos.array[0];
      0++;
      if (s.state != [unknown enum variant]) {
        continue;
      }
      s.state = [unknown enum variant];
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      // getModule@10905
      if (this.parentState.modules.getModule(s.kind) != null) {
        // getAttribute@10723
      }
      if (null != null) {
      }
      s.endTime = get_value(st.$State.CURRENT_MODE).0.state.time + 0;
      // onSkillStateChanged@10932
      this.onSkillStateChanged(this.parentState, s, [unknown enum variant]);
    }
  }

  function onSkillStateChanged(info: ent.Unit, prevState: other, _: other) {
    if (info.state == [unknown enum variant]) {
      if (prevState == [unknown enum variant]) {
        // getModule@10905
        if (this.parentState.modules.getModule(info.kind) != null) {
          // getAttribute@10723
        }
        var sustain = if (null != null) {
          null;
        } else {
          0;
        };
        if (this.sustains == null) {
        } else {
          if (this.sustains. == null) {
            this.sustains. = this.sustains;
          }
        }
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        // set@533
        this.sustains.set(info.kind, get_value(st.$State.CURRENT_MODE).0.state.time + sustain);
      }
    }
    // check@14
    var ship = if (ent.$Ship.check(unit)) {
      unit;
    } else {
      null;
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (ship != null) {
        if (ship.lastUser != null) {
        }
        if (null == ship) {
        }
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (null == get_value(st.$State.CURRENT_MODE).0.me) {
        if (info.state == [unknown enum variant]) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // getSkillIcon@13882
          // get_value@15807
          switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
            case 0:
            case 1:
          }
          get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).cooldownStart = get_value(st.$State.CURRENT_MODE).0.state.time;
          get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).cooldownEnd = info.endTime;
          if (prevState == [unknown enum variant]) {
            // set_charge@13905
            get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).chargeEnd = get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).set_charge(0);
            get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).chargeStart = get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).set_charge(0);
            get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).endTime = 0;
            get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).startTime = 0;
          }
        } else {
          if (info.state == [unknown enum variant]) {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            } else {
              // thrown@23
              throw thrown("Can't access game on server")
            }
            // getSkillIcon@13882
            // get_value@15807
            switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
              case 0:
              case 1:
            }
            get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).startTime = get_value(st.$State.CURRENT_MODE).0.state.time;
            get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).chargeStart = get_value(st.$State.CURRENT_MODE).0.state.time;
            get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).endTime = info.endTime;
            get_value(st.$State.CURRENT_MODE).0.ui.skillBar.getSkillIcon(info.kind).chargeEnd = info.endTime;
          }
        }
      }
      if (info.state == [unknown enum variant]) {
        if (reg4.parentState._targetLock != null) {
          if (reg4.parentState._targetLock.hull > 0) {
            // playSkillEffect@8971
            unit.playSkillEffect(info.kind);
          }
        }
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (info.state == [unknown enum variant]) {
        if (reg4.parentState._targetLock != null) {
          // getCombatSkill@8924
          if (unit.getCombatSkill(info.kind).attachmentId != 0) {
            if (ship != null) {
              // get@1423
              // getModule@10905
              if (reg4.parentState.modules.getModule(info.kind) != null) {
                // getAttribute@10723
              }
              if (null != null) {
              }
              // consumeAmmo@9196
              ship.consumeAmmo(get(unit.getCombatSkill(info.kind).attachmentId).id, 0);
            }
          }
          // getModule@10905
          // hasTag@10726
          if (reg4.parentState.modules.getModule(info.kind).hasTag("DropWeapon")) {
            // closure : <none>@41875
            // getEnemies@10992
            while (reg4.state.getEnemies(unit, unit.<none>).length > 0) {
              if (reg4.state.getEnemies(unit, unit.<none>).length <= 0) {
              }
              0++;
              // runSkill@10998
              this.state.runSkill(reg4.parentState.modules.getModule(info.kind), unit, reg4.state.getEnemies(unit, unit.<none>).array[0]);
            }
          } else {
            // runSkill@10998
            reg4.state.runSkill(reg4.parentState.modules.getModule(info.kind), unit, reg4.parentState._targetLock);
          }
        }
      }
    }
  }

  function updatePositioning(_: Float) {
    if (this.parentState._targetLock == null) {
      return;
    }
    if (this.parentState.isPositioningMain) {
      // rawDistanceSq@5421
      var distSq = this.parentState.rawDistanceSq(this.parentState._targetLock);
      // getApproachDistances@8869
      var approachDistances = this.parentState.getApproachDistances(this.parentState._targetLock, null, [unknown enum variant]);
      // set_positioning@10958
      // set_phaseKind@10964
    } else {
      if (this.positioning == [unknown enum variant]) {
        // pickDefaultPositioning@10934
        // set_positioning@10958
        // startSustainPhase@10935
        this.startSustainPhase();
      }
    }
    if (this.phaseKind == [unknown enum variant]) {
      // getStanceAffinity@10937
      var affinity = this.getStanceAffinity(null);
      var sustainScore = 1 + affinity.pos / 1 + affinity.neg;
      // set_phaseTime@10967
      // startTransitionPhase@10936
      this.startTransitionPhase();
    } else {
      if (this.phaseKind == [unknown enum variant]) {
        // getStanceAffinity@10937
        affinity = this.getStanceAffinity(null);
        sustainScore = 1 + affinity.pos / 1 + affinity.neg;
        // set_phaseTime@10967
        var scoreSum = 0;
        if (this.exitPositionings == null) {
        }
        while (this.exitPositionings.array.length > 0) {
          reg26++;
          if (this.exitPositionings.array.length <= 0) {
            var state = null;
          }
          state = this.exitPositionings.array.array[0];
          // getStanceAffinity@10937
          affinity = this.getStanceAffinity(state.pos);
          if (state.score != state.coeff) {
            if (state.obj != null) {
            }
          }
          state.score = state.coeff;
          if (state.score != state.score * 1 + affinity.pos + state.affinity / 1 + affinity.neg) {
            if (state.obj != null) {
            }
          }
          state.score = state.score * 1 + affinity.pos + state.affinity / 1 + affinity.neg;
          if (state.score != state.score * 1 + affinity.pos / 1 + affinity.neg - state.affinity) {
            if (state.obj != null) {
            }
          }
          state.score = state.score * 1 + affinity.pos / 1 + affinity.neg - state.affinity;
          scoreSum = scoreSum + state.score;
        }
        var cumulatedSum = 0;
        if (this.exitPositionings == null) {
        }
        while (this.exitPositionings.array.length > 0) {
          reg26++;
          if (this.exitPositionings.array.length <= 0) {
            state = null;
          }
          state = this.exitPositionings.array.array[0];
          if (state.score != state.score / scoreSum) {
            if (state.obj != null) {
            }
          }
          state.score = state.score / scoreSum;
          if (state.cumulated != state.cumulated + state.score * dt) {
            if (state.obj != null) {
            }
          }
          state.cumulated = state.cumulated + state.score * dt;
          cumulatedSum = cumulatedSum + state.cumulated;
        }
        if (this.exitPositionings == null) {
        }
        while (this.exitPositionings.array.length > 0) {
          reg26++;
          if (this.exitPositionings.array.length <= 0) {
          }
          if (null != null) {
            if (!null(this.exitPositionings.array.array[0])) {
              continue;
            }
          }
        }
        var max = this.exitPositionings.array.array[0];
        var bonus = $Const.TransitionPhase_BonusForBestScore * this.phaseTime / this.phaseDuration * dt;
        if (max.cumulated != max.cumulated + bonus) {
          if (max.obj != null) {
          }
        }
        max.cumulated = max.cumulated + bonus;
        cumulatedSum = cumulatedSum + bonus;
        var cumulatedSum2 = 0;
        if (this.exitPositionings == null) {
        }
        while (this.exitPositionings.array.length > 0) {
          reg26++;
          if (this.exitPositionings.array.length <= 0) {
            state = null;
          }
          state = this.exitPositionings.array.array[0];
          if (state.cumulatedNorm != state.cumulated / cumulatedSum - $Const.TransitionPhase_LowScoreCutoff) {
            if (state.obj != null) {
            }
          }
          state.cumulatedNorm = state.cumulated / cumulatedSum - $Const.TransitionPhase_LowScoreCutoff;
          cumulatedSum2 = cumulatedSum2 + state.cumulatedNorm;
        }
        if (this.exitPositionings == null) {
        }
        while (this.exitPositionings.array.length > 0) {
          reg26++;
          if (this.exitPositionings.array.length <= 0) {
            state = null;
          }
          state = this.exitPositionings.array.array[0];
          if (state.cumulatedNorm != state.cumulatedNorm / cumulatedSum2) {
            if (state.obj != null) {
            }
          }
          state.cumulatedNorm = state.cumulatedNorm / cumulatedSum2;
        }
        if (this.positioningOverride == [unknown enum variant]) {
        }
        // set_positioning@10958
        // startSustainPhase@10935
        this.startSustainPhase();
      }
    }
    var tCombat = this.parentState._targetLock.combat;
    // getOpposedPositioning@11034
    // set_positioning@10958
    // set_phaseKind@10964
    // set_phaseDuration@10970
    // set_phaseTime@10967
    // closure : <none>@41876
    if ((p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
      var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
      return proxy;
    } == null) {
    } else {
      // closure : <none>@41877
    }
    // map@21202
    if (map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
      var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
      return proxy;
    }.<none>) == null) {
    } else {
      while (map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
        var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
        return proxy;
      }.<none>).length > 0) {
        if (map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
          var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
          return proxy;
        }.<none>).length <= 0) {
        }
        0++;
        if (map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
          var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
          return proxy;
        }.<none>).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
            var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
            return proxy;
          }.<none>)) == null) {
          }
          if (new hxbit.ArrayProxyData@935(map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
            var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
            return proxy;
          }.<none>)). == null) {
            new hxbit.ArrayProxyData@935(map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
              var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
              return proxy;
            }.<none>)). = new hxbit.ArrayProxyData@935(map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
              var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
              return proxy;
            }.<none>));
          }
          // bindHost@23325
          map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
            var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
            return proxy;
          }.<none>).array[0].bindHost(new hxbit.ArrayProxyData@935(map(tCombat.exitPositionings, (p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208) -> {
            var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
            return proxy;
          }.<none>)), 0);
        }
      }
    }
    // set_exitPositionings@10973
  }

  function pickDefaultPositioning(_: Float): other {
    // getApproachDistances@8869
    var lr = this.parentState.getApproachDistances(this.parentState._targetLock, null, [unknown enum variant]);
    // getApproachDistances@8869
    var sr = this.parentState.getApproachDistances(this.parentState._targetLock, null, [unknown enum variant]);
    var dist = lr.min + sr.max / 2;
    // math_sqrt@15808
    // math_sqrt@15808
    // math_acos@16705
    var angle = math_acos(this.parentState.rotateX * this.parentState._targetLock.rotateX + this.parentState.rotateY * this.parentState._targetLock.rotateY + this.parentState.rotateZ * this.parentState._targetLock.rotateZ / math_sqrt(this.parentState.rotateX * this.parentState.rotateX + this.parentState.rotateY * this.parentState.rotateY + this.parentState.rotateZ * this.parentState.rotateZ) * math_sqrt(this.parentState._targetLock.rotateX * this.parentState._targetLock.rotateX + this.parentState._targetLock.rotateY * this.parentState._targetLock.rotateY + this.parentState._targetLock.rotateZ * this.parentState._targetLock.rotateZ));
    var isFront = true;
    isFront = false;
    var isBack = true;
    isBack = false;
    var isLongRange = true;
    isLongRange = false;
    if (isLongRange) {
      if (isFront) {
        return [unknown enum variant];
      }
      if (isBack) {
        return [unknown enum variant];
      }
      return [unknown enum variant];
    }
    if (isFront) {
      return [unknown enum variant];
    }
    if (isBack) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function startSustainPhase() {
    // set_phaseKind@10964
    var min = $Const.SustainPhase_BaseMinDuration;
    var max = $Const.SustainPhase_BaseMaxDuration;
    // set_phaseDuration@10970
    // set_phaseTime@10967
  }

  function startTransitionPhase() {
    // set_phaseKind@10964
    var min = $Const.TransitionPhase_BaseMinDuration;
    var max = $Const.TransitionPhase_BaseMaxDuration;
    // set_phaseDuration@10970
    // set_phaseTime@10967
    var randMax = $Const.TransitionPhase_RandCoeffMax;
    if (this.exitPositionings == null) {
    }
    // resize@83
    this.exitPositionings.array.resize(0);
    // mark@21203
    mark(this.exitPositionings);
    // enumConstructor@16378
    // resolve@551
    var inf = $Data.affinity.resolve(enumConstructor(this.positioning), null, null);
    while (inf.values.length > 0) {
      reg21++;
      if (inf.values.length <= 0) {
        var v = null;
      }
      v = inf.values.array[0];
      // toPositioning@11035
      if (new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(v.value, random() * randMax - 1 + 1, 0, 0, toPositioning(v.state), 0) != null) {
        if (this.exitPositionings == null) {
        }
        if (this.exitPositionings. == null) {
        }
      }
      // push@64
      if (this.exitPositionings.obj != null) {
      }
    }
  }

  function getStanceAffinity(_: other): other {
    var affinity = {neg: 0, pos: 0};
    // closure : <none>@41878
    var getVal = affinity.<none>;
    if (positioning == null) {
      getVal(this.parentState, this.parentState.combat.positioning);
      if (this.parentState._targetLock != null) {
      }
      getVal(this.parentState._targetLock, null);
    } else {
      getVal(this.parentState, positioning);
      // getOpposedPositioning@11034
      getVal(this.parentState._targetLock, getOpposedPositioning(positioning));
    }
    return affinity;
  }

  function getPhaseRemainingTime(): Float {
    if (this.phaseKind == [unknown enum variant]) {
      return 0;
    }
    // getStanceAffinity@10937
    var affinity = this.getStanceAffinity(null);
    var score = 1 + affinity.pos / 1 + affinity.neg;
    return this.phaseDuration - this.phaseTime * score;
  }

  function isAtLongRange(): Bool {
    switch (this.positioning.constructorIndex) {
      default:
        return false;
        return true;
    }
  }

  function isAtShortRange(): Bool {
    switch (this.positioning.constructorIndex) {
      default:
        return false;
        return true;
    }
  }

  function isInFront(): Bool {
    switch (this.positioning.constructorIndex) {
      default:
        return false;
        return true;
    }
  }

  function isInBack(): Bool {
    switch (this.positioning.constructorIndex) {
      default:
        return false;
        return true;
    }
  }

  function isOnFlank(): Bool {
    switch (this.positioning.constructorIndex) {
      default:
        return false;
        return true;
    }
  }

  function getCLID(): Int {
    return st.$UnitCombat.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@11036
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
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = {name: "affinity", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[1] = {name: "coeff", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[2] = {name: "cumulated", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[3] = {name: "cumulatedNorm", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[4] = {name: "pos", opt: false, type: PEnum("st.Positioning")};
    alloc_array([missing expr], 6)[5] = {name: "score", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$UnitCombat.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.state != null) {
      // markReferences@11003
      this.state.markReferences(mark, from);
    }
    if (this.positioning != null) {
      // doMarkReferences@36216
      doMarkReferences(this.positioning, mark, from);
    }
    if (this.positioningOverride != null) {
      // doMarkReferences@36216
      doMarkReferences(this.positioningOverride, mark, from);
    }
    if (this.phaseKind != null) {
      // doMarkReferences@36221
      doMarkReferences(this.phaseKind, mark, from);
    }
    if (this.exitPositionings != null) {
      if (this.exitPositionings == null) {
      }
      while (this.exitPositionings.array.length > 0) {
        reg5++;
        if (this.exitPositionings.array.length <= 0) {
          var __val = null;
        }
        __val = this.exitPositionings.array.array[0];
        if (__val != null) {
          if (__val.pos != null) {
            // doMarkReferences@36216
            doMarkReferences(__val.pos, mark, from);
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
    if (this.state != null) {
      if (this.state.__mark && -2147483648 != 0) {
        // set_state@10952
      } else {
        // clearReferences@11004
        this.state.clearReferences(mark);
      }
    }
    // doClearReferences@36217
    var _e = doClearReferences(this.positioning, mark);
    if (_e != this.positioning) {
      // set_positioning@10958
    }
    // doClearReferences@36217
    _e = doClearReferences(this.positioningOverride, mark);
    if (_e != this.positioningOverride) {
      // set_positioningOverride@10961
    }
    // doClearReferences@36222
    _e = doClearReferences(this.phaseKind, mark);
    if (_e != this.phaseKind) {
      // set_phaseKind@10964
    }
    var __arr = this.exitPositionings;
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
          // doClearReferences@36217
          _e = doClearReferences(__val.pos, mark);
          if (_e != __val.pos) {
            if (__val.obj != null) {
            }
            __val.pos = _e;
          }
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // set_positioning@10958
    // set_positioningOverride@10961
    // set_phaseKind@10964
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
          // bindHost@23325
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_exitPositionings@10973
    // alloc_array@333
    // <none>@334
    this.skillInfos = <none>(alloc_array([missing expr], 0));
    this.sustains = new haxe.ds.StringMap@137();
    this.tempSkills = new haxe.ds.StringMap@137();
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@11037
    doUnserialize(__ctx, this);
  }

  function __net_mark_state(_: st.Combat): st.Combat {
    if (this.state != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_state(_: st.Combat): st.Combat {
    if (this.state != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.state = v;
    return v;
  }

  function get_networkPropState(): Int {
    return 1;
  }

  function __net_mark_stance(_: <none>): <none> {
    if (this.stance != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_stance(_: <none>): <none> {
    if (this.stance != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.stance = v;
    return v;
  }

  function get_networkPropStance(): Int {
    return 2;
  }

  function __net_mark_positioning(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.positioning, v)) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_positioning(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.positioning, v)) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.positioning = v;
    return v;
  }

  function get_networkPropPositioning(): Int {
    return 3;
  }

  function __net_mark_positioningOverride(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.positioningOverride, v)) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    return v;
  }

  function set_positioningOverride(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.positioningOverride, v)) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    this.positioningOverride = v;
    return v;
  }

  function get_networkPropPositioningOverride(): Int {
    return 4;
  }

  function __net_mark_phaseKind(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.phaseKind, v)) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function set_phaseKind(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.phaseKind, v)) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this.phaseKind = v;
    return v;
  }

  function get_networkPropPhaseKind(): Int {
    return 5;
  }

  function __net_mark_phaseTime(_: Float): Float {
    if (this.phaseTime != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    return v;
  }

  function set_phaseTime(_: Float): Float {
    if (this.phaseTime != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    this.phaseTime = v;
    return v;
  }

  function get_networkPropPhaseTime(): Int {
    return 6;
  }

  function __net_mark_phaseDuration(_: Float): Float {
    if (this.phaseDuration != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_phaseDuration(_: Float): Float {
    if (this.phaseDuration != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.phaseDuration = v;
    return v;
  }

  function get_networkPropPhaseDuration(): Int {
    return 7;
  }

  function __net_mark_exitPositionings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.exitPositionings != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 8;
      }
    }
    return v;
  }

  function set_exitPositionings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.exitPositionings != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 8;
      }
    }
    this.exitPositionings = v;
    return v;
  }

  function get_networkPropExitPositionings(): Int {
    return 8;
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
        // networkSetBit@5031
        this.networkSetBit(6);
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
      case 8:
        // networkSetBit@5031
        this.networkSetBit(8);
    }
  }

  function activateSkill(_: <none>) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@10918
        if (!this.networkAllow(0, 1, this.__host.self.ownerObject)) {
          // networkGetName@10985
          var fieldName = this.networkGetName(1, true);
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(kind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      if (!this.__host.isAuth) {
        return;
      }
    }
    // activateSkill__impl@10929
    this.activateSkill__impl(kind);
  }

  function triggerCooldowns() {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@10918
        if (!this.networkAllow(0, 2, this.__host.self.ownerObject)) {
          // networkGetName@10985
          var fieldName = this.networkGetName(2, true);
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
      }
      if (!this.__host.isAuth) {
        return;
      }
    }
    // triggerCooldowns__impl@10930
    this.triggerCooldowns__impl();
  }

  function interruptCharges() {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@10918
        if (!this.networkAllow(0, 3, this.__host.self.ownerObject)) {
          // networkGetName@10985
          var fieldName = this.networkGetName(3, true);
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
      if (!this.__host.isAuth) {
        return;
      }
    }
    // interruptCharges__impl@10931
    this.interruptCharges__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.state == null) {
      } else {
        if (this.state. == null) {
          this.state. = this.state;
        }
      }
      ctx.input(this.state);
    }
    if (b1 && 4 != 0) {
      // addString@5139
      ctx.addString(this.stance);
    }
    if (b1 && 8 != 0) {
      // set@533
      ctx.usedEnums.set("st.Positioning", true);
      // doSerialize@23455
      doSerialize(ctx, this.positioning);
    }
    if (b1 && 16 != 0) {
      // set@533
      ctx.usedEnums.set("st.Positioning", true);
      // doSerialize@23455
      doSerialize(ctx, this.positioningOverride);
    }
    if (b1 && 32 != 0) {
      // set@533
      ctx.usedEnums.set("st.PositioningPhase", true);
      // doSerialize@36218
      doSerialize(ctx, this.phaseKind);
    }
    if (b1 && 64 != 0) {
      // addFloat@5124
      ctx.addFloat(this.phaseTime);
    }
    if (b1 && 128 != 0) {
      // addFloat@5124
      ctx.addFloat(this.phaseDuration);
    }
    if (b1 && 256 != 0) {
      if (this.exitPositionings == null) {
      }
      if (this.exitPositionings.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.exitPositionings.array.length + 1);
        while (this.exitPositionings.array.length > 0) {
          if (this.exitPositionings.array.length <= 0) {
          }
          0++;
          if (this.exitPositionings.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          if (this.exitPositionings.array.array[0].pos != null) {
          }
          // addInt@5121
          ctx.addInt(0 || 1 + 1);
          // addFloat@5124
          ctx.addFloat(this.exitPositionings.array.array[0].affinity);
          // addFloat@5124
          ctx.addFloat(this.exitPositionings.array.array[0].coeff);
          // addFloat@5124
          ctx.addFloat(this.exitPositionings.array.array[0].cumulated);
          // addFloat@5124
          ctx.addFloat(this.exitPositionings.array.array[0].cumulatedNorm);
          if (0 || 1 && 1 != 0) {
            // set@533
            ctx.usedEnums.set("st.Positioning", true);
            // doSerialize@23455
            doSerialize(ctx, this.exitPositionings.array.array[0].pos);
          }
          // addFloat@5124
          ctx.addFloat(this.exitPositionings.array.array[0].score);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // set_state@10952
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getString@5142
      var v0 = ctx.getString();
      // set_stance@10955
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // doUnserialize@23459
      var __e = doUnserialize(ctx);
      // set_positioning@10958
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // doUnserialize@23459
      __e = doUnserialize(ctx);
      // set_positioningOverride@10961
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // doUnserialize@36219
      __e = doUnserialize(ctx);
      // set_phaseKind@10964
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_phaseTime@10967
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_phaseDuration@10970
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg24++;
          // getInt@5133
          if (ctx.getInt() == 0) {
            var e0 = null;
          }
          ctx.getInt()--;
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          if (ctx.getInt() && 1 != 0) {
            // doUnserialize@23459
          }
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          e0 = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(ctx.input.getFloat(ctx.inPos), ctx.input.getFloat(ctx.inPos), ctx.input.getFloat(ctx.inPos), ctx.input.getFloat(ctx.inPos), doUnserialize(ctx), ctx.input.getFloat(ctx.inPos));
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
            e0 = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_exitPositionings@10973
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 510;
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
          // bindHost@23325
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_exitPositionings@10973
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
        var kind = null;
        // getString@5142
        var v0 = __ctx.getString();
        kind = v0;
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
            // networkAllow@10918
            if (!this.networkAllow(0, 1, this.__host.get_rpcClient().ownerObject)) {
              return false;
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
              // addString@5139
              this.__host.clients.array[0].ctx.addString(kind);
              // endRPC@5264
              this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
            }
          }
        }
        // activateSkill__impl@10929
        this.activateSkill__impl(kind);
      case 2:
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
            // networkAllow@10918
            if (!this.networkAllow(0, 2, this.__host.get_rpcClient().ownerObject)) {
              return false;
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
              // endRPC@5264
              this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
            }
          }
        }
        // triggerCooldowns__impl@10930
        this.triggerCooldowns__impl();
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
            // get_rpcClient@5249
            // networkAllow@10918
            if (!this.networkAllow(0, 3, this.__host.get_rpcClient().ownerObject)) {
              return false;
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
              // endRPC@5264
              this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null));
            }
          }
        }
        // interruptCharges__impl@10931
        this.interruptCharges__impl();
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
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
        return "state";
        return "stance";
        return "positioning";
        return "positioningOverride";
        return "phaseKind";
        return "phaseTime";
        return "phaseDuration";
        return "exitPositionings";
        return "activateSkill";
        return "triggerCooldowns";
        return "interruptCharges";
    }
  }
}

class st.$UnitCombat extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.UnitCombat) {
    // set_state@10952
    // getString@5142
    var v0 = __ctx.getString();
    // set_stance@10955
    // doUnserialize@23459
    var __e = doUnserialize(__ctx);
    // set_positioning@10958
    // doUnserialize@23459
    __e = doUnserialize(__ctx);
    // set_positioningOverride@10961
    // doUnserialize@36219
    __e = doUnserialize(__ctx);
    // set_phaseKind@10964
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_phaseTime@10967
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_phaseDuration@10970
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg24++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
        }
        __ctx.getInt()--;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        if (__ctx.getInt() && 1 != 0) {
          // doUnserialize@23459
        }
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        e0 = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(__ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos), __ctx.input.getFloat(__ctx.inPos), doUnserialize(__ctx), __ctx.input.getFloat(__ctx.inPos));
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
          e0 = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_exitPositionings@10973
  }

  dynamic function __constructor__(combat: ent.Unit, _: st.Combat) {
    this.tempSkills = new haxe.ds.StringMap@137();
    this.sustains = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.skillInfos = <none>(alloc_array([missing expr], 0));
    this.phaseKind = [unknown enum variant];
    this.positioningOverride = [unknown enum variant];
    this.positioning = [unknown enum variant];
    this.databaseFlags = this.databaseFlags || 1;
    // __constructor__@5334
    __constructor__(this, unit);
    // set_state@10952
    // set_stance@10955
    // getClass@15771
    if (getClass(this) == st.$UnitCombat) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function toPositioning(): other {
    switch (kind) {
      default:
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doSerialize(__this: st.UnitCombat) {
    if (__this.state == null) {
    } else {
      if (__this.state. == null) {
        __this.state. = __this.state;
      }
    }
    __ctx.input(__this.state);
    // addString@5139
    __ctx.addString(__this.stance);
    // set@533
    __ctx.usedEnums.set("st.Positioning", true);
    // doSerialize@23455
    doSerialize(__ctx, __this.positioning);
    // set@533
    __ctx.usedEnums.set("st.Positioning", true);
    // doSerialize@23455
    doSerialize(__ctx, __this.positioningOverride);
    // set@533
    __ctx.usedEnums.set("st.PositioningPhase", true);
    // doSerialize@36218
    doSerialize(__ctx, __this.phaseKind);
    // addFloat@5124
    __ctx.addFloat(__this.phaseTime);
    // addFloat@5124
    __ctx.addFloat(__this.phaseDuration);
    if (__this.exitPositionings == null) {
    }
    if (__this.exitPositionings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.exitPositionings.array.length + 1);
      while (__this.exitPositionings.array.length > 0) {
        if (__this.exitPositionings.array.length <= 0) {
        }
        0++;
        if (__this.exitPositionings.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.exitPositionings.array.array[0].pos != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 + 1);
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].affinity);
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].coeff);
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].cumulated);
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].cumulatedNorm);
        if (0 || 1 && 1 != 0) {
          // set@533
          __ctx.usedEnums.set("st.Positioning", true);
          // doSerialize@23455
          doSerialize(__ctx, __this.exitPositionings.array.array[0].pos);
        }
        // addFloat@5124
        __ctx.addFloat(__this.exitPositionings.array.array[0].score);
      }
    }
  }

  dynamic function getOpposedPositioning(): other {
    switch (pos.constructorIndex) {
      default:
        return pos;
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

static function <none>(_: other) {
  // onSkillStateChanged@10932
  reg0.1.onSkillStateChanged(reg0.1.parentState, reg0.0, [unknown enum variant]);
}

static function <none>(e: ent.Unit, _: ent.Unit): Bool {
  if (reg1._targetLock == e) {
    // isInBack@10942
  }
  if (reg1.combat.isInBack()) {
  }
  return false;
}

static function <none>(p: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208): hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208 {
  var proxy = new hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208@15078(p.affinity, p.coeff, p.cumulated, p.cumulatedNorm, p.pos, p.score);
  return proxy;
}

static function <none>(_: Function, _: Dynamic): Dynamic {
  return reg0(reg1);
}

static function <none>(u: other, p: ent.Unit, _: other) {
  if (p != null) {
  }
  if (reg2 == null) {
    return;
  }
  var affinityVal = 0;
  // get@532
  var inf = $Data.skill.byId.get(p.combat.stance);
  // get_affinity@1872
  if (get_affinity(inf.props) != null) {
    // get_affinity@1872
    while (get_affinity(inf.props).values.length > 0) {
      reg17++;
      if (get_affinity(inf.props).values.length <= 0) {
        var a = null;
      }
      a = get_affinity(inf.props).values.array[0];
      // toPositioning@11035
      if (toPositioning(a.state) == reg2) {
        affinityVal = a.value;
        break;
      }
    }
  }
  // getCombatManeuvering@8867
  u.pos = u.pos + affinityVal * p.getCombatManeuvering();
  // getCombatManeuvering@8867
  u.neg = u.neg - affinityVal * p.getCombatManeuvering();
}

