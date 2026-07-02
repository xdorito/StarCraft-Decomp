// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.ship.ShipController extends ui.input.MouseCapturedController {
  var ship: ent.Ship;
  var ui: ui.input.ship.ShipUI;
  var cam: ui.input.ship.ShipCamera;
  var pitch: Float;
  var roll: Float;
  var autoExitShip: other;
  var tiltX: Float;
  var tiltY: Float;
  var targetX: Float;
  var targetY: Float;
  var lateTargetX: Float;
  var lateTargetY: Float;
  var targetUp: h3d.VectorImpl;
  var strafeDir: h3d.VectorImpl;
  var dragRotate: Bool;
  var physicBody: other;
  var maxSpeed: Float;
  var progressiveMaxSpeed: Bool;
  var holdGear: Bool;
  var holdBoost: Bool;
  var takeOffTime: Float;
  var takeOffPad: Bool;
  var holdBoostTime: Float;
  var autoBoost: Bool;
  var targetMovementAmount: Float;
  var highPitchRatio: Float;
  var deadZoneRatio: Float;
  var controlAltitudeScale: Float;
  var strafeAltitudeScale: Float;
  var smoothVerticalStrafe: Float;
  var landAlertActive: Bool;
  var wasDestroyed: Bool;
  var dust: gfx.DustWeather;
  var forceBraking: Bool;
  var prevFTLTarget: ent.SpaceObject;
  var lockExit: Bool;
  var orientX: Float;
  var orientY: Float;
  var overrideIndoor: other;
  var lockControl: Bool;
  var lockAutopilot: ui.input.ship.LockAutopilot;
  var curves: haxe.ds.StringMap;
  var prevPos: h3d.VectorImpl;
  static var updateThrust__gear_31172: shiro.debug.GenWatchObj;
  static var checkLand__hits_length_26627: shiro.debug.GenWatchObj;
  static var checkLand__min_26866: shiro.debug.GenWatchObj;
  static var checkLand__max_26914: shiro.debug.GenWatchObj;
  static var checkLand__diff_27132: shiro.debug.GenWatchObj;
  static var NUM_POINTS: Int;

  static function __constructor__(_: ui.input.ship.ShipController) {
    this.curves = new haxe.ds.StringMap@137();
    this.lockControl = false;
    this.overrideIndoor = null;
    this.lockExit = false;
    this.forceBraking = false;
    this.landAlertActive = false;
    this.autoBoost = false;
    this.holdBoostTime = 0;
    this.takeOffPad = false;
    this.takeOffTime = 0;
    this.holdBoost = false;
    this.holdGear = false;
    this.maxSpeed = -1;
    this.targetUp = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@13221
    __constructor__(this);
    // set_currentInput@13170
    this.defaultInput = this.set_currentInput(new ui.input.ShipInput@38412());
    this.dust = new gfx.DustWeather@2298();
    // init@13559
    this.dust.init();
    this.ui = new ui.input.ship.ShipUI@2290(this);
    this.cam = new ui.input.ship.ShipCamera@2295(this);
    this.lockAutopilot = new ui.input.ship.LockAutopilot@2321(this.ship);
  }

  function set_lockControl(_: Bool): Bool {
    if (!b) {
      if (!this.activeDown) {
        // cancelOngoing@13518
        this.cancelOngoing();
      }
    }
    this.lockControl = b;
    return b;
  }

  function exit(_: h3d.VectorImpl) {
    this.autoExitShip = {pos: pos};
  }

  function showIndoor(): Bool {
    if (this.ship == null) {
      return true;
    }
    if (this.overrideIndoor != null) {
      return this.overrideIndoor;
    }
    switch (this.ship.status.constructorIndex) {
      default:
        return false;
        return false;
        return true;
    }
  }

  function setCurrent() {
    this.ship = this.game.me.currentShip;
    this.ship.autoThrust = false;
    // set_ship@13599
    this.ui.ship = this.cam.set_ship(this.ship);
    // set_ship@13565
    this.lockAutopilot.unit = this.ship;
    this.targetUp = new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ);
    // setCurrent@13215
    this.setCurrent();
    // setType@5337
    this.game.physics.setType(Ship(this.ship));
    if (this.physicBody != null) {
      // disposeDynamic@5341
      this.game.physics.disposeDynamic(this.physicBody);
    }
    var halfExtent = if (this.ship.model != null) {
      new shiro.physics.math.Vec3Impl@1637(this.ship.model.size.x * 0.5, this.ship.model.size.y * 0.5, this.ship.model.size.z * 0.5);
    } else {
      // getBounds@8900
      var bounds = this.ship.getBounds(null);
      new shiro.physics.math.Vec3Impl@1637(bounds.xMax - bounds.xMin * 0.5, bounds.yMax - bounds.yMin * 0.5, bounds.zMax - bounds.zMin * 0.5);
    };
    var shape = new shiro.physics.collision.shapes.BoxShape@4879(halfExtent);
    // createDynamic@5338
    this.physicBody = this.game.physics.createDynamic(shape, null, null);
    // showCrosshair@14029
    this.game.ui.huds.showCrosshair(false);
    this.tiltX = 0;
    this.tiltY = 0;
  }

  function onCdbReload() {
    // onCdbReload@13180
    this.onCdbReload();
    this.curves = new haxe.ds.StringMap@137();
  }

  function get_hasAutopilot(): Bool {
    if (this.lockAutopilot != null) {
      if (this.lockAutopilot.unit != null) {
        if (this.lockAutopilot.unit != null) {
        }
        if (null != null) {
        }
      }
      return false;
    }
    return null;
  }

  function evalCurve(t: <none>, _: Float): Float {
    t = 0;
    t = 1;
    // get@532
    var c = this.curves.get(kind);
    if (c == null) {
      // resolveValue@500
      if (resolveValue(kind) == null) {
        // thrown@23
        throw thrown("assert")
      }
      if (resolveValue(kind).constructorIndex == 5) {
        c = resolveValue(kind).0;
        // bake@17869
        c = bake(c, 128).points;
      } else {
        // thrown@23
        throw thrown("assert")
      }
      // set@533
      this.curves.set(kind, c);
    }
    var i = t * 128;
    var n = i + 1;
    if (128 <= n) {
      if (c.length <= 127) {
      }
      return c.bytes[127 << 3];
    }
    if (c.length <= i) {
    }
    if (c.length <= n) {
    }
    return c.bytes[i << 3] + t - i / 128 * c.bytes[n << 3] - c.bytes[i << 3];
  }

  function resetTarget() {
    this.targetMovementAmount = 0;
    this.lateTargetY = 0;
    this.lateTargetX = 0;
    this.targetY = 0;
    this.targetX = 0;
  }

  function resetCam() {
    // reset@13618
    this.cam.reset();
    this.lateTargetY = 0;
    this.lateTargetX = 0;
    this.targetY = 0;
    this.targetX = 0;
    this.tiltY = 0;
    this.tiltX = 0;
  }

  function stop() {
    if (this.game.me.currentShip != null) {
      this.forceBraking = true;
    }
    this.holdBoost = false;
    this.autoBoost = false;
    // cancelOngoing@13518
    this.cancelOngoing();
  }

  function release() {
    // release@13182
    this.release();
    // cancelOngoing@13518
    this.cancelOngoing();
    // setTargetPos@14026
    this.game.ui.huds.setTargetPos(0, 0);
    // clearAlerts@13738
    this.game.ui.clearAlerts();
    // clearWarnings@13741
    this.game.ui.clearWarnings();
    // onShipReleased@13566
    this.dust.onShipReleased();
  }

  function cancelOngoing() {
    this.dragRotate = false;
  }

  function setInput(_: ui.input.Input) {
    // setInput@13203
    this.setInput(i);
    if (this.currentInput.cameraMode == [unknown enum variant]) {
      // setConstraint@13609
      this.cam.setConstraint();
    }
  }

  function moveOrient(dy: Float, _: Float) {
    // math_sqrt@15808
    var d = math_sqrt(dx * dx + dy * dy + 0 * 0);
    this.targetMovementAmount = this.targetMovementAmount + d;
    this.targetX = this.targetX + dx;
    this.targetY = this.targetY + dy;
    // math_sqrt@15808
    var m = math_sqrt(this.targetX * this.targetX + this.targetY * this.targetY + 0 * 0);
    var max = $Const.ShipControlTargetHudMaxDist;
    var r = max / m;
    this.targetX = this.targetX * r;
    this.targetY = this.targetY * r;
  }

  function onRelEvent(_: hxd.Event) {
    // onRelEvent@13185
    this.onRelEvent(e);
    if (e.kind.constructorIndex == 2) {
      if ($Main.PREFS.invertYShip) {
        e.relY = e.relY * -1;
      }
      if (this.ship.status == [unknown enum variant]) {
        if (!this.dragRotate) {
          this.orientX = this.orientX + e.relX;
          this.orientY = this.orientY + e.relY;
        }
      }
      if (this.dragRotate) {
        var dx = e.relX;
        var dy = e.relY;
        if (this.rightPush != null) {
          // math_sqrt@15808
          this.rightPush.moved = this.rightPush.moved + math_sqrt(dx * dx + dy * dy + 0 * 0);
        }
        // rotate@13610
        this.cam.rotate(dx, dy);
        if (this.currentInput.cameraMode == [unknown enum variant]) {
          // setConstraint@13609
          this.cam.setConstraint();
        }
      }
    }
  }

  function onEvent(_: hxd.Event): Bool {
    if (e.kind.constructorIndex == 0) {
      if (e.button == 0) {
        if (this.wasDestroyed) {
          return false;
        }
      }
    }
    // onEvent@13216
    if (!this.onEvent(e)) {
      return false;
    }
    switch (e.kind.constructorIndex) {
      case 0:
        if (e.button == 1) {
          if (this.currentInput.cameraMode != [unknown enum variant]) {
            this.dragRotate = true;
            // isDocked@9048
            if (this.ship.isDocked(null)) {
              this.autoReleaseMouse = false;
            }
            // captureMouse@13183
            this.captureMouse(true);
          }
        }
      case 1:
        if (e.button == 1) {
          this.autoReleaseMouse = true;
        }
      case 2:
        if (!this.currentInput.allowControl) {
        }
        if (this.lockControl) {
          // resetTarget@13514
          this.resetTarget();
        }
      case 5:
        // isOfType@387
        if (!isOfType(this.currentOverEntity, ent.$System)) {
          // isOfType@387
          if (!isOfType(this.currentOverEntity, ent.b.$PathwayPoint)) {
            // isMouseCaptured@13184
            if (this.isMouseCaptured()) {
              // applyZoom@13613
              this.cam.applyZoom(e.wheelDelta);
            }
          }
        }
    }
    return true;
  }

  function onShipEvent(_: other) {
    switch (e.constructorIndex) {
      case 0:
        // showTargetWindow@13620
        this.ui.showTargetWindow(this.ship._targetLock);
        // onLock@13550
        this.lockAutopilot.onLock();
      case 1:
        // removeTargetWindow@13621
        this.ui.removeTargetWindow();
      case 2:
        if (this.ship.combat != null) {
          if (this.ship.combat != null) {
          }
          // getNearestTarget@10994
          var next = null.getNearestTarget(this.ship);
          if (next != null) {
            if (next != null) {
            }
            // setTargetLock@8956
            this.ship.setTargetLock(null);
          }
        }
      case 3:
        var combat = e.0;
        this.progressiveMaxSpeed = false;
        // isOfType@387
        if (!isOfType(this.currentInput, ui.input.$Engage)) {
          // setInput@13519
          this.setInput(new ui.input.Engage@38307());
        }
      case 4:
        // isOfType@387
        if (isOfType(this.currentInput, ui.input.$Engage)) {
          // setInput@13519
          this.setInput(null);
        }
        this.progressiveMaxSpeed = true;
        if (null == null) {
        } else {
          // closure : <none>@23339
        }
        // getWindow@13701
        if (this.game.ui.getWindow(ui.win.ship.$FlightRadar, null.<none>) != null) {
          if (this.game.ui.getWindow(ui.win.ship.$FlightRadar, null.<none>) != null) {
            if (this.game.ui.getWindow(ui.win.ship.$FlightRadar, null.<none>).parent != null) {
              this.game.ui.getWindow(ui.win.ship.$FlightRadar, null.<none>).parent.visible(this.game.ui.getWindow(ui.win.ship.$FlightRadar, null.<none>));
            }
          }
        }
      case 5:
        // showHostileApproachWarning@13622
        this.ui.showHostileApproachWarning();
        if (null == null) {
        } else {
          // closure : <none>@23339
        }
        // getWindow@13701
        var win = this.game.ui.getWindow(ui.win.ship.$FlightRadar, null.<none>);
        if (win == null) {
          win = new ui.win.ship.FlightRadar@15045();
        }
        // closure : <none>@42635
        // getUnitsToPing@23295
        var units = win.getUnitsToPing(null, this.<none>);
        // pingUnits@23296
        win.pingUnits(units, true);
    }
  }

  function getInputKeys(): other {
    // isDown@4951
    if (this.game.isDown("Booster")) {
      // isDown@4951
    }
    var boostD = if (!this.game.isDown("Descend")) {
      true;
    } else {
      false;
    };
    // isPressed@4950
    if (this.game.isPressed("Booster", null)) {
      // isDown@4951
    }
    var boostP = if (!this.game.isDown("Descend")) {
      true;
    } else {
      false;
    };
    // isPressed@4950
    var ascendP = this.game.isPressed("Ascend", null);
    // getFocus@3074
    if (this.game.sevents.getFocus() != null) {
      ascendP = false;
      boostP = ascendP;
      boostD = boostP;
    }
    var thrustDiff = -this.ship.maxThrust - this.ship.thrust;
    thrustDiff = this.ship.maxThrust - this.ship.thrust;
    // isPressed@4950
    if (!this.game.isPressed("MaxThrustDown", null)) {
      // isDown@4951
      if (this.game.isDown("MaxThrustDown")) {
      }
    }
    if (0.03 <= thrustDiff) {
    }
    // isPressed@4950
    if (!this.game.isPressed("MaxThrustUp", null)) {
      // isDown@4951
      if (this.game.isDown("MaxThrustUp")) {
      }
    }
    if (0.03 <= thrustDiff) {
    }
    return {ascendPressed: ascendP, boostDown: boostD, boostPressed: boostP, maxThrustDown: true, maxThrustUp: true};
  }

  function startTakeOff(_: Bool) {
    this.takeOffPad = pad;
    if (pad) {
    }
    this.takeOffTime = -$Const.TakeOffDelay;
  }

  function updateKeys(_: Float) {
    this.ship.speedGear = 0;
    this.strafeDir = new h3d.VectorImpl@664(0, 0, 0);
    // getInputDirection@13220
    var dir = reg2.getInputDirection();
    // getInputKeys@13524
    var keys = reg2.getInputKeys();
    if (this.currentInput.cancelOnMove) {
      if (!this.currentInput.allowControl) {
        if (dir.dx != 0) {
          // cancel@13499
          this.currentInput.cancel();
        }
      }
    }
    if (!keys.maxThrustDown) {
    }
    if (keys.maxThrustUp) {
      if (keys.maxThrustDown) {
      }
      // setMaxThrust@9185
      this.ship.setMaxThrust(this.ship.maxThrust + $Const.ShipAddMaxThrustAmount * 1);
    }
    if (this.currentInput.allowControl) {
      if (this.ship.status == [unknown enum variant]) {
        if (this.holdGear) {
          // get_hasAutopilot@13512
        }
        if (reg2.get_hasAutopilot()) {
          this.ship.speedGear = dir.dx;
        }
        if (0 > this.ship.speedGear) {
        }
        this.ship.braking = false;
        if (this.ship.speedGear <= 0) {
          if (!this.ship.braking) {
          }
        }
        var strafeX = if (!this.holdGear) {
          dir.dx;
        } else {
          0;
        };
        this.strafeDir = new h3d.VectorImpl@664(strafeX, dir.dy, dir.dz);
        if (keys.ascendPressed) {
          this.ship.braking = true;
        }
        if (this.ship.braking) {
          this.autoBoost = false;
        }
        if (!this.holdBoost) {
        }
        if (this.autoBoost) {
          this.holdBoost = false;
          this.autoBoost = false;
          // warnSkill@13740
        } else {
          if (this.ship.systems.ship.stats.powerStorage == 0) {
          }
          // closure : <none>@42636
          // warnSkill@13740
        }
        if (!keys.boostDown) {
          this.holdBoost = false;
        }
        if (keys.boostPressed) {
          // canStartBoost@13527
          if (!reg2.canStartBoost()) {
            // warnSkill@13740
          } else {
            // isActive@13217
            if (reg2.isActive()) {
              if (!this.holdBoost) {
                if (this.autoBoost) {
                  this.autoBoost = false;
                  this.holdBoostTime = 1;
                }
              }
              this.holdBoost = true;
              while (this.ship.externalTools.length > 0) {
                if (this.ship.externalTools.length <= 0) {
                  var t = null;
                }
                t = this.ship.externalTools.array[0];
                0++;
                // check@14
                if (ent.ux.tool.$Thruster.check(t)) {
                }
                if (null != null) {
                  // playBoostFx@28441
                  null.playBoostFx();
                }
              }
            }
          }
        }
        // canBoost@9014
        if (this.ship.canBoost()) {
          // isOverweight@9074
        }
        var canBoost = if (!this.ship.isOverweight()) {
          true;
        } else {
          false;
        };
        if (!this.autoBoost) {
          if (canBoost) {
            // hasTag@9015
            if (this.ship.hasTag("AutoBoost")) {
              if (!this.holdBoost) {
                this.autoBoost = true;
              }
            }
          }
        }
        if (this.holdBoost) {
          reg2.holdBoostTime = reg2.holdBoostTime + dt;
        } else {
          this.holdBoostTime = 0;
        }
        if (!this.holdBoost) {
        }
        if (this.autoBoost) {
          if (canBoost) {
            this.ship.speedGear = 1;
          }
          this.ship.boosting = this.ship.boost;
        } else {
          this.ship.boosting = 0;
        }
      }
    }
    if (this.forceBraking) {
      this.forceBraking = false;
      this.ship.braking = true;
    }
    // get_hasAutopilot@13512
    if (reg2.get_hasAutopilot()) {
      this.ship.speedGear = dir.dx;
      if (0 > this.ship.speedGear) {
      }
      this.ship.braking = false;
      this.ship.boosting = 0;
      this.autoBoost = false;
      this.strafeDir.x = this.strafeDir.x * 0.4;
      this.strafeDir.y = this.strafeDir.y * 0.4;
      this.strafeDir.z = this.strafeDir.z * 0.4;
    }
    var strafeCoef = 1 + this.ship.stats.maneuvrability - 1 * 0.5;
    this.strafeDir.x = this.strafeDir.x * strafeCoef;
    this.strafeDir.y = this.strafeDir.y * strafeCoef;
    if (this.takeOffTime != 0) {
      reg2.takeOffTime = reg2.takeOffTime + dt;
      this.takeOffTime = $Const.TakeOffDuration;
    } else {
      // easingInOutQuad@22908
      if (this.takeOffPad) {
      }
      this.strafeDir.z = this.strafeDir.z + easingInOutQuad(this.takeOffTime / $Const.TakeOffDuration, null, null, null) * $Const.TakeOffPower;
      reg2.takeOffTime = reg2.takeOffTime - dt;
      this.takeOffTime = 0;
    }
    if (this.holdGear) {
      if (dir.dx == 0) {
        this.holdGear = false;
      }
    }
    // check@14
    var targetSystemFTL = if (ent.$System.check(this.currentOverEntity)) {
      this.currentOverEntity;
    } else {
      null;
    };
    // check@14
    var targetPathwayFTL = if (ent.b.$PathwayPoint.check(this.currentOverEntity)) {
      this.currentOverEntity;
    } else {
      null;
    };
    var targetFTL = if (targetSystemFTL != null) {
      targetSystemFTL;
    } else {
      targetPathwayFTL;
    };
    if (targetFTL != null) {
      var cur = this.ship.systems.ftoilAdjust;
      if (targetFTL != this.prevFTLTarget) {
        this.prevFTLTarget = targetFTL;
        cur = 1;
      }
      // isPressed@15801
      if (isPressed(5)) {
        cur = cur + 0.000000001;
        // math_ceil@621
        cur = math_ceil(cur * 10) / 10;
      }
      // isPressed@15801
      if (isPressed(6)) {
        cur = cur - 0.000000001;
        // math_floor@619
        cur = math_floor(cur * 10) / 10;
      }
      cur = 0;
      cur = 1.5;
      if (this.ship.cinematicSystem != null) {
      }
      if (targetFTL != null) {
      } else {
        // getTargetSystem@5609
      }
      // getTravelCost@9101
      var cost = this.ship.getTravelCost(this.ship.currentSystem, targetFTL.getTargetSystem());
      if (cost > 0) {
        var avail = this.ship.systems.ftoil - 0.9999 / cost;
        avail = 0;
        cur = avail;
      }
      this.ship.systems.__host = null;
      // set_ftoilAdjust@10659
      this.ship.systems.__host = this.ship.systems.__host;
    }
  }

  function canStartBoost(): Bool {
    var sys = this.ship.systems;
    return false;
  }

  function getTargetScreenPosition(): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(this.game.s2d.width * 0.5 + this.targetX, this.game.s2d.height * 0.5 + this.targetY);
  }

  function inSnapZone(): Bool {
    // math_sqrt@15808
    return false;
  }

  function updateTargetHud(_: Float) {
    // math_pow@620
    this.targetMovementAmount = this.targetMovementAmount * math_pow(0.8, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    var scale = math_pow(1 - $Const.ShipControlTargetRecalDrag, dt * hxd.$Timer.wantedFPS);
    this.targetX = this.targetX * scale;
    this.targetY = this.targetY * scale;
    if (this.currentOverEntity != null) {
      var int = this.currentOverEntity.<field46>();
      if (int != null) {
        if (int.snap) {
          // getAbsPos@3919
          var pos.x = 0;
          var pos.y = 0;
          var pos.z = 0;
          pos.x = this.currentOverEntity.obj.getAbsPos()._41;
          pos.y = this.currentOverEntity.obj.getAbsPos()._42;
          pos.z = this.currentOverEntity.obj.getAbsPos()._43;
          // project@4135
          var screenPos = project(this.game.s3d.camera, pos.x, pos.y, pos.z, this.game.s2d.width, this.game.s2d.height, null, null);
          screenPos.x = screenPos.x - this.game.s2d.width * 0.5;
          screenPos.y = screenPos.y - this.game.s2d.height * 0.5;
          // math_pow@620
          var tlag = 1 - math_pow($Const.ShipControlTargetSnapAmount, dt * hxd.$Timer.wantedFPS);
          this.targetX = this.targetX + tlag * screenPos.x - this.targetX;
          this.targetY = this.targetY + tlag * screenPos.y - this.targetY;
        }
      }
    }
    // math_pow@620
    tlag = 1 - math_pow($Const.ShipControlTargetHudLag, dt * hxd.$Timer.wantedFPS);
    this.lateTargetX = this.lateTargetX + tlag * this.targetX - this.lateTargetX;
    this.lateTargetY = this.lateTargetY + tlag * this.targetY - this.lateTargetY;
    // setTargetPos@14026
    this.game.ui.huds.setTargetPos(0, 0);
  }

  function refreshAngles() {
    // getLocalUp@5499
    var up = this.ship.getLocalUp();
    // math_atan2@16707
    this.pitch = math_atan2(this.ship.rotateUpY * up.z - this.ship.rotateUpZ * up.y * this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY + this.ship.rotateUpZ * up.x - this.ship.rotateUpX * up.z * this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ + this.ship.rotateUpX * up.y - this.ship.rotateUpY * up.x * this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX, up.x * this.ship.rotateUpX + up.y * this.ship.rotateUpY + up.z * this.ship.rotateUpZ);
    // math_atan2@16707
    this.roll = math_atan2(this.ship.rotateUpY * up.z - this.ship.rotateUpZ * up.y * this.ship.rotateX + this.ship.rotateUpZ * up.x - this.ship.rotateUpX * up.z * this.ship.rotateY + this.ship.rotateUpX * up.y - this.ship.rotateUpY * up.x * this.ship.rotateZ, up.x * this.ship.rotateUpX + up.y * this.ship.rotateUpY + up.z * this.ship.rotateUpZ);
  }

  function drawDebugVectors() {
    // isEnabled@22117
    if (isEnabled(5)) {
      var baseSize = 10;
      // For@22501
      // Blue@22492
      // draw@28390
      draw("rot", Vector(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), new h3d.VectorImpl@664(this.ship.rotateX * baseSize, this.ship.rotateY * baseSize, this.ship.rotateZ * baseSize), null), For(5).Blue());
      // For@22501
      // Green@22491
      // draw@28390
      draw("shipUp", Vector(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), new h3d.VectorImpl@664(this.ship.rotateUpX * baseSize, this.ship.rotateUpY * baseSize, this.ship.rotateUpZ * baseSize), null), For(5).Green());
      // getLocalUp@5499
      // For@22501
      // Yellow@22494
      // draw@28390
      draw("localUp", Vector(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), new h3d.VectorImpl@664(this.ship.getLocalUp().x * baseSize, this.ship.getLocalUp().y * baseSize, this.ship.getLocalUp().z * baseSize), null), For(5).Yellow());
      // For@22501
      // Pink@22496
      // draw@28390
      draw("targetUp", Vector(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), new h3d.VectorImpl@664(this.targetUp.x * baseSize, this.targetUp.y * baseSize, this.targetUp.z * baseSize), null), For(5).Pink());
      // For@22501
      // Red@22490
      // draw@28390
      draw("right", Vector(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), new h3d.VectorImpl@664(this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * baseSize, this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * baseSize, this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * baseSize), null), For(5).Red());
      // For@22501
      // WithColor@22489
      // draw@28390
      draw("horizon", Vector(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), new h3d.VectorImpl@664(this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * this.ship.validModel().z - this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * this.ship.validModel().y * baseSize, this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * this.ship.validModel().x - this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * this.ship.validModel().z * baseSize, this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * this.ship.validModel().y - this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * this.ship.validModel().x * baseSize), null), For(5).WithColor(16744448));
    }
    // isEnabled@22117
    if (isEnabled(4)) {
      // getDropPosition@6949
      var dropPosition = this.game.me.getDropPosition();
      // getLocalUp@5499
      // For@22501
      // draw@28390
      draw("drop_radius", CircleUp(dropPosition, this.ship.getLocalUp(), $Const.CapsuleReuseRadius), For(4));
      // For@22501
      // Purple@22497
      // draw@28390
      draw("drop_center", Sphere(dropPosition, 2, null), For(4).Purple());
    }
  }

  function deadZoneDistance(): Float {
    // math_sqrt@15808
    return math_sqrt(this.targetX * this.targetX + this.targetY * this.targetY + 0 * 0) / $Const.ShipControlTargetDeadZone;
  }

  function updateShip(_: Float) {
    var rotQ = new h3d.Quat@656(null, null, null, null);
    rotQ = new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ));
    var dYaw = 0;
    var dPitch = 0;
    // toMatrix@4363
    // update@13551
    this.lockAutopilot.update(rotQ.toMatrix(null), dt);
    var distSq = this.lateTargetX * this.lateTargetX + this.lateTargetY * this.lateTargetY + 0 * 0;
    var deadZone = $Const.ShipControlTargetDeadZone;
    var targetAltitudeScale = 1;
    if (this.ship.planet != null) {
    }
    if (!this.ship.planet.<field92>()) {
    }
    var ratio = if (false) {
      if (this.pitch <= 0) {
      }
      // getGroundDistance@28974
      var distanceToGround = getGroundDistance(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), this.ship.planet);
      0;
    } else {
      ratio = 1;
      distanceToGround / $Const.ShipStrafeTargetControlGroundDistance;
    };
    // easingInSine@22909
    targetAltitudeScale = easingInSine(ratio, null, null, null);
    if (this.controlAltitudeScale != targetAltitudeScale) {
    }
    if (1 > 0) {
    }
    this.controlAltitudeScale = this.controlAltitudeScale + dt - dt;
    // math_sqrt@15808
    var dist = math_sqrt(distSq);
    dYaw = this.lateTargetX * 1 - deadZone / dist * $Const.ShipOrientTurn * this.ship.stats.maneuvrability * 3.141592653589793 / 180 * this.controlAltitudeScale;
    dPitch = -this.lateTargetY * 1 - deadZone / dist * $Const.ShipOrientTilt * this.ship.stats.maneuvrability * 3.141592653589793 / 180 * this.controlAltitudeScale;
    if (this.ship.planet != null) {
    }
    if (this.ship.planet.<field92>()) {
      dYaw = dYaw + this.strafeDir.y * $Const.ShipStrafeSpaceYaw;
    }
    // get_hasAutopilot@13512
    if (this.get_hasAutopilot()) {
      dYaw = dYaw + this.lockAutopilot.dx * dt;
      dPitch = dPitch + -this.lockAutopilot.dy * dt;
    }
    if (dYaw == 0) {
    }
    if (dPitch != 0) {
      var qm = new h3d.Quat@656(null, null, null, null);
      qm = new h3d.Quat@656(new h3d.VectorImpl@664(dPitch, 0, $Const.ShipStrafeSpaceYaw), null);
      // math_sqrt@15808
      // math_atan2@16707
    }
    // math_log@624
    qm.w = 0.5 * math_log(qm.w * qm.w + qm.x * qm.x + qm.y * qm.y + qm.z * qm.z);
    qm.x = qm.x * 0;
    qm.y = qm.y * 0;
    qm.z = qm.z * 0;
    qm.x = qm.x * dt * hxd.$Timer.wantedFPS;
    qm.y = qm.y * dt * hxd.$Timer.wantedFPS;
    qm.z = qm.z * dt * hxd.$Timer.wantedFPS;
    qm.w = qm.w * dt * hxd.$Timer.wantedFPS;
    // math_sqrt@15808
    // math_exp@16702
    // math_sin@16701
    // math_cos@16700
    qm.w = math_exp(qm.w) * math_cos(math_sqrt(qm.x * qm.x + qm.y * qm.y + qm.z * qm.z));
    qm.x = qm.x * 0;
    qm.y = qm.y * 0;
    qm.z = qm.z * 0;
    // multiply@4352
    rotQ.multiply(rotQ, qm);
    // normalize@4350
    rotQ.normalize();
    // updateStrafe@13537
    this.updateStrafe(rotQ, dt);
    // updateUpAlign@13536
    this.updateUpAlign(rotQ, dt);
    // updateOrbitAlignment@13535
    this.updateOrbitAlignment(rotQ);
    var rotDir.x = 1 - 2 * rotQ.y * rotQ.y + rotQ.z * rotQ.z;
    var rotDir.y = 2 * rotQ.x * rotQ.y + rotQ.z * rotQ.w;
    var rotDir.z = 2 * rotQ.x * rotQ.z - rotQ.y * rotQ.w;
    var rotUp.x = 2 * rotQ.x * rotQ.z + rotQ.y * rotQ.w;
    var rotUp.y = 2 * rotQ.y * rotQ.z - rotQ.x * rotQ.w;
    var rotUp.z = 1 - 2 * rotQ.x * rotQ.x + rotQ.y * rotQ.y;
    // get_hasAutopilot@13512
    if (this.get_hasAutopilot()) {
    }
    var sumTx = this.targetX + 0 + this.ship.strafeY * $Const.ShipStrafeToTiltScale;
    // get_hasAutopilot@13512
    if (this.get_hasAutopilot()) {
    }
    var sumTy = this.targetY + 0 + this.ship.strafeX * $Const.ShipStrafeToTiltScale;
    // isCockpitViewActive@13615
    if (this.cam.isCockpitViewActive()) {
    }
    var ttX = -sumTx * $Const.ShipControlTiltAmountX;
    // isCockpitViewActive@13615
    if (this.cam.isCockpitViewActive()) {
    }
    var ttY = sumTy * $Const.ShipControlTiltAmountY;
    // math_pow@620
    this.tiltX = this.tiltX + 1 - math_pow(1 - $Const.ShipControlTiltDelay, dt * hxd.$Timer.wantedFPS) * ttX - this.tiltX;
    // math_pow@620
    this.tiltY = this.tiltY + 1 - math_pow(1 - $Const.ShipControlTiltDelay, dt * hxd.$Timer.wantedFPS) * ttY - this.tiltY;
    if (this.game.rpcThrottler.scope) {
      this.game.rpcThrottler.scope = false;
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Throttle within throttle not supported");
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
      logError("spacecraft", getVersion(), "Throttle within throttle not supported", false, new dynobj@10325(), null, null);
    }
    this.game.rpcThrottler.scope = true;
    this.game.rpcThrottler.scopeKey = 1;
    if (!this.game.rpcThrottler.allowSend) {
    }
    if (reg56.__host == null) {
      // isNearlyZero@17607
      if (isNearlyZero(rotDir.x - this.ship.rotateX, 0.0001)) {
        // isNearlyZero@17607
        if (isNearlyZero(rotDir.y - this.ship.rotateY, reg79)) {
          // isNearlyZero@17607
          if (isNearlyZero(rotDir.z - this.ship.rotateZ, reg80)) {
            // isNearlyZero@17607
            if (isNearlyZero(rotUp.x - this.ship.rotateUpX, reg81)) {
              // isNearlyZero@17607
              if (isNearlyZero(rotUp.y - this.ship.rotateUpY, reg82)) {
                // isNearlyZero@17607
                if (isNearlyZero(rotUp.z - this.ship.rotateUpZ, reg83)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(this.tiltX - this.ship.tiltX, reg84)) {
                    // isNearlyZero@17607
                  }
                }
              }
            }
          }
        }
      }
      if (isNearlyZero(this.tiltY - this.ship.tiltY, reg85)) {
      } else {
        // _orientTo@8810
        _orientTo(this.ship, this.ship.locationId, rotDir.x, rotDir.y, rotDir.z, rotUp.x, rotUp.y, rotUp.z, this.tiltX, this.tiltY);
      }
      if (true) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.ship);
      }
    } else {
      this.ship.__host = null;
      // isNearlyZero@17607
      if (isNearlyZero(rotDir.x - this.ship.rotateX, 0.0001)) {
        // isNearlyZero@17607
        if (isNearlyZero(rotDir.y - this.ship.rotateY, reg88)) {
          // isNearlyZero@17607
          if (isNearlyZero(rotDir.z - this.ship.rotateZ, reg89)) {
            // isNearlyZero@17607
            if (isNearlyZero(rotUp.x - this.ship.rotateUpX, reg90)) {
              // isNearlyZero@17607
              if (isNearlyZero(rotUp.y - this.ship.rotateUpY, reg91)) {
                // isNearlyZero@17607
                if (isNearlyZero(rotUp.z - this.ship.rotateUpZ, reg92)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(this.tiltX - this.ship.tiltX, reg96)) {
                    // isNearlyZero@17607
                  }
                }
              }
            }
          }
        }
      }
      if (isNearlyZero(this.tiltY - this.ship.tiltY, reg97)) {
      } else {
        // _orientTo@8810
        _orientTo(this.ship, this.ship.locationId, rotDir.x, rotDir.y, rotDir.z, rotUp.x, rotUp.y, rotUp.z, this.tiltX, this.tiltY);
      }
      if (true) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.ship);
      }
      this.ship.__host = this.ship.__host;
    }
    this.game.rpcThrottler.scope = false;
    // syncPosition@8731
    this.ship.syncPosition();
    // updateCollision@13544
    this.updateCollision(dt);
    // updateThrust@13542
    this.updateThrust(dt);
  }

  function updateOrbitAlignment(_: h3d.Quat) {
    if (this.ship.planet != null) {
    }
    if (this.ship.planet.<field92>()) {
      this.prevPos = null;
      return;
    }
    if (this.prevPos != null) {
      var planetPos.x = this.ship.planet.x;
      var planetPos.y = this.ship.planet.y;
      var planetPos.z = this.ship.planet.z;
      var _this.x = this.prevPos.x - planetPos.x;
      var _this.y = this.prevPos.y - planetPos.y;
      var _this.z = this.prevPos.z - planetPos.z;
      var currPos.x = this.ship.x;
      var currPos.y = this.ship.y;
      var currPos.z = this.ship.z;
      _this.x = currPos.x - planetPos.x;
      _this.y = currPos.y - planetPos.y;
      _this.z = currPos.z - planetPos.z;
    } else {
      // math_sqrt@15808
    }
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    var currUp.x = _this.x * 1 / math_sqrt(0);
    var currUp.y = _this.y * 1 / math_sqrt(0);
    var currUp.z = _this.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    var axis.x = _this.y * currUp.z - _this.z * currUp.y * 1 / math_sqrt(0);
    var axis.y = _this.z * currUp.x - _this.x * currUp.z * 1 / math_sqrt(0);
    var axis.z = _this.x * currUp.y - _this.y * currUp.x * 1 / math_sqrt(0);
    var dot = _this.x * currUp.x + _this.y * currUp.y + _this.z * currUp.z;
    dot = 1;
    var qDelta = new h3d.Quat@656(null, null, null, null);
    qDelta = new h3d.Quat@656(axis.x, axis.y, axis.z, [missing expr]);
    this.prevPos = new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z);
  }

  function updateUpAlign(dt: h3d.Quat, _: Float) {
    var diff = this.pitch - 1.5707963267948966 * $Const.ShipOrientPitchControlAngle * $Const.ShipOrientPitchControlSpeed * this.ship.thrust * dt;
    this.highPitchRatio = this.highPitchRatio + diff;
    // getHighOrbitRatio@5503
    var orbitRatio = this.ship.getHighOrbitRatio();
    var ratio = orbitRatio * this.ship.thrust;
    // easingInOutQuad@22908
    ratio = easingInOutQuad(ratio, null, null, null);
    // getLocalUp@5499
    var up = this.ship.getLocalUp();
    this.targetUp.x = up.x + ratio * 0 - up.x;
    this.targetUp.y = up.y + ratio * 0 - up.y;
    this.targetUp.z = up.z + ratio * 1 - up.z;
    // get_hasAutopilot@13512
    if (this.get_hasAutopilot()) {
      this.deadZoneRatio = 0;
    } else {
      if (this.ship.planet != null) {
      }
      if (this.ship.planet.<field92>()) {
        var deadZone = $Const.ShipControlTargetDeadZone;
      }
      this.deadZoneRatio = this.deadZoneRatio + $Const.ShipDeadZoneStabilizationSpeed * dt;
      this.deadZoneRatio = this.deadZoneRatio - $Const.ShipDeadZoneStabilizationSpeed * dt;
      this.deadZoneRatio = this.deadZoneRatio - $Const.ShipDeadZoneStabilizationSpeed * dt;
    }
    this.targetUp.x = this.targetUp.x + this.deadZoneRatio * this.ship.rotateUpX - this.targetUp.x;
    this.targetUp.y = this.targetUp.y + this.deadZoneRatio * this.ship.rotateUpY - this.targetUp.y;
    this.targetUp.z = this.targetUp.z + this.deadZoneRatio * this.ship.rotateUpZ - this.targetUp.z;
    var wantedDir = new h3d.VectorImpl@664(1 - 2 * rotQ.y * rotQ.y + rotQ.z * rotQ.z, 2 * rotQ.x * rotQ.y + rotQ.z * rotQ.w, 2 * rotQ.x * rotQ.z - rotQ.y * rotQ.w);
    if (this.ship.planet != null) {
      var abs = if (!this.ship.planet.<field92>()) {
        -this.pitch;
      } else {
        this.pitch;
      };
      var k = abs / $Const.ShipAutoAlignHorizonThreshold;
      k = 0;
      k = 1 - k * this.ship.thrust;
      var orbitTangent.x = this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * up.z - this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * up.y;
      var orbitTangent.y = this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * up.x - this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * up.z;
      var orbitTangent.z = this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * up.y - this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * up.x;
      wantedDir.x = wantedDir.x + k * orbitTangent.x - wantedDir.x;
      wantedDir.y = wantedDir.y + k * orbitTangent.y - wantedDir.y;
      wantedDir.z = wantedDir.z + k * orbitTangent.z - wantedDir.z;
    }
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(wantedDir, this.targetUp);
    // math_pow@620
    rotQ.x = rotQ.x * 1 - 1 - math_pow(1 - $Const.ShipOrientUpForceOrbit, dt * 60) + q.x * -1 - math_pow(1 - $Const.ShipOrientUpForceOrbit, dt * 60);
    rotQ.y = rotQ.y * 1 - 1 - math_pow(1 - $Const.ShipOrientUpForceOrbit, dt * 60) + q.y * -1 - math_pow(1 - $Const.ShipOrientUpForceOrbit, dt * 60);
    rotQ.z = rotQ.z * 1 - 1 - math_pow(1 - $Const.ShipOrientUpForceOrbit, dt * 60) + q.z * -1 - math_pow(1 - $Const.ShipOrientUpForceOrbit, dt * 60);
    rotQ.w = rotQ.w * 1 - 1 - math_pow(1 - $Const.ShipOrientUpForceOrbit, dt * 60) + q.w * -1 - math_pow(1 - $Const.ShipOrientUpForceOrbit, dt * 60);
    // math_acos@16705
    if (math_acos(rotQ.x * q.x + rotQ.y * q.y + rotQ.z * q.z + rotQ.w * q.w) * 2 != 0) {
    }
    // slerp@4355
    rotQ.slerp(rotQ, q, 1);
    // normalize@4350
    rotQ.normalize();
  }

  function updateStrafe(dt: h3d.Quat, _: Float) {
    var braking = 1;
    var targetAltitudeScale = 1;
    var pos = new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z);
    // getLocalUp@5499
    var up = this.ship.getLocalUp();
    if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
        var check = $Const.LandingGroundDistanceCheck;
        // toMatrix@4363
        this.ship.prevPos().toMatrix(null)._41 = this.ship.x;
        this.ship.prevPos().toMatrix(null)._42 = this.ship.y;
        this.ship.prevPos().toMatrix(null)._43 = this.ship.z;
        // from@19646
        // bestDynamicCast@5343
        var broadHit = bestDynamicCast(this.game.physics, this.physicBody, this.ship.prevPos().toMatrix(null), new h3d.VectorImpl@664(up.x * -1, up.y * -1, up.z * -1), check, from([unknown enum variant]), null);
        var pow = if (broadHit != null) {
          var distToGround = broadHit.fraction;
          $Const.StrafeBrakingGroundDistancePowTakeoff;
        } else {
          $Const.StrafeBrakingGroundDistancePow;
        };
      }
      // math_pow@620
      var ratio = math_pow(distToGround / $Const.StrafeBrakingStartingGroundDistance, pow);
      // easingInSine@22909
      braking = easingInSine(ratio, null, null, null);
      // checkLand@13538
      if (!this.checkLand(broadHit)) {
        this.strafeDir.z = 0;
      } else {
        this.landAlertActive = false;
      }
      // isStrafingVerticallyOnly@13540
      if (this.isStrafingVerticallyOnly()) {
      }
    }
    if (false) {
      // land@13539
      this.land(pos);
    }
    this.landAlertActive = false;
    targetAltitudeScale = distToGround / $Const.ShipStrafeUpAlignGroundDistance - $Const.ShipStrafeUpAlignMinGroundDistance;
    this.landAlertActive = false;
    if (this.strafeAltitudeScale != targetAltitudeScale) {
    }
    if (1 > 0) {
    }
    this.strafeAltitudeScale = this.strafeAltitudeScale + dt - dt;
    if (this.smoothVerticalStrafe != this.strafeDir.z) {
    }
    if (1 > 0) {
    }
    this.smoothVerticalStrafe = this.smoothVerticalStrafe + dt - dt;
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * this.ship.validModel().z - this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * this.ship.validModel().y, this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * this.ship.validModel().x - this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * this.ship.validModel().z, this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * this.ship.validModel().y - this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * this.ship.validModel().x), up);
    // math_pow@620
    var speed = $Const.ShipStrafeUpAlignSpeed + 1 - math_pow(1 - 1 - this.strafeAltitudeScale * 1 - this.strafeAltitudeScale, dt * hxd.$Timer.wantedFPS) * $Const.ShipStrafeUpAlignCloseGroundSpeed - $Const.ShipStrafeUpAlignSpeed;
    // math_pow@620
    // slerp@4355
    rotQ.slerp(rotQ, q, 1 - math_pow(1 - this.smoothVerticalStrafe * this.pitch * speed, dt * hxd.$Timer.wantedFPS));
    // normalize@4350
    rotQ.normalize();
    braking = $Const.StrafeMinBraking;
    if (this.game.rpcThrottler.scope) {
      this.game.rpcThrottler.scope = false;
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Throttle within throttle not supported");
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
      logError("spacecraft", getVersion(), "Throttle within throttle not supported", false, new dynobj@10325(), null, null);
    }
    this.game.rpcThrottler.scope = true;
    this.game.rpcThrottler.scopeKey = 3;
    if (!this.game.rpcThrottler.allowSend) {
    }
    if (reg66.__host == null) {
      // strafe@9010
      if (this.ship.strafe(this.strafeDir, braking)) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.ship);
      }
    } else {
      this.ship.__host = null;
      // strafe@9010
      if (this.ship.strafe(this.strafeDir, braking)) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.ship);
      }
      this.ship.__host = this.ship.__host;
    }
    this.game.rpcThrottler.scope = false;
  }

  function checkLand(_: other): Bool {
    this.landAlertActive = false;
    if (this.ship.status != [unknown enum variant]) {
      return false;
    }
    // isUnderwater@23398
    if (isUnderwater(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), this.ship.planet, null)) {
      this.landAlertActive = true;
      // closure : <none>@42637
      // alertCustom@13737
      return false;
    }
    if (broadHit.body.ent != null) {
      // check@14
      var building = if (ent.$Building.check(broadHit.body.ent)) {
        broadHit.body.ent;
      } else {
        null;
      };
      if (building != null) {
        // check@14
        var fnd = if (ent.b.$Foundation.check(building)) {
          building;
        } else {
          null;
        };
        if (fnd == null) {
          var o = broadHit.body.obj;
          if (o != null) {
            var lm = building.landableObjs;
            if (lm != null) {
              // exists@2569
            }
            if (!lm.exists(o)) {
              this.landAlertActive = true;
              // closure : <none>@42638
              // alertCustom@13737
              return false;
            }
          }
        }
      }
    }
    var pos.x = this.ship.x;
    var pos.y = this.ship.y;
    var pos.z = this.ship.z;
    // getLocalUp@5499
    var up = this.ship.getLocalUp();
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * this.ship.validModel().z - this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * this.ship.validModel().y, this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * this.ship.validModel().x - this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * this.ship.validModel().z, this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * this.ship.validModel().y - this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * this.ship.validModel().x), up);
    // toMatrix@4363
    var m = q.toMatrix(null);
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    new h3d.col.Ray@1406().px = 0;
    new h3d.col.Ray@1406().py = 0;
    new h3d.col.Ray@1406().pz = 0;
    new h3d.col.Ray@1406().lx = -up.x;
    new h3d.col.Ray@1406().ly = -up.y;
    new h3d.col.Ray@1406().lz = -up.z;
    // normalize@7425
    new h3d.col.Ray@1406().normalize();
    var r = new h3d.col.Ray@1406();
    var distCheck = $Const.LandingGroundDistanceCheck * 1.5;
    // alloc_array@333
    // <none>@334
    var hits = <none>(alloc_array([missing expr], 0));
    while (this.ship.landingPoints.length > 0) {
      if (this.ship.landingPoints.length <= 0) {
        var lp = null;
      }
      lp = this.ship.landingPoints.array[0];
      0++;
      _this.x = lp.x;
      _this.y = lp.y;
      _this.z = lp.z;
      _this.x = _this.x * m._11 + _this.y * m._21 + _this.z * m._31;
      _this.y = _this.x * m._12 + _this.y * m._22 + _this.z * m._32;
      _this.z = _this.x * m._13 + _this.y * m._23 + _this.z * m._33;
      var p.x = pos.x + _this.x;
      var p.y = pos.y + _this.y;
      var p.z = pos.z + _this.z;
      r.px = p.x;
      r.py = p.y;
      r.pz = p.z;
      // rayIntersectionEx@5347
      var h = rayIntersectionEx(this.game.physics, r, distCheck, null, null);
      if (h != -1) {
        // push@64
      }
    }
    // isEnabled@22117
    if (isEnabled(11)) {
      while (hits.length > 0) {
        if (hits.length <= 0) {
          var hit = null;
        }
        hit = hits.array[0];
        var i = 0;
        i++;
        var c = 0;
        if (hit.height != -1) {
          var ratio = hit.height / distCheck;
          if (ratio == 1) {
          }
          // math_pow@620
          ratio = 1 - math_pow(2, -20 * ratio);
          var red = 0;
          var blue = 4.19;
          var color = new h3d.VectorImpl@664(0, 0, 0);
          // makeColor@3666
          color.makeColor(red + 1 - ratio * blue - red, null, null);
          c = -16777216 || color.x * 255 + 0.499 << 16 || color.y * 255 + 0.499 << 8 || color.z * 255 + 0.499;
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // For@22501
        // WithColor@22489
        // Permanent@22487
        // draw@28390
        draw("p" + i, Sphere(hit.pos, 0.4, null), For(11).WithColor(c).Permanent());
      }
    }
    // get_enable@9410
    if (ui.input.ship.$ShipController.checkLand__hits_length_26627.get_enable()) {
      // set@9406
      ui.input.ship.$ShipController.checkLand__hits_length_26627.set(reg73.length, null);
    }
    // closure : <none>@42639
    while (true) {
      while (reg73.length - 1 > 0) {
        reg75++;
        if (reg73.length <= 0) {
        }
        if (reg73.length <= 0 + 1) {
        }
        if (reg73.length <= 0) {
        }
        if (reg73.length <= 0 + 1) {
        }
        if (reg73.length <= 0) {
          // __expand@84
          reg73.__expand(0);
        }
        reg73.array[0] = reg73.array[0 + 1];
        if (reg73.length <= 0 + 1) {
          // __expand@84
          reg73.__expand(0 + 1);
        }
        reg73.array[0 + 1] = reg73.array[0];
      }
    }
    if (reg73.length <= 0) {
    }
    var min = reg73.array[0].height;
    if (reg73.length <= reg73.length - 1) {
    }
    var max = reg73.array[reg73.length - 1].height;
    // get_enable@9410
    if (ui.input.ship.$ShipController.checkLand__min_26866.get_enable()) {
      // set@9406
      ui.input.ship.$ShipController.checkLand__min_26866.set(min, null);
    }
    // get_enable@9410
    if (ui.input.ship.$ShipController.checkLand__max_26914.get_enable()) {
      // set@9406
      ui.input.ship.$ShipController.checkLand__max_26914.set(max, null);
    }
    return true;
    var diff = max - min;
    // get_enable@9410
    if (ui.input.ship.$ShipController.checkLand__diff_27132.get_enable()) {
      // set@9406
      ui.input.ship.$ShipController.checkLand__diff_27132.set(diff, null);
    }
    this.landAlertActive = true;
    // closure : <none>@42640
    // alertCustom@13737
    return false;
    this.landAlertActive = false;
    return true;
  }

  function land(_: h3d.VectorImpl) {
    // getLocalUp@5499
    var up = this.ship.getLocalUp();
    var radius = this.ship.obj.collideBox.yMax - this.ship.obj.collideBox.yMin / 2 + 1;
    var forwardPos.x = pos.x + this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * this.ship.validModel().z - this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * this.ship.validModel().y * radius;
    var forwardPos.y = pos.y + this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * this.ship.validModel().x - this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * this.ship.validModel().z * radius;
    var forwardPos.z = pos.z + this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * this.ship.validModel().y - this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * this.ship.validModel().x * radius;
    var check = $Const.LandingPersonaGroundDistanceCheck;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new h3d.VectorImpl@664(0, 0, 0);
    // <none>@334
    var out = <none>(alloc_array([missing expr], 1));
    // toMatrix@4363
    var m = this.ship.prevPos().toMatrix(null);
    m._41 = this.ship.x;
    m._42 = this.ship.y;
    m._43 = this.ship.z;
    m._41 = forwardPos.x + up.x * check;
    m._42 = forwardPos.y + up.y * check;
    m._43 = forwardPos.z + up.z * check;
    // math_sqrt@15808
    // from@19646
    // closure : <none>@42641
    // dynamicCast@5344
    dynamicCast(this.game.physics, this.physicBody, m, new h3d.VectorImpl@664(up.x * -1, up.y * -1, up.z * -1), math_sqrt(this.ship.planet.x - m._41 * this.ship.planet.x - m._41 + this.ship.planet.y - m._42 * this.ship.planet.y - m._42 + this.ship.planet.z - m._43 * this.ship.planet.z - m._43), from([unknown enum variant]), out.<none>);
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    // toMatrix@4363
    m = this.ship.lastUser.persona.prevPos().toMatrix(null);
    m._41 = this.ship.lastUser.persona.x;
    m._42 = this.ship.lastUser.persona.y;
    m._43 = this.ship.lastUser.persona.z;
    m._41 = new h3d.VectorImpl@664(m._41 + out.array[0].x, m._42 + out.array[0].y, m._43 + out.array[0].z).x;
    m._42 = new h3d.VectorImpl@664(m._41 + out.array[0].x, m._42 + out.array[0].y, m._43 + out.array[0].z).y;
    m._43 = new h3d.VectorImpl@664(m._41 + out.array[0].x, m._42 + out.array[0].y, m._43 + out.array[0].z).z;
    // bumpOut@5345
    var dropPos = bumpOut(this.game.physics, this.ship.lastUser.persona.standBody, m, null, null);
    // math_sqrt@15808
    var normal = new h3d.VectorImpl@664(dropPos.x - this.ship.planet.x * 1 / math_sqrt(0), dropPos.y - this.ship.planet.y * 1 / math_sqrt(0), dropPos.z - this.ship.planet.z * 1 / math_sqrt(0));
    var forward = new h3d.VectorImpl@664(this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * normal.z - this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * normal.y, this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX * normal.x - this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * normal.z, this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY * normal.y - this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ * normal.x);
    // math_sqrt@15808
    forward.x = forward.x * 1 / math_sqrt(0);
    forward.y = forward.y * 1 / math_sqrt(0);
    forward.z = forward.z * 1 / math_sqrt(0);
    // setInput@13519
    this.setInput(null);
    // getService@12765
    // closure capture
    <construct0>().0 = dropPos;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42642
    // land@16908
    land(this.game.state.getService(st.service.$ShipPersona), new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), forward, normal, (b: other, _: Bool) -> {
      if (reg1) {
        // exit@13508
        b.1.exit(b.0);
      }
    });
    // isNearlyZero@17607
    if (isNearlyZero(forward.x - this.ship.rotateX, 0.0001)) {
      // isNearlyZero@17607
      if (isNearlyZero(forward.y - this.ship.rotateY, reg135)) {
        // isNearlyZero@17607
        if (isNearlyZero(forward.z - this.ship.rotateZ, reg136)) {
          // isNearlyZero@17607
          if (isNearlyZero(normal.x - this.ship.rotateUpX, reg137)) {
            // isNearlyZero@17607
            if (isNearlyZero(normal.y - this.ship.rotateUpY, reg138)) {
              // isNearlyZero@17607
              if (isNearlyZero(normal.z - this.ship.rotateUpZ, reg139)) {
                // isNearlyZero@17607
                if (isNearlyZero(0 - this.ship.tiltX, reg140)) {
                  // isNearlyZero@17607
                }
              }
            }
          }
        }
      }
    }
    if (!isNearlyZero(0 - this.ship.tiltY, reg142)) {
      // _orientTo@8810
      _orientTo(this.ship, this.ship.locationId, forward.x, forward.y, forward.z, normal.x, normal.y, normal.z, 0, 0);
    }
  }

  function isStrafingVerticallyOnly(): Bool {
    if (false) {
    }
    if (false) {
      if (this.strafeDir.y == 0) {
      }
    }
    if (this.strafeDir.x == 0) {
    }
    return false;
  }

  function getCollisionAccelerationScale(): Float {
    var k = this.ship.collisionEffectDuration / $Const.ShipCollisionRecoveryTime;
    return 1 + k * $Const.ShipCollisionAccelerationScale - 1;
  }

  function updateThrust(_: Float) {
    var thrust = -this.ship.thrust;
    thrust = this.ship.thrust;
    var gear = this.ship.speedGear;
    // get_hasAutopilot@13512
    if (this.get_hasAutopilot()) {
      if (this.ship.speedGear == 0) {
        if (thrust != 1) {
        }
        gear = 1;
      }
    } else {
      if (!this.ship.braking) {
      }
      if (this.currentInput != null) {
      }
      if (!this.currentInput.allowControl) {
        gear = -1;
        this.ship.autoThrust = false;
      } else {
        gear = if (this.ship.speedGear == 0) {
          if (this.ship.autoThrust) {
          }
          1;
        } else {
          -1;
        };
      }
    }
    if (gear > 0) {
      if (thrust == 0) {
        thrust = $Const.ShipStartSpeed;
      } else {
        var strength = $Const.ShipAcceleration * this.ship.stats.accelFactor;
        strength = strength * 1;
        // getCollisionAccelerationScale@13541
        strength = strength * this.getCollisionAccelerationScale();
        // evalCurve@13513
        thrust = thrust + this.evalCurve("ShipAccelCurve", thrust) * strength * dt;
        thrust = this.ship.thrustControl;
        this.ship.autoThrust = true;
      }
    }
    if (0 > gear) {
      strength = if (this.ship.braking) {
        $Const.ShipBraking;
      } else {
        $Const.ShipDeceleration;
      };
      strength = strength * this.ship.stats.accelFactor;
      // evalCurve@13513
      thrust = thrust - this.evalCurve("ShipDecelCurve", thrust) * strength * dt;
      if (this.ship.autoThrust) {
        thrust = this.ship.thrustControl;
      }
      thrust = 0;
      this.holdGear = this.ship.braking;
    }
    // get_hasAutopilot@13512
    thrust = if (this.get_hasAutopilot()) {
      var min = if (this.ship.braking) {
        0.8;
      } else {
        if (gear > 0) {
          thrust;
        } else {
          1;
        };
      };
      var max = if (this.ship.speedGear == 1) {
        1.2;
      } else {
        if (0 > gear) {
          min;
        } else {
          1;
        };
      };
      min;
    } else {
      max;
    };
    // getMaxSpeed@13557
    this.maxSpeed = this.lockAutopilot.getMaxSpeed();
    if (this.progressiveMaxSpeed) {
      // getMaxSpeed@9082
      max = this.ship.getMaxSpeed();
      this.maxSpeed = this.maxSpeed + max - this.maxSpeed * $Const.ShipProgressiveSpeedCoeff * dt;
    }
    this.progressiveMaxSpeed = false;
    // getMaxSpeed@9082
    this.maxSpeed = this.ship.getMaxSpeed();
    if (this.game.rpcThrottler.scope) {
      this.game.rpcThrottler.scope = false;
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Throttle within throttle not supported");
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
      logError("spacecraft", getVersion(), "Throttle within throttle not supported", false, new dynobj@10325(), null, null);
    }
    this.game.rpcThrottler.scope = true;
    this.game.rpcThrottler.scopeKey = 2;
    if (!this.game.rpcThrottler.allowSend) {
    }
    if (reg21.__host == null) {
      // setSpeed@8762
      if (this.ship.setSpeed(thrust, this.maxSpeed)) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.ship);
      }
    } else {
      this.ship.__host = null;
      // setSpeed@8762
      if (this.ship.setSpeed(thrust, this.maxSpeed)) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.ship);
      }
      this.ship.__host = this.ship.__host;
    }
    this.game.rpcThrottler.scope = false;
    // get_enable@9410
    if (ui.input.ship.$ShipController.updateThrust__gear_31172.get_enable()) {
      // set@9406
      ui.input.ship.$ShipController.updateThrust__gear_31172.set(gear, null);
    }
  }

  function getCurrentBuilding(): ent.b.Station {
    if (this.ship == null) {
      return null;
    }
    if (this.ship.status.constructorIndex == 1) {
      var st = this.ship.status.0;
      return st;
    }
    return null;
  }

  function updateCollision(_: Float) {
    // toMatrix@4363
    var m = this.ship.prevPos().toMatrix(null);
    m._41 = this.ship.x;
    m._42 = this.ship.y;
    m._43 = this.ship.z;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new h3d.VectorImpl@664(0, 0, 0);
    // <none>@334
    var out = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new h3d.VectorImpl@664(0, 0, 0);
    // <none>@334
    var normal = <none>(alloc_array([missing expr], 1));
    // math_sqrt@15808
    new h3d.VectorImpl@664(m._11, m._12, m._13).x = new h3d.VectorImpl@664(m._11, m._12, m._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._11, m._12, m._13).y = new h3d.VectorImpl@664(m._11, m._12, m._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._11, m._12, m._13).z = new h3d.VectorImpl@664(m._11, m._12, m._13).z * 1 / math_sqrt(0);
    // from@19646
    // closure capture
    <construct0>().0 = out;
    // closure capture
    <construct0>().1 = normal;
    // closure : <none>@42643
    // dynamicCast@5344
    dynamicCast(this.game.physics, this.physicBody, m, new h3d.VectorImpl@664(m._11, m._12, m._13), null, from([unknown enum variant]), (contact: other, _: other) -> {
      if (contact.0.length <= 0) {
      }
      if (contact.0.length <= 0) {
      }
      new h3d.VectorImpl@664(0, 0, 0).x = reg24;
      if (contact.0.length <= 0) {
      }
      if (contact.0.length <= 0) {
      }
      new h3d.VectorImpl@664(0, 0, 0).y = reg27;
      if (contact.0.length <= 0) {
      }
      if (contact.0.length <= 0) {
      }
      new h3d.VectorImpl@664(0, 0, 0).z = reg29;
      if (contact.0.length <= 0) {
        // __expand@84
        contact.0.__expand(0);
      }
      contact.0.array[0] = new h3d.VectorImpl@664(0, 0, 0);
      if (contact.1.length <= 0) {
      }
      if (contact.1.length <= 0) {
      }
      if (contact.1.length <= 0) {
      }
      if (contact.1.length <= 0) {
        // __expand@84
        contact.1.__expand(0);
      }
      contact.1.array[0] = new h3d.VectorImpl@664(contact.1.array[0].x + reg1.normal.x * reg1.penetration, contact.1.array[0].y + reg1.normal.y * reg1.penetration, contact.1.array[0].z + reg1.normal.z * reg1.penetration);
      return true;
    });
    if (out.length <= 0) {
    }
    // math_sqrt@15808
    if (out.length <= 0) {
    }
    var dest.x = m._41 + out.array[0].x;
    if (out.length <= 0) {
    }
    var dest.y = m._42 + out.array[0].y;
    if (out.length <= 0) {
    }
    var dest.z = m._43 + out.array[0].z;
    // updatePosition@9002
    if (normal.length <= 0) {
    }
    // math_sqrt@15808
    normal.array[0].x = normal.array[0].x * 1 / math_sqrt(0);
    normal.array[0].y = normal.array[0].y * 1 / math_sqrt(0);
    normal.array[0].z = normal.array[0].z * 1 / math_sqrt(0);
    if (normal.length <= 0) {
    }
    if (normal.length <= 0) {
    }
    if (normal.length <= 0) {
    }
    // hitBody@9202
    this.ship.hitBody(normal.array[0].x, normal.array[0].y, normal.array[0].z);
  }

  function update(_: Float) {
    // update@13218
    this.update(dt);
    // updateKeys@13526
    this.updateKeys(dt);
    // isActive@13217
    if (this.isActive()) {
      var cap = $Const.ShipControlMovementCap * dt * 60;
      var amount = $Const.ShipControlTargetHudSpeed * $Main.PREFS.sensitivityShip;
    }
    var dx = this.orientX * amount;
    var dy = this.orientY * amount;
    // moveOrient@13520
    this.moveOrient(dx, dy);
    if (this.ship.sequence == null) {
      if (this.ship.status != [unknown enum variant]) {
        if (!this.lockExit) {
          if (this.autoExitShip != null) {
            var pos = this.autoExitShip.pos;
            this.autoExitShip = null;
            this.lockExit = true;
            // getService@12765
            // closure : <none>@42644
            // exitShip@16904
            this.game.state.getService(st.service.$ShipPersona).exitShip(pos, this.<none>);
          } else {
            // activate@9090
            this.ship.activate();
          }
        }
      }
    }
    if (this.currentInput.cameraMode == [unknown enum variant]) {
      // cancelOngoing@13518
      this.cancelOngoing();
    }
    // updateTargetHud@13530
    this.updateTargetHud(dt);
    // update@13625
    this.ui.update(dt);
    this.orientY = 0;
    this.orientX = 0;
    // refreshAngles@13531
    this.refreshAngles();
    if (this.ship.sequence == null) {
      if (this.ship.status == [unknown enum variant]) {
        // updateShip@13534
        this.updateShip(dt);
      }
    }
    // update@13608
    this.cam.update(dt);
    // update@13568
    this.dust.update(dt);
  }
}

class ui.input.ship.$ShipController extends hl.Class {
  var updateThrust__gear_31172: shiro.debug.GenWatchObj;
  var checkLand__hits_length_26627: shiro.debug.GenWatchObj;
  var checkLand__min_26866: shiro.debug.GenWatchObj;
  var checkLand__max_26914: shiro.debug.GenWatchObj;
  var checkLand__diff_27132: shiro.debug.GenWatchObj;
  var NUM_POINTS: Int;

  dynamic function __constructor__() {
    this.curves = new haxe.ds.StringMap@137();
    this.lockControl = false;
    this.overrideIndoor = null;
    this.lockExit = false;
    this.forceBraking = false;
    this.landAlertActive = false;
    this.autoBoost = false;
    this.holdBoostTime = 0;
    this.takeOffPad = false;
    this.takeOffTime = 0;
    this.holdBoost = false;
    this.holdGear = false;
    this.maxSpeed = -1;
    this.targetUp = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@13221
    __constructor__(this);
    // set_currentInput@13170
    this.defaultInput = this.set_currentInput(new ui.input.ShipInput@38412());
    this.dust = new gfx.DustWeather@2298();
    // init@13559
    this.dust.init();
    this.ui = new ui.input.ship.ShipUI@2290(this);
    this.cam = new ui.input.ship.ShipCamera@2295(this);
    this.lockAutopilot = new ui.input.ship.LockAutopilot@2321(this.ship);
  }
}

class ui.input.ship.$ShipEvent extends hl.Enum {
  var CombatLeft: other;
  var HostileApproach: other;
  var TargetAcquired: other;
  var TargetKilled: other;
  var TargetLost: other;

  dynamic function CombatEngaged(): other {
    return CombatEngaged(reg0);
  }
}

static function <none>(u: ui.input.ship.ShipController, _: ent.Unit): Bool {
  if (reg1.combat == null) {
  }
  if (reg1._targetLock == u.ship) {
  }
  return false;
}

static function <none>(_: ui.input.ship.ShipController): Bool {
  return !reg0.holdBoost;
}

static function <none>(_: ui.input.ship.ShipController): Bool {
  if (reg0.landAlertActive == false) {
  }
  return false;
}

static function <none>(_: ui.input.ship.ShipController): Bool {
  if (reg0.landAlertActive == false) {
  }
  return false;
}

static function <none>(h: other): Float {
  return h.height;
}

static function <none>(_: ui.input.ship.ShipController): Bool {
  if (reg0.landAlertActive == false) {
  }
  return false;
}

static function <none>(contact: hl.types.ArrayObj, _: other): Bool {
  if (contact.length <= 0) {
  }
  if (contact.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).x = reg22;
  if (contact.length <= 0) {
  }
  if (contact.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).y = reg25;
  if (contact.length <= 0) {
  }
  if (contact.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).z = reg27;
  if (contact.length <= 0) {
    // __expand@84
    contact.__expand(0);
  }
  contact.array[0] = new h3d.VectorImpl@664(0, 0, 0);
  return true;
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    // exit@13508
    b.1.exit(b.0);
  }
}

static function <none>(contact: other, _: other): Bool {
  if (contact.0.length <= 0) {
  }
  if (contact.0.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).x = reg24;
  if (contact.0.length <= 0) {
  }
  if (contact.0.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).y = reg27;
  if (contact.0.length <= 0) {
  }
  if (contact.0.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).z = reg29;
  if (contact.0.length <= 0) {
    // __expand@84
    contact.0.__expand(0);
  }
  contact.0.array[0] = new h3d.VectorImpl@664(0, 0, 0);
  if (contact.1.length <= 0) {
  }
  if (contact.1.length <= 0) {
  }
  if (contact.1.length <= 0) {
  }
  if (contact.1.length <= 0) {
    // __expand@84
    contact.1.__expand(0);
  }
  contact.1.array[0] = new h3d.VectorImpl@664(contact.1.array[0].x + reg1.normal.x * reg1.penetration, contact.1.array[0].y + reg1.normal.y * reg1.penetration, contact.1.array[0].z + reg1.normal.z * reg1.penetration);
  return true;
}

static function <none>(b: ui.input.ship.ShipController, _: Bool) {
  b.lockExit = false;
  if (!reg1) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Failed to exit ship");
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
    logError("spacecraft", getVersion(), "Failed to exit ship", false, new dynobj@10325(), null, null);
  }
}

