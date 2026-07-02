// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.seq.$FtlSequence extends hl.Class {

  dynamic function __constructor__(from: ent.Ship, fromPos: ent.System, initialHull: h3d.VectorImpl, discoverSystem: Float, toPO: Bool, _: other) {
    // alloc_bytes@14396
    // allocF64@57
    this.damagingHitTimes = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.shieldHitTimes = allocF64(alloc_bytes(0), 0);
    this.tmpPos = new h3d.VectorImpl@664(0, 0, 0);
    this.from = from;
    this.fromPos = fromPos;
    if (toPO != null) {
    } else {
      if (ship.cinematicSystem != null) {
      }
      // getEntryPoint@5557
    }
    this.toPO = ship.currentSystem.getEntryPoint(from, fromPos);
    this.fromHull = initialHull;
    this.currentHull = ship.hull;
    this.discoverSystem = discoverSystem;
    // __constructor__@9444
    __constructor__(this, ship);
  }

  dynamic function splitDamages(numSplits: Int, variance: Float): hl.types.ArrayBytes_Float {
    // alloc_bytes@14396
    // allocF64@57
    var splits = allocF64(alloc_bytes(0), 0);
    var i = 0;
    while (numSplits - 1 > i) {
      i++;
      // push@166
    }
    // closure : <none>@28518
    while (true) {
      while (splits.length - 1 > 0) {
        reg8++;
        if (splits.length <= 0) {
        }
        if (splits.length <= 0 + 1) {
        }
        if (splits.length <= 0) {
        }
        if (splits.length <= 0 + 1) {
        }
        if (splits.length <= 0) {
          // __expand@196
          splits.__expand(0);
        }
        splits.bytes[0 << 3] = splits.bytes[0 + 1 << 3];
        if (splits.length <= 0 + 1) {
          // __expand@196
          splits.__expand(0 + 1);
        }
        splits.bytes[0 + 1 << 3] = splits.bytes[0 << 3];
      }
    }
    // push@166
    var prev = 0;
    var avg = total / numSplits;
    while (splits.length > 0) {
      i = 0;
      i++;
      if (splits.length <= i) {
        var temp = 0;
      }
      temp = splits.bytes[i << 3];
      if (splits.length <= i) {
      }
      if (splits.length <= i) {
        // __expand@196
        splits.__expand(i);
      }
      splits.bytes[i << 3] = avg + variance * total * splits.bytes[i << 3] - prev - avg;
      prev = temp;
    }
    return splits;
  }

  dynamic function generateHitTimes(baseTime: Float): hl.types.ArrayBytes_Float {
    var hitPeriod = 0.5;
    // math_ceil@621
    var hitCount = math_ceil(duration / hitPeriod);
    if ($Main.PREFS.demo) {
      hitCount = 0;
    }
    // alloc_bytes@14396
    // allocF64@57
    var hits = allocF64(alloc_bytes(0), 0);
    var i = 0;
    while (hitCount > i) {
      i++;
      var t = random() * duration;
      // push@166
    }
    // closure : <none>@28517
    while (true) {
      while (hits.length - 1 > 0) {
        reg14++;
        if (hits.length <= 0) {
        }
        if (hits.length <= 0 + 1) {
        }
        if (hits.length <= 0) {
        }
        if (hits.length <= 0 + 1) {
        }
        if (hits.length <= 0) {
          // __expand@196
          hits.__expand(0);
        }
        hits.bytes[0 << 3] = hits.bytes[0 + 1 << 3];
        if (hits.length <= 0 + 1) {
          // __expand@196
          hits.__expand(0 + 1);
        }
        hits.bytes[0 + 1 << 3] = hits.bytes[0 << 3];
      }
    }
    return hits;
  }
}

class ent.ux.seq.FtlSequence extends ent.ux.CinematicSequence {
  var from: ent.System;
  var fromPos: h3d.VectorImpl;
  var toPO: other;
  var timer: Float;
  var travelFx: gfx.FxHandler;
  var outFx: gfx.FxHandler;
  var tmpPos: h3d.VectorImpl;
  var fromHull: Float;
  var currentHull: Float;
  var discoverSystem: Bool;
  var shieldHitTimes: hl.types.ArrayBytes_Float;
  var damagingHitTimes: hl.types.ArrayBytes_Float;
  var hitDamages: hl.types.ArrayBytes_Float;
  var sfx: shiro.audio.SoundObject;

  static function __constructor__(ship: ent.ux.seq.FtlSequence, from: ent.Ship, fromPos: ent.System, initialHull: h3d.VectorImpl, discoverSystem: Float, toPO: Bool, _: other) {
    // alloc_bytes@14396
    // allocF64@57
    this.damagingHitTimes = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.shieldHitTimes = allocF64(alloc_bytes(0), 0);
    this.tmpPos = new h3d.VectorImpl@664(0, 0, 0);
    this.from = from;
    this.fromPos = fromPos;
    if (toPO != null) {
    } else {
      if (ship.cinematicSystem != null) {
      }
      // getEntryPoint@5557
    }
    this.toPO = ship.currentSystem.getEntryPoint(from, fromPos);
    this.fromHull = initialHull;
    this.currentHull = ship.hull;
    this.discoverSystem = discoverSystem;
    // __constructor__@9444
    __constructor__(this, ship);
  }

  static function splitDamages(total: Float, numSplits: Int, variance: Float): hl.types.ArrayBytes_Float {
    // alloc_bytes@14396
    // allocF64@57
    var splits = allocF64(alloc_bytes(0), 0);
    var i = 0;
    while (numSplits - 1 > i) {
      i++;
      // push@166
    }
    // closure : <none>@28518
    while (true) {
      while (splits.length - 1 > 0) {
        reg8++;
        if (splits.length <= 0) {
        }
        if (splits.length <= 0 + 1) {
        }
        if (splits.length <= 0) {
        }
        if (splits.length <= 0 + 1) {
        }
        if (splits.length <= 0) {
          // __expand@196
          splits.__expand(0);
        }
        splits.bytes[0 << 3] = splits.bytes[0 + 1 << 3];
        if (splits.length <= 0 + 1) {
          // __expand@196
          splits.__expand(0 + 1);
        }
        splits.bytes[0 + 1 << 3] = splits.bytes[0 << 3];
      }
    }
    // push@166
    var prev = 0;
    var avg = total / numSplits;
    while (splits.length > 0) {
      i = 0;
      i++;
      if (splits.length <= i) {
        var temp = 0;
      }
      temp = splits.bytes[i << 3];
      if (splits.length <= i) {
      }
      if (splits.length <= i) {
        // __expand@196
        splits.__expand(i);
      }
      splits.bytes[i << 3] = avg + variance * total * splits.bytes[i << 3] - prev - avg;
      prev = temp;
    }
    return splits;
  }

  static function generateHitTimes(duration: Float, baseTime: Float): hl.types.ArrayBytes_Float {
    var hitPeriod = 0.5;
    // math_ceil@621
    var hitCount = math_ceil(duration / hitPeriod);
    if ($Main.PREFS.demo) {
      hitCount = 0;
    }
    // alloc_bytes@14396
    // allocF64@57
    var hits = allocF64(alloc_bytes(0), 0);
    var i = 0;
    while (hitCount > i) {
      i++;
      var t = random() * duration;
      // push@166
    }
    // closure : <none>@28517
    while (true) {
      while (hits.length - 1 > 0) {
        reg14++;
        if (hits.length <= 0) {
        }
        if (hits.length <= 0 + 1) {
        }
        if (hits.length <= 0) {
        }
        if (hits.length <= 0 + 1) {
        }
        if (hits.length <= 0) {
          // __expand@196
          hits.__expand(0);
        }
        hits.bytes[0 << 3] = hits.bytes[0 + 1 << 3];
        if (hits.length <= 0 + 1) {
          // __expand@196
          hits.__expand(0 + 1);
        }
        hits.bytes[0 + 1 << 3] = hits.bytes[0 << 3];
      }
    }
    return hits;
  }

  function createPath(): other {
    return null;
  }

  function onStart() {
    // get_isMine@9415
    if (this.get_isMine()) {
      $Game._inst.lockCheckWorld = true;
      if (this.discoverSystem) {
        if (this.ship.cinematicSystem != null) {
        }
        // removeHud@5401
        this.ship.currentSystem.removeHud();
      }
      var shieldDuration = $Const.FTLAnimMinTravelDelay * this.ship.systems.ftoilAdjust;
      // generateHitTimes@23625
      this.shieldHitTimes = generateHitTimes(shieldDuration, 0);
      var totalDamage = this.fromHull - this.currentHull;
      var duration = $Const.FTLAnimMinTravelDelay;
      // generateHitTimes@23625
      this.damagingHitTimes = generateHitTimes(duration - shieldDuration, shieldDuration);
      // splitDamages@23626
      this.hitDamages = splitDamages(totalDamage, this.damagingHitTimes.length, 0.8);
      this.ship.__host = null;
      // set_hull@8937
      this.ship.__host = this.ship.__host;
      this.ship.clientDisableMovementUpdate = true;
    }
    // get_isMine@9415
    if (!this.get_isMine()) {
      if ($Game._inst.me.currentShip != null) {
      }
      if ($Game._inst.me.persona.cinematicSystem != null) {
      }
      if (this.from == $Game._inst.me.persona.currentSystem) {
      }
    }
    if (true) {
      // travel@23623
      this.travel();
    } else {
      if ($Game._inst.me.currentShip != null) {
      }
      if ($Game._inst.me.persona.cinematicSystem != null) {
      }
      if (this.ship.currentSystem == $Game._inst.me.persona.currentSystem) {
        // arrival@23624
        this.arrival();
      }
    }
    // get_isMine@9415
    if (this.get_isMine()) {
      // lockInput@13204
      $Game._inst.ctrl.lockInput([unknown enum variant]);
      if (!$Main.PREFS.demo) {
        this.ship.cinematicSystem = this.from;
      }
      if ($Game._inst.me.currentShip != null) {
      }
      this.sfx = $Game._inst.me.persona.<field80>("FTL_Enter", null, null);
    }
  }

  function doUpdate(_: Float): Bool {
    // bypassSequence@23511
    if (bypassSequence(null)) {
      this.ship.cinematicSystem = null;
      // syncWorld@4965
      $Game._inst.syncWorld();
      return true;
    }
    // get_isMine@9415
    if (reg2.get_isMine()) {
      while (this.ship.externalTools.length > 0) {
        if (this.ship.externalTools.length <= 0) {
          var t = null;
        }
        t = this.ship.externalTools.array[0];
        0++;
        // check@14
        if (ent.ux.tool.$Thruster.check(t)) {
          var thruster = t;
        }
        thruster = null;
        if (thruster != null) {
          // setThrust@28440
          thruster.setThrust(1, 0, 1);
        }
      }
      var time = $Const.FTLAnimMinTravelDelay - this.timer;
      // isPlaying@9241
      if (this.ship.ftlShield.isPlaying()) {
        var shieldStopTime = $Const.FTLAnimMinTravelDelay * this.ship.systems.ftoilAdjust;
        // stop@9242
        this.ship.ftlShield.stop();
      }
      if (this.shieldHitTimes.length > 0) {
        if (this.shieldHitTimes.length <= this.shieldHitTimes.length - 1) {
        }
        // srand@20919
        // srand@20919
        // srand@20919
      } else {
        // math_sqrt@15808
      }
      var dir = new h3d.VectorImpl@664(srand(null) * 1 / math_sqrt(0), srand(null) * 1 / math_sqrt(0), srand(null) * 1 / math_sqrt(0));
      // playImpact@9243
      this.ship.ftlShield.playImpact(dir);
      // pop@165
      if (this.damagingHitTimes.length > 0) {
        if (this.damagingHitTimes.length <= this.damagingHitTimes.length - 1) {
        }
        // pickRandomHitSegment@9233
        var hitPos = pickRandomHitSegment(this.ship, null).hitPos;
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
        var posLocal = new h3d.VectorImpl@664(hitPos.x + this.ship.x + get_value(st.$State.CURRENT_MODE).0.s3d.x, hitPos.y + this.ship.y + get_value(st.$State.CURRENT_MODE).0.s3d.y, hitPos.z + this.ship.z + get_value(st.$State.CURRENT_MODE).0.s3d.z);
        // getInvPos@3902
        var invMat = this.ship.obj.getInvPos();
        posLocal.x = posLocal.x * invMat._11 + posLocal.y * invMat._21 + posLocal.z * invMat._31 + invMat._41;
        posLocal.y = posLocal.x * invMat._12 + posLocal.y * invMat._22 + posLocal.z * invMat._32 + invMat._42;
        posLocal.z = posLocal.x * invMat._13 + posLocal.y * invMat._23 + posLocal.z * invMat._33 + invMat._43;
        // fromPrefabRes@21634
        new dynobj@10325()["offset"] = posLocal;
        // playFx@5432
        // shakeImpulse@14187
        $Game._inst.shake.shakeImpulse("FtlDamage", null);
        // pop@165
        var damage = this.hitDamages.pop();
        this.ship.__host = null;
        // set_hull@8937
        this.ship.__host = this.ship.__host;
        // pop@165
      }
    }
    this.ship.__host = null;
    // getCurrentPos@23622
    // setPosition@5423
    this.ship.setPosition(this.getCurrentPos());
    // isNearlyZero@17607
    if (isNearlyZero(1 - 2 * this.toPO.qy * this.toPO.qy + this.toPO.qz * this.toPO.qz - this.ship.rotateX, 0.0001)) {
      // isNearlyZero@17607
      if (isNearlyZero(2 * this.toPO.qx * this.toPO.qy + this.toPO.qz * this.toPO.qw - this.ship.rotateY, reg61)) {
        // isNearlyZero@17607
        if (isNearlyZero(2 * this.toPO.qx * this.toPO.qz - this.toPO.qy * this.toPO.qw - this.ship.rotateZ, reg62)) {
          // isNearlyZero@17607
          if (isNearlyZero(2 * this.toPO.qx * this.toPO.qz + this.toPO.qy * this.toPO.qw - this.ship.rotateUpX, reg63)) {
            // isNearlyZero@17607
            if (isNearlyZero(2 * this.toPO.qy * this.toPO.qz - this.toPO.qx * this.toPO.qw - this.ship.rotateUpY, reg64)) {
              // isNearlyZero@17607
              if (isNearlyZero(1 - 2 * this.toPO.qx * this.toPO.qx + this.toPO.qy * this.toPO.qy - this.ship.rotateUpZ, reg82)) {
                // isNearlyZero@17607
                if (isNearlyZero(0 - this.ship.tiltX, reg83)) {
                  // isNearlyZero@17607
                }
              }
            }
          }
        }
      }
    }
    if (!isNearlyZero(0 - this.ship.tiltY, reg84)) {
      // _orientTo@8810
      _orientTo(this.ship, this.ship.locationId, 1 - 2 * this.toPO.qy * this.toPO.qy + this.toPO.qz * this.toPO.qz, 2 * this.toPO.qx * this.toPO.qy + this.toPO.qz * this.toPO.qw, 2 * this.toPO.qx * this.toPO.qz - this.toPO.qy * this.toPO.qw, 2 * this.toPO.qx * this.toPO.qz + this.toPO.qy * this.toPO.qw, 2 * this.toPO.qy * this.toPO.qz - this.toPO.qx * this.toPO.qw, 1 - 2 * this.toPO.qx * this.toPO.qx + this.toPO.qy * this.toPO.qy, 0, 0);
    }
    this.ship.__host = this.ship.__host;
    reg2.timer = reg2.timer - dt;
    return true;
    return false;
  }

  function onEnd() {
    // get_isMine@9415
    if (this.get_isMine()) {
      $Game._inst.lockCheckWorld = false;
      // unlockInput@13205
      $Game._inst.ctrl.unlockInput();
      // unlockMinZoom@13612
      $Game._inst.shipCtrl.cam.unlockMinZoom();
      this.ship.cinematicSystem = null;
      this.ship.__host = null;
      // _setPosOrient@8809
      this.ship._setPosOrient(this.ship.locationId, this.toPO);
      // set_hull@8937
      this.ship.__host = this.ship.__host;
      // remove@6022
      this.travelFx.remove(null);
      this.travelFx = null;
      // onSystemChanged@14531
      $Game._inst.s3d.renderer.onSystemChanged();
      if (this.sfx != null) {
        // setParam@8254
        this.sfx.setParam("Done", true);
        // release@8228
        this.sfx.release();
        if ($Game._inst.me.currentShip != null) {
        }
      }
      // stop@9242
      this.ship.ftlShield.stop();
      // applyOnDestroyed@9027
      this.ship.applyOnDestroyed(this.ship);
      this.ship.clientDisableMovementUpdate = false;
      if ($Main.PREFS.demo) {
        return;
      }
      if (null == null) {
      } else {
        // closure : <none>@28519
      }
      // getStates@4955
      while ($Game._inst.getStates(ent.$System, null.<none>).length > 0) {
        if ($Game._inst.getStates(ent.$System, null.<none>).length <= 0) {
          var s = null;
        }
        s = $Game._inst.getStates(ent.$System, null.<none>).array[0];
        0++;
        // initHud@5532
        s.initHud(null);
      }
      // closure : switchServer@4927
      // wait@10277
      $Game._inst.globalEvents.wait(0.2, $Game._inst.switchServer);
    }
  }

  function getDuration(): Float {
    return $Const.FTLAnimMinTravelDelay;
  }

  function getShieldDuration(): Float {
    return $Const.FTLAnimMinTravelDelay * this.ship.systems.ftoilAdjust;
  }

  function get_to(): ent.System {
    return this.ship.currentSystem;
  }

  function getCurrentPos(): h3d.VectorImpl {
    var progress = 0;
    progress = 1;
    progress = 1 - this.timer / $Const.FTLAnimMinTravelDelay;
    if (this.ship.cinematicSystem != null) {
    }
    if (this.ship.currentSystem == this.from) {
      if (!$Main.PREFS.demo) {
        this.ship.cinematicSystem = null;
        // syncWorld@4965
        $Game._inst.syncWorld();
        // get_isMine@9415
        if (this.get_isMine()) {
          if (this.discoverSystem) {
            // removeHud@5401
            this.ship.currentSystem.removeHud();
          }
        }
      }
    }
    if (this.outFx == null) {
      if (this.ship.cinematicSystem != null) {
      }
      if (this.ship.currentSystem == this.ship.currentSystem) {
      }
    }
    if (false) {
      // loadCache@11798
      // fromPrefabRes@21634
      // playFx@5432
      this.outFx = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Effect/FTL/FtlOut.fx", hrt.prefab.$Resource)), null, null);
      // shakeImpulse@14187
      $Game._inst.shake.shakeImpulse("FtlOut", $Const.FTLAnimMinTravelDelay * 0.05);
    }
    if (this.ship.cinematicSystem != null) {
    }
    if (this.ship.currentSystem == this.from) {
      // easingInOutQuad@22908
      this.tmpPos.x = this.fromPos.x + easingInOutQuad(progress, null, null, null) * this.toPO.x + this.ship.currentSystem.x - this.from.x - this.fromPos.x;
      this.tmpPos.y = this.fromPos.y + easingInOutQuad(progress, null, null, null) * this.toPO.y + this.ship.currentSystem.y - this.from.y - this.fromPos.y;
      this.tmpPos.z = this.fromPos.z + easingInOutQuad(progress, null, null, null) * this.toPO.z + this.ship.currentSystem.z - this.from.z - this.fromPos.z;
    } else {
      if (this.ship.cinematicSystem != null) {
      }
      if (this.ship.currentSystem == this.ship.currentSystem) {
        // easingInOutQuad@22908
        this.tmpPos.x = this.fromPos.x + this.from.x - this.ship.currentSystem.x + easingInOutQuad(progress, null, null, null) * this.toPO.x - this.fromPos.x + this.from.x - this.ship.currentSystem.x;
        this.tmpPos.y = this.fromPos.y + this.from.y - this.ship.currentSystem.y + easingInOutQuad(progress, null, null, null) * this.toPO.y - this.fromPos.y + this.from.y - this.ship.currentSystem.y;
        this.tmpPos.z = this.fromPos.z + this.from.z - this.ship.currentSystem.z + easingInOutQuad(progress, null, null, null) * this.toPO.z - this.fromPos.z + this.from.z - this.ship.currentSystem.z;
      }
    }
    return this.tmpPos;
  }

  function travel() {
    // get_isMine@9415
    if (this.get_isMine()) {
      // shakeImpulse@14187
      $Game._inst.shake.shakeImpulse("FtlIn", null);
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["loop"] = true;
      // playFx@5432
      this.travelFx = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Effect/FTL/FtlTravel.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    }
    var s = this.ship.model.size.y;
    s = this.ship.model.size.x;
    if (this.travelFx.scale != s / $Const.ShipFxSize) {
      this.travelFx.changed = true;
    }
    this.travelFx.scale = s / $Const.ShipFxSize;
    this.timer = $Const.FTLAnimMinTravelDelay;
  }

  function arrival() {
    this.timer = 0.5;
    this.ship.cinematicSystem = null;
  }
}

static function <none>(v: Float): Float {
  return v;
}

static function <none>(v: Float): Float {
  return v;
}

static function <none>(_: Function, _: st.State): Bool {
  return reg0(reg1);
}

