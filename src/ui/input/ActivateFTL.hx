// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$ActivateFTL extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    this.enteringFTL = false;
    this.allowControl = true;
    // __constructor__@20568
    __constructor__(this, skill);
    this.repeatable = true;
    // set_lockControl@13507
    // setTargetLock@8956
    $Game._inst.me.currentShip.setTargetLock(0);
    this.interactionDistance = 100000000000000000000000000000000000000000000000000;
  }
}

class ui.input.ActivateFTL extends ui.input.SkillInput {
  var system: ent.System;
  var pathwayPoint: ent.b.PathwayPoint;
  var ftlCountdown: Float;
  var enteringFTL: Bool;

  static function __constructor__(skill: ui.input.ActivateFTL, _: ui.SkillInfo) {
    this.enteringFTL = false;
    this.allowControl = true;
    // __constructor__@20568
    __constructor__(this, skill);
    this.repeatable = true;
    // set_lockControl@13507
    // setTargetLock@8956
    $Game._inst.me.currentShip.setTargetLock(0);
    this.interactionDistance = 100000000000000000000000000000000000000000000000000;
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // check@14
    var systemTarget = if (ent.$System.check(e)) {
      e;
    } else {
      null;
    };
    if (systemTarget != null) {
      // hasLineOfSight@9008
      if ($Game._inst.me.currentShip.hasLineOfSight(systemTarget, null)) {
        // canBeTargetedByFTL@5555
      }
      if (systemTarget.canBeTargetedByFTL($Game._inst.me)) {
      }
      return false;
    }
    // check@14
    var pwp = if (ent.b.$PathwayPoint.check(e)) {
      e;
    } else {
      null;
    };
    if (pwp != null) {
      // hasLineOfSight@9008
      return $Game._inst.me.currentShip.hasLineOfSight(pwp, null);
    }
    return true;
  }

  function setTarget(_: ent.Entity): Bool {
    // check@14
    var s = if (ent.$System.check(e)) {
      e;
    } else {
      null;
    };
    if (s != null) {
      this.system = s;
      return true;
    }
    // check@14
    var pwp = if (ent.b.$PathwayPoint.check(e)) {
      e;
    } else {
      null;
    };
    if (pwp != null) {
      // getTargetSystem@5609
      this.system = pwp.getTargetSystem();
      if (this.system != null) {
        this.pathwayPoint = pwp;
        return true;
      }
    }
    return false;
  }

  function doRemove() {
    var shipCtrl = $Game._inst.shipCtrl;
    // set_lockControl@13507
    if (this.sfx != null) {
      // setParam@8254
      this.sfx.setParam("Done", true);
      // release@8228
      this.sfx.release();
    }
  }

  function activate(): Bool {
    var ship = $Game._inst.me.currentShip;
    if (this.pathwayPoint != null) {
    }
    // checkPlayerTravelTo@11039
    var error = checkPlayerTravelTo(ship, this.system, false);
    if (this.system != null) {
    }
    if (error != null) {
      if (this.sfx != null) {
        // setParam@8254
        this.sfx.setParam("Done", true);
        // release@8228
        this.sfx.release();
      }
      return false;
    }
    // activate@20564
    this.ftlCountdown = 0;
    // startFtlCharge@9361
    ship.engines.startFtlCharge();
    // set_targetLocked@13484
    // lockMinZoom@13611
    $Game._inst.shipCtrl.cam.lockMinZoom(0.5);
    return true;
  }

  function deactivate() {
    // setFtlChargeProgress@14030
    $Game._inst.ui.huds.setFtlChargeProgress(null);
    // set_targetLocked@13484
    // stopFtlCharge@9362
    $Game._inst.me.currentShip.engines.stopFtlCharge();
    if (!this.enteringFTL) {
      // stop@9242
      $Game._inst.me.currentShip.ftlShield.stop();
      // unlockMinZoom@13612
      $Game._inst.shipCtrl.cam.unlockMinZoom();
    }
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if (this.targetLocked) {
      this.ftlCountdown = this.ftlCountdown + dt;
      if (this.skill.module != null) {
        // getAttribute@10723
      }
      var duration = if (null != null) {
        null;
      } else {
        0;
      };
      var shieldTime = $Const.FTLShieldStartTime;
      var ship = $Game._inst.me.currentShip;
      // isPlaying@9241
      if (!ship.ftlShield.isPlaying()) {
        // start@9240
        ship.ftlShield.start();
      }
      if (this.pathwayPoint != null) {
        // getTargetSystem@5609
      }
      if (null != null) {
      }
      this.system = this.system;
      if (this.system != null) {
        this.enteringFTL = true;
        ship.__host = null;
        // stop@9004
        ship.stop();
        ship.__host = ship.__host;
        this.allowControl = false;
        if ($Main.PREFS.demo) {
          // playFtlSequence@9199
          playFtlSequence(ship, this.system, new h3d.VectorImpl@664(ship.x, ship.y, ship.z), ship.hull, true, null);
          // playFtlChargeEnd@9360
          ship.engines.playFtlChargeEnd();
        } else {
          $Game._inst.lockCheckWorld = true;
          var pwp = if (this.pathwayPoint == null) {
            null;
          } else {
            {holder: this.pathwayPoint.holder, toHolder: this.pathwayPoint.toHolder};
          };
          // closure capture
          <construct0>().0 = ship;
          // closure capture
          <construct0>().1 = this;
          // closure : <none>@42405
          // playerTravelTo@9201
          playerTravelTo(ship, this.system, ship.systems.ftoilAdjust, pwp, (success: other, _: Bool) -> {
            if (reg1) {
              // playFtlChargeEnd@9360
              success.0.engines.playFtlChargeEnd();
            } else {
              $Game._inst.lockCheckWorld = false;
              success.1.allowControl = true;
              success.1.enteringFTL = false;
              // stop@9242
              $Game._inst.me.currentShip.ftlShield.stop();
            }
          });
        }
      }
      // cancel@13499
      this.cancel();
    } else {
      var chargeRatio = this.ftlCountdown / duration;
      // setFtlChargeProgress@9363
      ship.engines.setFtlChargeProgress(chargeRatio);
      var chargePercent = 100 * chargeRatio;
      // setFtlChargeProgress@14030
      $Game._inst.ui.huds.setFtlChargeProgress($Texts.tips_ftl_charging({percent: chargePercent}));
      // setParam@8254
      this.sfx.setParam("Value", chargeRatio);
      if (this.pathwayPoint != null) {
        var up = if (ship.planet == null) {
          new h3d.VectorImpl@664(0, 0, 1);
        } else {
          // math_sqrt@15808
          new h3d.VectorImpl@664(ship.x - ship.planet.x * 1 / math_sqrt(0), ship.y - ship.planet.y * 1 / math_sqrt(0), ship.z - ship.planet.z * 1 / math_sqrt(0));
        };
      } else {
        // math_sqrt@15808
      }
      var to = {qw: new h3d.Quat@656(new h3d.VectorImpl@664(this.pathwayPoint.x - ship.x * 1 / math_sqrt(0), this.pathwayPoint.y - ship.y * 1 / math_sqrt(0), this.pathwayPoint.z - ship.z * 1 / math_sqrt(0)), up).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(this.pathwayPoint.x - ship.x * 1 / math_sqrt(0), this.pathwayPoint.y - ship.y * 1 / math_sqrt(0), this.pathwayPoint.z - ship.z * 1 / math_sqrt(0)), up).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(this.pathwayPoint.x - ship.x * 1 / math_sqrt(0), this.pathwayPoint.y - ship.y * 1 / math_sqrt(0), this.pathwayPoint.z - ship.z * 1 / math_sqrt(0)), up).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(this.pathwayPoint.x - ship.x * 1 / math_sqrt(0), this.pathwayPoint.y - ship.y * 1 / math_sqrt(0), this.pathwayPoint.z - ship.z * 1 / math_sqrt(0)), up).z, x: this.pathwayPoint.x, y: this.pathwayPoint.y, z: this.pathwayPoint.z};
      if (ship.cinematicSystem != null) {
      }
      // math_sqrt@15808
      var dir = new h3d.VectorImpl@664(this.system.x - ship.currentSystem.x + ship.x * 1 / math_sqrt(0), this.system.y - ship.currentSystem.y + ship.y * 1 / math_sqrt(0), this.system.z - ship.currentSystem.z + ship.z * 1 / math_sqrt(0));
      to = {qw: new h3d.Quat@656(dir, null).w, qx: new h3d.Quat@656(dir, null).x, qy: new h3d.Quat@656(dir, null).y, qz: new h3d.Quat@656(dir, null).z, x: this.system.x, y: this.system.y, z: this.system.z};
      var q = new h3d.Quat@656(null, null, null, null);
      q = new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * to.qy * to.qy + to.qz * to.qz, 2 * to.qx * to.qy + to.qz * to.qw, 2 * to.qx * to.qz - to.qy * to.qw), null);
      var rotQ = new h3d.Quat@656(null, null, null, null);
      rotQ = new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ));
      rotQ.x = rotQ.x * 1 - 2 * dt + q.x * -2 * dt;
      rotQ.y = rotQ.y * 1 - 2 * dt + q.y * -2 * dt;
      rotQ.z = rotQ.z * 1 - 2 * dt + q.z * -2 * dt;
      rotQ.w = rotQ.w * 1 - 2 * dt + q.w * -2 * dt;
      // normalize@4350
      rotQ.normalize();
      var dir.x = 1 - 2 * rotQ.y * rotQ.y + rotQ.z * rotQ.z;
      var dir.y = 2 * rotQ.x * rotQ.y + rotQ.z * rotQ.w;
      var dir.z = 2 * rotQ.x * rotQ.z - rotQ.y * rotQ.w;
      // isNearlyZero@17607
      if (isNearlyZero(dir.x - ship.rotateX, 0.0001)) {
        // isNearlyZero@17607
        if (isNearlyZero(dir.y - ship.rotateY, reg92)) {
          // isNearlyZero@17607
          if (isNearlyZero(dir.z - ship.rotateZ, reg93)) {
            // isNearlyZero@17607
            if (isNearlyZero(2 * to.qx * to.qz + to.qy * to.qw - ship.rotateUpX, reg94)) {
              // isNearlyZero@17607
              if (isNearlyZero(2 * to.qy * to.qz - to.qx * to.qw - ship.rotateUpY, reg95)) {
                // isNearlyZero@17607
                if (isNearlyZero(1 - 2 * to.qx * to.qx + to.qy * to.qy - ship.rotateUpZ, reg96)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(0 - ship.tiltX, reg97)) {
                    // isNearlyZero@17607
                  }
                }
              }
            }
          }
        }
      }
      if (!isNearlyZero(0 - ship.tiltY, reg98)) {
        // _orientTo@8810
        _orientTo(ship, ship.locationId, dir.x, dir.y, dir.z, 2 * to.qx * to.qz + to.qy * to.qw, 2 * to.qy * to.qz - to.qx * to.qw, 1 - 2 * to.qx * to.qx + to.qy * to.qy, 0, 0);
      }
      rotQ.x = -rotQ.x;
      rotQ.y = -rotQ.y;
      rotQ.z = -rotQ.z;
      // multiply@4352
      rotQ.multiply(rotQ, q);
      // toEuler@4353
      $Game._inst.shipCtrl.cam.lateRotX = rotQ.toEuler().z;
      $Game._inst.shipCtrl.cam.rotX = rotQ.toEuler().z;
      // toEuler@4353
      $Game._inst.shipCtrl.cam.lateRotZ = rotQ.toEuler().y;
      $Game._inst.shipCtrl.cam.rotZ = rotQ.toEuler().y;
    }
  }
}

static function <none>(success: other, _: Bool) {
  if (reg1) {
    // playFtlChargeEnd@9360
    success.0.engines.playFtlChargeEnd();
  } else {
    $Game._inst.lockCheckWorld = false;
    success.1.allowControl = true;
    success.1.enteringFTL = false;
    // stop@9242
    $Game._inst.me.currentShip.ftlShield.stop();
  }
}

