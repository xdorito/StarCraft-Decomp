// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.BaseController {
  var game: Game;
  var currentOverEntity: ent.Entity;
  var currentPlanet: ent.Planet;
  var currentInput: ui.input.Input;
  var defaultInput: ui.input.Input;
  var rightPush: other;
  var activeDown: Bool;
  var cameraTransition: ui.input.CameraLerp;
  var currentOverEntities: hl.types.ArrayObj;
  var defaultActiveDistance: <none>;
  var prevCameraMode: other;
  var activationTimer: other;
  var debug: h3d.scene.Graphics;
  var debugBox: h3d.scene.Box;
  static var syncOver___var_arr_for_e_in_currentOverEntities_e_e_arr_join_n_9626: shiro.debug.GenWatchObj;

  static function distanceSqToBox(pos: h3d.VectorImpl, halfSize: h3d.VectorImpl): Float {
    var d.x = pos.x - halfSize.x;
    var d.y = pos.y - halfSize.y;
    var d.z = pos.z - halfSize.z;
    return d.x * d.x + d.y * d.y + d.z * d.z;
  }

  static function isSubInteractive(current: ent.Entity, target: ent.Entity): Bool {
    // isOfType@387
    if (isOfType(current, ent.$Building)) {
      // isOfType@387
      if (isOfType(target, ent.$Element)) {
      }
    }
    if (target.parentState == current) {
    }
    return false;
  }

  static function distanceSqToBounds(pos: h3d.VectorImpl, bounds: h3d.col.Bounds): Float {
    return pos.x - bounds.xMin + bounds.xMax * 0.5 - bounds.xMax - bounds.xMin * 0.5 * pos.x - bounds.xMin + bounds.xMax * 0.5 - bounds.xMax - bounds.xMin * 0.5 + pos.y - bounds.yMin + bounds.yMax * 0.5 - bounds.yMax - bounds.yMin * 0.5 * pos.y - bounds.yMin + bounds.yMax * 0.5 - bounds.yMax - bounds.yMin * 0.5 + pos.z - bounds.zMin + bounds.zMax * 0.5 - bounds.zMax - bounds.zMin * 0.5 * pos.z - bounds.zMin + bounds.zMax * 0.5 - bounds.zMax - bounds.zMin * 0.5;
  }

  static function __constructor__(_: ui.input.BaseController) {
    this.activationTimer = null;
    this.prevCameraMode = null;
    this.defaultActiveDistance = "ShipInteractDistance";
    // alloc_array@333
    // <none>@334
    this.currentOverEntities = <none>(alloc_array([missing expr], 0));
    this.game = $Game._inst;
    // set_currentInput@13170
    this.defaultInput = this.set_currentInput(new ui.input.Input@2255());
    this.defaultInput.autoStop = false;
    this.currentInput.allowControl = true;
    this.debug = new h3d.scene.Graphics@2284(this.game.s3d);
    this.debug.name = "BaseController";
    new h3d.col.Bounds@672().xMin = -5;
    new h3d.col.Bounds@672().yMin = -5;
    new h3d.col.Bounds@672().zMin = -5;
    new h3d.col.Bounds@672().xMax = 5;
    new h3d.col.Bounds@672().yMax = 5;
    new h3d.col.Bounds@672().zMax = 5;
    this.debugBox = new h3d.scene.Box@2287(null, new h3d.col.Bounds@672(), null, this.game.s3d);
  }

  function getMaxInteractionDistance(inputOverride: ent.Entity, _: ui.input.Input): Float {
    var input = if (inputOverride != null) {
      inputOverride;
    } else {
      this.currentInput;
    };
    return input.interactionDistance;
    var int = e.<field46>();
    if (int != null) {
    }
    if (null != null) {
      return null;
    }
    // resolve@501
    return resolve(this.defaultActiveDistance);
  }

  function set_currentInput(_: ui.input.Input): ui.input.Input {
    this.currentInput = v;
    return this.currentInput;
  }

  function getInput(_: hl.Class): ui.input.Input {
    // check@14
    if (c.check(this.currentInput)) {
    }
    return null;
  }

  function setCurrent() {}

  function resetCam() {}

  function handleEsc(): Bool {
    // canCancelCurrentInput@13192
    if (this.canCancelCurrentInput()) {
      // cancel@13499
      this.currentInput.cancel();
      return true;
    }
    return false;
  }

  function hasTransition(): Bool {
    if (this.cameraTransition != null) {
    }
    return false;
  }

  function startTransition(opt: Float, _: other) {
    if (opt == null) {
      opt = new dynobj@10325();
    }
    var t = new ui.input.CameraLerp@2282();
    t.duration = duration;
    t.onEnd = opt.onEnd;
    // loadFromCamera@13354
    t.camFrom.loadFromCamera(this.game.s3d.camera, true);
    t.camTo = null;
    if (opt.lock != null) {
    }
    t.isLockSequence = true;
    this.cameraTransition = t;
    if (opt.force == null) {
    }
    // setTransition@13177
  }

  function setTransition(force: ui.input.CameraLerp, _: other): Bool {
    force = if (force == null) {
      false;
    } else {
      force;
    };
    if (this.cameraTransition != null) {
      if (!force) {
        return false;
      }
    }
    this.cameraTransition = t;
    return true;
  }

  function stopTransition() {
    this.cameraTransition = null;
  }

  function updateCameraTransition(_: Float) {
    if (this.cameraTransition != null) {
    }
    this.cameraTransition.timer = this.cameraTransition.timer + dt;
    var t = 0;
    t = 1;
    t = this.cameraTransition.timer / this.cameraTransition.duration;
    var posTime = if (this.cameraTransition.posCurve != null) {
      this.cameraTransition.posCurve(t);
    } else {
      // easingInOutQuad@22908
      easingInOutQuad(t, null, null, null);
    };
    var rotTime = if (this.cameraTransition.rotCurve != null) {
      this.cameraTransition.rotCurve(t);
    } else {
      // easingInOutQuad@22908
      easingInOutQuad(t * 2, null, null, null);
    };
    var cfrom = this.cameraTransition.camFrom;
    var cto = if (this.cameraTransition.camTo != null) {
      this.cameraTransition.camTo;
    } else {
      // loadFromCamera@13354
      this.cameraTransition.camCur.loadFromCamera(this.game.s3d.camera, true);
      this.cameraTransition.camCur;
    };
    // lerpToCamera@13355
    lerpToCamera(cfrom, cto, this.game.s3d.camera, posTime, rotTime, true);
    if (t == 1) {
      if (this.cameraTransition.onEnd != null) {
        this.cameraTransition.onEnd();
      }
      this.cameraTransition = null;
    }
  }

  function onCdbReload() {
    this.currentInput.overTargetRule();
  }

  function showIndoor(): Bool {
    return false;
  }

  function release() {
    // resize@83
    this.currentOverEntities.resize(0);
    // set_currentOverEntity@13187
    this.setInput(null);
    // captureMouse@13183
    this.captureMouse(false);
  }

  function captureMouse(_: other) {
    b = if (b == null) {
      true;
    } else {
      b;
    };
    var win = getInstance();
    if (b) {
      // get_isFocused@2982
      if (!win.get_isFocused()) {
        b = false;
      }
    }
    if (b) {
      if (win.mouseMode.constructorIndex == 1) {
        return;
      }
      // get_width@2973
      // get_height@2974
      // setCursorPos@2968
      win.setCursorPos(win.get_width() >> 1, win.get_height() >> 1, true);
    }
    if (b) {
    }
    // set_mouseMode@2979
  }

  function isMouseCaptured(): Bool {
    if (getInstance().mouseMode.constructorIndex == 1) {
    }
    return false;
  }

  function onRelEvent(_: hxd.Event) {}

  function onOverEvent(ev: ent.Entity, _: hxd.Event) {
    switch (ev.kind.constructorIndex) {
      case 3:
        if ($Main.PREFS.logOver) {
          // string@388
          // __add__@21
          new dynobj@10325()["fileName"] = "src/ui/input/BaseController.hx";
          new dynobj@10325()["lineNumber"] = 185;
          new dynobj@10325()["className"] = "ui.input.BaseController";
          new dynobj@10325()["methodName"] = "onOverEvent";
          trace("OVER > " + string(ent));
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
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        var sPos.x = ent.x + get_value(st.$State.CURRENT_MODE).0.s3d.x;
        var sPos.y = ent.y + get_value(st.$State.CURRENT_MODE).0.s3d.y;
        var sPos.z = ent.z + get_value(st.$State.CURRENT_MODE).0.s3d.z;
        var e = null;
        while (this.currentOverEntities.length > 0) {
          if (this.currentOverEntities.length <= 0) {
          }
          0++;
          if (this.currentOverEntities.array[0].e == ent) {
            e = this.currentOverEntities.array[0];
            break;
          }
        }
        if (e != null) {
          e.relPos.x = ev.relX;
          e.relPos.y = ev.relY;
          e.relPos.z = ev.relZ;
          // project@4135
        } else {
          // project@4135
          // push@64
        }
      case 4:
        if ($Main.PREFS.logOver) {
          // string@388
          // __add__@21
          new dynobj@10325()["fileName"] = "src/ui/input/BaseController.hx";
          new dynobj@10325()["lineNumber"] = 199;
          new dynobj@10325()["className"] = "ui.input.BaseController";
          new dynobj@10325()["methodName"] = "onOverEvent";
          trace("OUT > " + string(ent));
        }
        while (this.currentOverEntities.length > 0) {
          if (this.currentOverEntities.length <= 0) {
            e = null;
          }
          e = this.currentOverEntities.array[0];
          0++;
          if (e.e == ent) {
            // remove@74
            break;
          }
        }
      case 2:
        while (this.currentOverEntities.length > 0) {
          if (this.currentOverEntities.length <= 0) {
            e = null;
          }
          e = this.currentOverEntities.array[0];
          0++;
          if (e.e == ent) {
            e.relPos.x = ev.relX;
            e.relPos.y = ev.relY;
            e.relPos.z = ev.relZ;
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            }
            // thrown@23
            throw thrown("Can't access game on server")
            sPos.x = ent.x + get_value(st.$State.CURRENT_MODE).0.s3d.x;
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            }
            // thrown@23
            throw thrown("Can't access game on server")
            sPos.y = ent.y + get_value(st.$State.CURRENT_MODE).0.s3d.y;
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            }
            // thrown@23
            throw thrown("Can't access game on server")
            sPos.z = ent.z + get_value(st.$State.CURRENT_MODE).0.s3d.z;
            // project@4135
          }
        }
    }
  }

  function set_currentOverEntity(_: ent.Entity): ent.Entity {
    if (this.currentOverEntity != null) {
      this.currentOverEntity.<field66>();
    }
    this.currentOverEntity = e;
    if (this.currentInput.active) {
      this.currentInput.active = false;
      this.currentInput.cameraFollowMode();
    }
    if (e != null) {
      e.<field65>();
    }
    if (!this.activeDown) {
    }
    if (this.currentInput.alwaysActive) {
      if (this.currentInput.repeatable) {
        // tryActivate@13488
        this.currentInput.tryActivate();
      }
    }
    // syncInteract@13195
    this.syncInteract();
    return e;
  }

  function getInputDirection(): other {
    var dx = 0;
    var dy = 0;
    var dz = 0;
    // isDown@4951
    var fwd = this.game.isDown("Forward");
    // isDown@4951
    if (this.game.isDown("Backward")) {
      // isDown@4951
      if (this.game.isDown("Crouch")) {
        // isDown@15802
      }
    }
    var back = if (!isDown(16)) {
      true;
    } else {
      false;
    };
    if (fwd) {
    }
    if (!back) {
      if (fwd) {
        dx = 1;
      } else {
        if (back) {
          dx = -1;
        }
      }
    }
    // isDown@4951
    var left = this.game.isDown("Left");
    // isDown@4951
    var right = this.game.isDown("Right");
    if (left) {
    }
    if (!right) {
      if (left) {
        dy = -1;
      } else {
        if (right) {
          dy = 1;
        }
      }
    }
    // isDown@4951
    var up = this.game.isDown("Ascend");
    // isDown@4951
    var down = this.game.isDown("Descend");
    if (up) {
    }
    if (!down) {
      if (up) {
        dz = 1;
      } else {
        if (down) {
          dz = -1;
        }
      }
    }
    // getFocus@3074
    if (this.game.sevents.getFocus() != null) {
      dz = 0;
      dy = dz;
      dx = dy;
    }
    return {dx: dx, dy: dy, dz: dz};
  }

  function stop() {}

  function isActive(): Bool {
    if (this.currentInput.allowControl) {
      // hasModal@13700
      if (!this.game.ui.hasModal()) {
        // isActive@14156
      }
    }
    if (!this.game.ui.console.isActive()) {
    }
    return false;
  }

  function cancelOngoing() {}

  function canCancelCurrentInput(): Bool {
    if (this.currentInput.interactionDistance()) {
    }
    if (this.currentInput != this.defaultInput) {
    }
    return false;
  }

  function onEvent(_: hxd.Event): Bool {
    switch (e.kind.constructorIndex) {
      case 0:
        switch (e.button) {
          case 0:
            this.activeDown = true;
            if (!this.currentInput.alwaysActive) {
              if (this.currentInput.repeatable) {
                // tryActivate@13488
                this.currentInput.tryActivate();
                return false;
              }
            }
          case 1:
            if (this.currentInput.cameraMode != [unknown enum variant]) {
            }
            if (this.cameraTransition != null) {
              return false;
            }
            this.rightPush = {moved: 0, time: sys_time(), x: e.relX, y: e.relY};
        }
      case 2:
        if (this.rightPush != null) {
          // math_sqrt@15808
          this.rightPush.moved = this.rightPush.moved + math_sqrt(e.relX - this.rightPush.x * e.relX - this.rightPush.x + e.relY - this.rightPush.y * e.relY - this.rightPush.y + 0 * 0);
          this.rightPush.x = e.relX;
          this.rightPush.y = e.relY;
        }
      case 5:
        if (this.currentInput.cameraMode != [unknown enum variant]) {
        }
        if (this.cameraTransition != null) {
          return false;
        }
      case 1:
        if (e.button == 0) {
          this.activeDown = false;
          if (this.currentInput.active) {
            if (!this.currentInput.alwaysActive) {
              this.currentInput.active = false;
              this.currentInput.cameraFollowMode();
            }
          }
        }
        this.cancelOngoing();
        if (e.button == 1) {
          if (this.rightPush != null) {
            this.rightPush = null;
            // canCancelCurrentInput@13192
            if (this.canCancelCurrentInput()) {
              // cancel@13499
              this.currentInput.cancel();
            }
          }
        }
    }
    return true;
  }

  function getInteract(_: ent.Entity): other {
    if (e == null) {
      return null;
    }
    if (!this.currentInput.alwaysActive(e)) {
      return null;
    }
    if (null == null) {
    } else {
      // closure : <none>@15766
    }
    // getWindow@13701
    if (this.game.ui.getWindow(ui.win.$Intercom, null.<none>) != null) {
      return null;
    }
    return e.<field46>();
  }

  function syncInteract() {
    // getInteract@13194
    var int = this.getInteract(this.currentOverEntity);
    if (int != null) {
      if (int.action == null) {
        int.action = "ActUse";
      }
      // setInteraction@14024
      this.game.ui.huds.setInteraction(int);
    } else {
      // setInteraction@14024
      this.game.ui.huds.setInteraction(null);
    }
  }

  function syncOver() {
    // get_enable@9410
    if (ui.input.$BaseController.syncOver___var_arr_for_e_in_currentOverEntities_e_e_arr_join_n_9626.get_enable()) {
      // alloc_array@333
      // <none>@334
      var arr = <none>(alloc_array([missing expr], 0));
      while (this.currentOverEntities.length > 0) {
        if (this.currentOverEntities.length <= 0) {
          var e = null;
        }
        e = this.currentOverEntities.array[0];
        0++;
        // push@64
      }
      // join@61
      // set@9406
      ui.input.$BaseController.syncOver___var_arr_for_e_in_currentOverEntities_e_e_arr_join_n_9626.set(arr.join("
"), null);
    }
    if (this.currentInput.targetLocked) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var toRemove = <none>(alloc_array([missing expr], 0));
    var minDepth = $Math.POSITIVE_INFINITY;
    var minTarget = null;
    while (this.currentOverEntities.length > 0) {
      if (this.currentOverEntities.length <= 0) {
        e = null;
      }
      e = this.currentOverEntities.array[0];
      0++;
      if (this.game.me.currentShip != null) {
      }
      if (e.e == this.game.me.persona) {
        continue;
      }
      // isRemoved@5414
      if (!e.e.isRemoved()) {
        // get_hasInteractive@5361
      }
      if (!e.e.get_hasInteractive()) {
        // push@64
        continue;
      }
      if (!this.currentInput.allowRotate(e.e)) {
        continue;
      }
      if (minTarget != null) {
        // isSubInteractive@13211
        if (isSubInteractive(e.e, minTarget.e)) {
          continue;
        }
      }
      if (e.e.obj == null) {
        continue;
      }
      var interactHitPosScene = new h3d.VectorImpl@664(e.relPos.x, e.relPos.y, e.relPos.z);
      // getAbsPos@3919
      interactHitPosScene.x = interactHitPosScene.x * e.e.obj.getAbsPos()._11 + interactHitPosScene.y * e.e.obj.getAbsPos()._21 + interactHitPosScene.z * e.e.obj.getAbsPos()._31 + e.e.obj.getAbsPos()._41;
      interactHitPosScene.y = interactHitPosScene.x * e.e.obj.getAbsPos()._12 + interactHitPosScene.y * e.e.obj.getAbsPos()._22 + interactHitPosScene.z * e.e.obj.getAbsPos()._32 + e.e.obj.getAbsPos()._42;
      interactHitPosScene.z = interactHitPosScene.x * e.e.obj.getAbsPos()._13 + interactHitPosScene.y * e.e.obj.getAbsPos()._23 + interactHitPosScene.z * e.e.obj.getAbsPos()._33 + e.e.obj.getAbsPos()._43;
      if (this.currentInput.overTargetRule == [unknown enum variant]) {
        // getMaxInteractionDistance@13169
      }
      if (!e.e.<field47>(-1, interactHitPosScene)) {
        continue;
      }
      var depth = minDepth;
      switch (this.currentInput.overTargetRule.constructorIndex) {
        case 0:
          // project@4135
          var p = project(this.game.s3d.camera, interactHitPosScene.x, interactHitPosScene.y, interactHitPosScene.z, this.game.s2d.width, this.game.s2d.height, null, null);
          depth = p.z;
        case 1:
          var screenDistSq = this.game.s2d.width * 0.5 - e.screenPos.x * this.game.s2d.width * 0.5 - e.screenPos.x + this.game.s2d.height * 0.5 - e.screenPos.y * this.game.s2d.height * 0.5 - e.screenPos.y + 0 * 0;
          depth = screenDistSq;
      }
      if (depth <= depth) {
      }
      if (minTarget != null) {
        // isSubInteractive@13211
        if (isSubInteractive(minTarget.e, e.e)) {
          if (this.game.me.currentShip != null) {
            var ctrl = this.game.me.currentShip;
          }
          ctrl = this.game.me.persona;
          if (e.e.interact != null) {
            if (!this.validateInteractiveOver(interactHitPosScene, e.e)) {
              continue;
            }
          }
          minDepth = depth;
          minTarget = e;
        }
      }
    }
    while (toRemove.length > 0) {
      if (toRemove.length <= 0) {
        e = null;
      }
      e = toRemove.array[0];
      0++;
      // remove@74
    }
    var target = if (minTarget != null) {
      minTarget.e;
    } else {
      null;
    };
    if (this.currentOverEntity != target) {
      if ($Main.PREFS.logOver) {
        // string@388
        // __add__@21
        // __add__@21
        // alloc_array@333
        // <none>@334
        while (this.currentOverEntities.length > 0) {
          if (this.currentOverEntities.length <= 0) {
            e = null;
          }
          e = this.currentOverEntities.array[0];
          0++;
          // push@64
        }
        // string@388
        // __add__@21
        new dynobj@10325()["fileName"] = "src/ui/input/BaseController.hx";
        new dynobj@10325()["lineNumber"] = 420;
        new dynobj@10325()["className"] = "ui.input.BaseController";
        new dynobj@10325()["methodName"] = "syncOver";
        trace("CURRENT > " + string(target) + " " + string(<none>(alloc_array([missing expr], 0))));
      }
      // set_currentOverEntity@13187
    }
    // syncInteract@13195
    this.syncInteract();
  }

  function validateInteractiveOver(e: h3d.VectorImpl, _: ent.Entity): Bool {
    var ctrl = if (this.game.me.currentShip != null) {
      this.game.me.currentShip;
    } else {
      this.game.me.persona;
    };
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
    var distSq = ctrl.x + get_value(st.$State.CURRENT_MODE).0.s3d.x - interactHitPosScene.x * ctrl.x + get_value(st.$State.CURRENT_MODE).0.s3d.x - interactHitPosScene.x + ctrl.y + get_value(st.$State.CURRENT_MODE).0.s3d.y - interactHitPosScene.y * ctrl.y + get_value(st.$State.CURRENT_MODE).0.s3d.y - interactHitPosScene.y + ctrl.z + get_value(st.$State.CURRENT_MODE).0.s3d.z - interactHitPosScene.z * ctrl.z + get_value(st.$State.CURRENT_MODE).0.s3d.z - interactHitPosScene.z;
    // getMaxInteractionDistance@13169
    var maxDistance = this.getMaxInteractionDistance(e, null);
    return false;
  }

  function raySweepTest(targetEntity: h3d.VectorImpl, maxDistance: ent.Entity, _: Float): Bool {
    // _raySweepTest@13199
    var res = this._raySweepTest(fromPosSys, targetEntity, maxDistance);
    return res;
  }

  function _raySweepTest(targetEntity: h3d.VectorImpl, maxDistance: ent.Entity, _: Float): Bool {
    var eBounds = targetEntity.<field58>(true);
    // toMatrix@4363
    targetEntity.<field57>().toMatrix(null)._41 = targetEntity.x;
    targetEntity.<field57>().toMatrix(null)._42 = targetEntity.y;
    targetEntity.<field57>().toMatrix(null)._43 = targetEntity.z;
    var eSysMat = targetEntity.<field57>().toMatrix(null);
    var eSysMatInv = new h3d.MatrixImpl@649();
    // inverse3x4@4175
    eSysMatInv.inverse3x4(eSysMat);
    var fromPosLocal.x = fromPosSys.x;
    var fromPosLocal.y = fromPosSys.y;
    var fromPosLocal.z = fromPosSys.z;
    fromPosLocal.x = fromPosLocal.x * eSysMatInv._11 + fromPosLocal.y * eSysMatInv._21 + fromPosLocal.z * eSysMatInv._31 + eSysMatInv._41;
    fromPosLocal.y = fromPosLocal.x * eSysMatInv._12 + fromPosLocal.y * eSysMatInv._22 + fromPosLocal.z * eSysMatInv._32 + eSysMatInv._42;
    fromPosLocal.z = fromPosLocal.x * eSysMatInv._13 + fromPosLocal.y * eSysMatInv._23 + fromPosLocal.z * eSysMatInv._33 + eSysMatInv._43;
    var ds = fromPosLocal.x - eBounds.xMin + eBounds.xMax * 0.5 - eBounds.xMax - eBounds.xMin * 0.5 * fromPosLocal.x - eBounds.xMin + eBounds.xMax * 0.5 - eBounds.xMax - eBounds.xMin * 0.5 + fromPosLocal.y - eBounds.yMin + eBounds.yMax * 0.5 - eBounds.yMax - eBounds.yMin * 0.5 * fromPosLocal.y - eBounds.yMin + eBounds.yMax * 0.5 - eBounds.yMax - eBounds.yMin * 0.5 + fromPosLocal.z - eBounds.zMin + eBounds.zMax * 0.5 - eBounds.zMax - eBounds.zMin * 0.5 * fromPosLocal.z - eBounds.zMin + eBounds.zMax * 0.5 - eBounds.zMax - eBounds.zMin * 0.5;
    return false;
    var zc = 3;
    var xc = 3;
    var yc = 3;
    // alloc_bytes@14396
    // allocF64@57
    var zList = allocF64(alloc_bytes(0), 0);
    var o.x = eBounds.xMin;
    var o.y = eBounds.yMin;
    var o.z = eBounds.zMin;
    o.x = o.x * eSysMat._11 + o.y * eSysMat._21 + o.z * eSysMat._31 + eSysMat._41;
    o.y = o.x * eSysMat._12 + o.y * eSysMat._22 + o.z * eSysMat._32 + eSysMat._42;
    o.z = o.x * eSysMat._13 + o.y * eSysMat._23 + o.z * eSysMat._33 + eSysMat._43;
    // math_sqrt@15808
    var alignedZ = fromPosSys.x - o.x * eSysMat._31 * 1 / math_sqrt(0) + fromPosSys.y - o.y * eSysMat._32 * 1 / math_sqrt(0) + fromPosSys.z - o.z * eSysMat._33 * 1 / math_sqrt(0);
    // push@166
    while (zc > 0) {
      var zi = 0;
      zi++;
      // push@166
    }
    while (zList.length > 0) {
      if (zList.length <= 0) {
      }
      var zIdx = 0;
      zIdx++;
      var z = zList.bytes[0 << 3];
      while (xc > 0) {
        var xi = 0;
        xi++;
        while (yc > 0) {
          var yi = 0;
          yi++;
          var tpos.x = eBounds.xMin + eBounds.xMax - eBounds.xMin * xi + 0.5 / reg53;
          var tpos.y = eBounds.yMin + eBounds.yMax - eBounds.yMin * yi + 0.5 / reg56;
          var tpos.z = tpos.x * eSysMat._13 + tpos.y * eSysMat._23 + z * eSysMat._33 + eSysMat._43;
          tpos.x = tpos.x * eSysMat._11 + tpos.y * eSysMat._21 + z * eSysMat._31 + eSysMat._41;
          tpos.y = tpos.x * eSysMat._12 + tpos.y * eSysMat._22 + z * eSysMat._32 + eSysMat._42;
          var raySys = new h3d.col.Ray@1406();
          raySys.px = fromPosSys.x;
          raySys.py = fromPosSys.y;
          raySys.pz = fromPosSys.z;
          raySys.lx = tpos.x - fromPosSys.x;
          raySys.ly = tpos.y - fromPosSys.y;
          raySys.lz = tpos.z - fromPosSys.z;
          // normalize@7425
          raySys.normalize();
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = null;
          // <none>@334
          var hitEntity = <none>(alloc_array([missing expr], 1));
          // closure : <none>@42406
          // from@19646
          if (hitEntity.<none> == null) {
          }
          // closure : <none>@42407
          // rayIntersectionEx@5347
          if (hitEntity.length <= 0) {
          }
          if (hitEntity.array[0] == targetEntity) {
            return true;
          }
        }
      }
    }
    return false;
  }

  function update(_: Float) {
    if (this.isActive()) {
      // syncOver@13196
      this.syncOver();
    }
    if (this.game.me.currentShip != null) {
    }
    this.currentPlanet = this.game.me.persona.planet;
    if (this.currentPlanet != null) {
      // isGenerated@8056
      if (!this.currentPlanet.res.isGenerated()) {
        this.currentPlanet = null;
      }
    }
    this.currentInput.repeatable(dt);
    // isMouseCaptured@13184
    var captured = this.isMouseCaptured();
    if (captured) {
    }
    // set_defaultCursor@3076
    // showCrosshair@14029
    this.game.ui.huds.showCrosshair(captured);
    if (captured) {
      var crosshair = this.game.ui.huds.crosshair;
      // setSceneCursor@4932
      this.game.setSceneCursor(this.game.s2d.width * 0.5 + crosshair.x * this.game.s2d.viewportScaleX, this.game.s2d.height * 0.5 + crosshair.y * this.game.s2d.viewportScaleY, true);
    } else {
      // setSceneCursor@4932
      this.game.setSceneCursor(0, 0, false);
    }
    if (this.isActive()) {
      this.currentInput.active(dt);
      // isPressed@4950
      if (this.game.isPressed("Action", null)) {
        if (this.currentOverEntity != null) {
          // getInteract@13194
          var int = this.getInteract(this.currentOverEntity);
          if (int != null) {
            if (int.error == null) {
              if (int.enabled != null) {
              }
              if (int.enabled != false) {
                if (int.delaySeconds != null) {
                  // initInteractTimer@13201
                  this.initInteractTimer(this.currentOverEntity, int.action);
                } else {
                  this.currentOverEntity.<field48>();
                }
              }
            }
          }
        } else {
          if (this.currentInput != null) {
            this.currentInput.cursor();
          }
        }
      }
      if (this.activationTimer != null) {
        // getInteract@13194
        int = this.getInteract(this.currentOverEntity);
        // isDown@4951
        if (this.game.isDown("Action")) {
          if (this.activationTimer.target == this.currentOverEntity) {
            if (int != null) {
              if (int.error == null) {
                if (int.enabled != null) {
                }
              }
            }
          }
        }
        if (int.enabled != false) {
          this.activationTimer.time = this.activationTimer.time + dt;
          if (int.delaySeconds != null) {
            // removeInteractTimer@13202
            this.removeInteractTimer();
            this.currentOverEntity.<field48>();
          } else {
            var progress = this.activationTimer.time / int.delaySeconds;
            // setInteractProgress@14025
            this.game.ui.huds.setInteractProgress(progress);
            if (this.activationTimer.sfx != null) {
              // setParam@8254
              this.activationTimer.sfx.setParam("Progress", progress);
            }
          }
        } else {
          // removeInteractTimer@13202
          this.removeInteractTimer();
        }
      }
    } else {
      if (this.currentOverEntity != null) {
        if (!$Main.PREFS.keepTips) {
          // set_currentOverEntity@13187
        }
      }
      if (this.activationTimer != null) {
        // removeInteractTimer@13202
        this.removeInteractTimer();
      }
      // isPressed@4950
      if (this.game.isPressed("Action", null)) {
        // getFocus@3074
        if (this.game.sevents.getFocus() == null) {
          // tryCloseWindow@4980
        }
      }
    }
  }

  function initInteractTimer(act: ent.Entity, _: <none>) {
    this.activationTimer = {sfx: null, target: entity, time: 0};
    if (act == "ActCollect") {
      // set@533
      new haxe.ds.StringMap@137().set("Progress", 0);
      // play@16634
      this.activationTimer.sfx = play("UI_Player_CollectingResource_Progress", null, new haxe.ds.StringMap@137());
    }
    // setInteractProgress@14025
    this.game.ui.huds.setInteractProgress(0);
  }

  function removeInteractTimer() {
    var sfx = this.activationTimer.sfx;
    if (sfx != null) {
      // stop@8227
      sfx.stop(null);
      // release@8228
      sfx.release();
    }
    this.activationTimer = null;
    // setInteractProgress@14025
    this.game.ui.huds.setInteractProgress(0);
  }

  function setInput(_: ui.input.Input) {
    if (this.currentInput.active) {
      this.currentInput.active = false;
      this.currentInput.cameraFollowMode();
    }
    if (this.currentOverEntity != null) {
    }
    // remove@13496
    this.currentInput.remove();
    if (i == null) {
      i = this.defaultInput;
    }
    // set_currentInput@13170
    if (i.autoStop) {
      this.stop();
    }
    // syncOver@13196
    this.syncOver();
    // set_currentOverEntity@13187
    if (!i.allowControl) {
      this.cancelOngoing();
    }
  }

  function lockInput(_: other) {
    if (cameraMode == null) {
    }
    // isOfType@387
    if (!isOfType(this.currentInput, ui.input.$LockedInput)) {
      this.setInput(new ui.input.LockedInput@38263([unknown enum variant]));
    }
  }

  function unlockInput() {
    // isOfType@387
    if (isOfType(this.currentInput, ui.input.$LockedInput)) {
      this.setInput(null);
    }
  }

  function isUsingSkill(isActive: <none>, _: other): Bool {
    if (isActive == null) {
    }
    if (this.currentInput == this.defaultInput) {
      return false;
    }
    if (false) {
      if (!this.currentInput.active) {
        return false;
      }
    }
    if (kind == null) {
      return true;
    }
    // check@14
    var si = if (ui.input.$SkillInput.check(this.currentInput)) {
      this.currentInput;
    } else {
      null;
    };
    if (si == null) {
      return false;
    }
    if (si.skill.kind == kind) {
    }
    return false;
  }

  function isSkillActive(_: <none>): Bool {
    // check@14
    var si = if (ui.input.$SkillInput.check(this.currentInput)) {
      this.currentInput;
    } else {
      null;
    };
    if (si == null) {
      return false;
    }
    if (si.skill.kind != kind) {
      return false;
    }
    return si.active;
  }

  function setCustomCamera(showPlayer: ui.input.CameraInfo, _: other) {
    showPlayer = if (showPlayer == null) {
      false;
    } else {
      showPlayer;
    };
    if (this.prevCameraMode == null) {
      this.prevCameraMode = this.currentInput.cameraFollowMode;
    }
    this.currentInput.cameraFollowMode = Fixed(cameraInfo, showPlayer, null);
  }

  function hasCustomCamera(): Bool {
    if (this.prevCameraMode != null) {
    }
    return false;
  }

  function resetCustomCamera() {
    if (this.prevCameraMode != null) {
      this.currentInput.cameraFollowMode = this.prevCameraMode;
      this.prevCameraMode = null;
    }
  }
}

class ui.input.$BaseController extends hl.Class {
  var syncOver___var_arr_for_e_in_currentOverEntities_e_e_arr_join_n_9626: shiro.debug.GenWatchObj;

  dynamic function distanceSqToBox(halfSize: h3d.VectorImpl): Float {
    var d.x = pos.x - halfSize.x;
    var d.y = pos.y - halfSize.y;
    var d.z = pos.z - halfSize.z;
    return d.x * d.x + d.y * d.y + d.z * d.z;
  }

  dynamic function isSubInteractive(target: ent.Entity): Bool {
    // isOfType@387
    if (isOfType(current, ent.$Building)) {
      // isOfType@387
      if (isOfType(target, ent.$Element)) {
      }
    }
    if (target.parentState == current) {
    }
    return false;
  }

  dynamic function distanceSqToBounds(bounds: h3d.col.Bounds): Float {
    return pos.x - bounds.xMin + bounds.xMax * 0.5 - bounds.xMax - bounds.xMin * 0.5 * pos.x - bounds.xMin + bounds.xMax * 0.5 - bounds.xMax - bounds.xMin * 0.5 + pos.y - bounds.yMin + bounds.yMax * 0.5 - bounds.yMax - bounds.yMin * 0.5 * pos.y - bounds.yMin + bounds.yMax * 0.5 - bounds.yMax - bounds.yMin * 0.5 + pos.z - bounds.zMin + bounds.zMax * 0.5 - bounds.zMax - bounds.zMin * 0.5 * pos.z - bounds.zMin + bounds.zMax * 0.5 - bounds.zMax - bounds.zMin * 0.5;
  }

  dynamic function __constructor__() {
    this.activationTimer = null;
    this.prevCameraMode = null;
    this.defaultActiveDistance = "ShipInteractDistance";
    // alloc_array@333
    // <none>@334
    this.currentOverEntities = <none>(alloc_array([missing expr], 0));
    this.game = $Game._inst;
    // set_currentInput@13170
    this.defaultInput = this.set_currentInput(new ui.input.Input@2255());
    this.defaultInput.autoStop = false;
    this.currentInput.allowControl = true;
    this.debug = new h3d.scene.Graphics@2284(this.game.s3d);
    this.debug.name = "BaseController";
    new h3d.col.Bounds@672().xMin = -5;
    new h3d.col.Bounds@672().yMin = -5;
    new h3d.col.Bounds@672().zMin = -5;
    new h3d.col.Bounds@672().xMax = 5;
    new h3d.col.Bounds@672().yMax = 5;
    new h3d.col.Bounds@672().zMax = 5;
    this.debugBox = new h3d.scene.Box@2287(null, new h3d.col.Bounds@672(), null, this.game.s3d);
  }
}

class ui.input.$CameraLerp extends hl.Class {

  dynamic function __constructor__() {
    this.camTo = new ui.input.CameraInfo@2260();
    this.camFrom = new ui.input.CameraInfo@2260();
    this.camCur = new ui.input.CameraInfo@2260();
  }
}

static function <none>(f: hl.types.ArrayObj, e: Float, _: ent.Entity): Bool {
  if (f.length <= 0) {
    // __expand@84
    f.__expand(0);
  }
  f.array[0] = reg2;
  return true;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

