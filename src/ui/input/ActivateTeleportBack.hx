// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$ActivateTeleportBack extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    this.allowControl = true;
    // __constructor__@20568
    __constructor__(this, skill);
    this.repeatable = true;
    // set_lockControl@13507
    // setTargetLock@8956
    $Game._inst.me.currentShip.setTargetLock(0);
  }

  dynamic function getTargetDisplayName(): <none> {
    // check@14
    var bb = if (ent.b.$BaseBuilding.check(target)) {
      target;
    } else {
      null;
    };
    if (bb != null) {
      // check@14
      if (ent.$SpaceBase.check(bb.parentState)) {
      }
      // getName@17154
      return null.getName();
    }
    return target.<field86>();
  }
}

class ui.input.ActivateTeleportBack extends ui.input.SkillInput {
  var countdown: Float;

  static function __constructor__(skill: ui.input.ActivateTeleportBack, _: ui.SkillInfo) {
    this.allowControl = true;
    // __constructor__@20568
    __constructor__(this, skill);
    this.repeatable = true;
    // set_lockControl@13507
    // setTargetLock@8956
    $Game._inst.me.currentShip.setTargetLock(0);
  }

  static function getTargetDisplayName(target: ent.Building): <none> {
    // check@14
    var bb = if (ent.b.$BaseBuilding.check(target)) {
      target;
    } else {
      null;
    };
    if (bb != null) {
      // check@14
      if (ent.$SpaceBase.check(bb.parentState)) {
      }
      // getName@17154
      return null.getName();
    }
    return target.<field86>();
  }

  function isOverEnabled(_: ent.Entity): Bool {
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

  function checkCanUse(): other {
    var loc = $Game._inst.me.currentShip.teleportBackLocation;
    if (loc == null) {
      return InvalidAction("TeleportBack", "NoReturnSpot", null);
    }
    // check@14
    var bb = if (ent.b.$BaseBuilding.check(loc)) {
      loc;
    } else {
      null;
    };
    if (bb != null) {
      // check@14
      if (ent.$SpaceBase.check(bb.parentState)) {
      }
      if (null != null) {
        // check@14
        if (ent.$SpaceBase.check(bb.parentState)) {
        }
        if (null != null) {
        }
      }
      if (null != null) {
      }
      if (null) {
      }
    }
    if (true) {
      return InvalidAction("TeleportBack", "DestinationAbandoned", null);
    }
    // check@14
    if (ent.$SpaceBase.check(bb.parentState)) {
    }
    // contains@73
    if (!null.buildings.array.contains(bb)) {
      return InvalidAction("TeleportBack", "DestinationDismantled", null);
    }
    // check@14
    if (ent.b.$Station.check(loc)) {
    }
    if (null == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // checkCanUse@20563
    return this.checkCanUse();
  }

  function activate(): Bool {
    this.countdown = 0;
    // getTargetDisplayName@27029
    // setTeleportInfo@14031
    $Game._inst.ui.huds.setTeleportInfo($Texts.tips_teleporting_to({location: getTargetDisplayName($Game._inst.me.currentShip.teleportBackLocation)}));
    // activate@20564
    return this.activate();
  }

  function deactivate() {
    // setTeleportInfo@14031
    $Game._inst.ui.huds.setTeleportInfo(null);
    // setInteractProgress@14025
    $Game._inst.ui.huds.setInteractProgress(0);
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    this.countdown = this.countdown + dt;
    if (this.skill.module != null) {
      // getAttribute@10723
    }
    var duration = if (null != null) {
      null;
    } else {
      0;
    };
    var ship = $Game._inst.me.currentShip;
    var chargeRatio = this.countdown / duration;
    // setInteractProgress@14025
    $Game._inst.ui.huds.setInteractProgress(chargeRatio);
    if (this.sfx != null) {
      // setParam@8254
      this.sfx.setParam("Value", chargeRatio);
    }
    ship.__host = null;
    // stop@9004
    ship.stop();
    ship.__host = ship.__host;
    this.allowControl = false;
    // closure : <none>@27038
    // teleportBack@9200
    ship.teleportBack(this.<none>);
    // cancel@13499
    this.cancel();
  }
}

static function <none>(success: ui.input.ActivateTeleportBack, _: Bool) {
  success.allowControl = true;
  if (reg1) {
    // refreshPersistentCooldowns@13869
    $Game._inst.ui.skillBar.refreshPersistentCooldowns();
  }
}

