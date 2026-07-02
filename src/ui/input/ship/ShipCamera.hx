// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.ship.ShipCamera {
  var game: Game;
  var ship: ent.Ship;
  var ctrl: ui.input.ship.ShipController;
  var camOffsetPos: h3d.VectorImpl;
  var lateRotate: h3d.Quat;
  var rotX: Float;
  var rotZ: Float;
  var lateRotX: Float;
  var lateRotZ: Float;
  var zoom: Float;
  var lateZoom: Float;
  var lockedMinZoom: other;
  var lateBoost: Float;
  var cockpitLateRot: h3d.Quat;
  var cockpitViewActive: Bool;
  var prevShowInterior: Bool;
  var cockpitTransitionStartPosRel: h3d.VectorImpl;
  var cockpitTransitionStartRot: h3d.Quat;
  var cockpitTransitionStartNear: Float;
  var cockpitTransitionProgress: Float;
  var orbitAdjust: Float;
  var currCamOffset: Float;
  var flyMatrix: h3d.MatrixImpl;
  var orbitMatrix: h3d.MatrixImpl;
  var shipCamInfo: ui.input.CameraInfo;
  var focusTarget: Bool;

  static function __constructor__(ctrl: ui.input.ship.ShipCamera, _: ui.input.ship.ShipController) {
    this.shipCamInfo = new ui.input.CameraInfo@2260();
    this.orbitMatrix = new h3d.MatrixImpl@649();
    this.flyMatrix = new h3d.MatrixImpl@649();
    this.orbitAdjust = -1;
    this.cockpitTransitionProgress = 0;
    this.prevShowInterior = false;
    this.cockpitViewActive = false;
    this.lockedMinZoom = null;
    this.camOffsetPos = new h3d.VectorImpl@664(0, 0, 0);
    this.ctrl = ctrl;
    this.game = $Game._inst;
    this.lateZoom = $Const.CameraDefaultZoom;
    this.zoom = $Const.CameraDefaultZoom;
  }

  function set_ship(_: ent.Ship): ent.Ship {
    this.ship = s;
    // init@13600
    this.init();
    return s;
  }

  function init() {
    // initDefaultMatrices@13601
    this.initDefaultMatrices();
    // reset@13618
    this.reset();
    // update@13608
    this.update(0);
  }

  function initDefaultMatrices() {
    // closure : <none>@42633
    var calcMatOffsets = this.<none>;
    var flyMatOffsets = calcMatOffsets($Const.CameraFlyOffsetZ);
    // initTranslation@4153
    this.flyMatrix.initTranslation(flyMatOffsets.x, 0, flyMatOffsets.z);
    var orbitMatOffsets = calcMatOffsets(null);
    // initTranslation@4153
    this.orbitMatrix.initTranslation(orbitMatOffsets.x, 0, orbitMatOffsets.z);
    // rotate@4159
    this.orbitMatrix.rotate(0, $Const.CameraOrbitRotationY * 3.141592653589793 / 180, 0);
  }

  function updateFocusCamera(_: Float) {
    // math_pow@620
    this.lateRotX = this.lateRotX + reg6 + 6.283185307179586 * 1 - math_pow($Const.CameraRotationLag, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    this.lateRotZ = this.lateRotZ + reg12 + 6.283185307179586 * 1 - math_pow($Const.CameraRotationLag, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    this.lateZoom = this.lateZoom + 1 - math_pow($Const.CameraZoomLag, dt * hxd.$Timer.wantedFPS) * this.zoom - this.lateZoom;
    // clone@4182
    var def = this.orbitMatrix.clone();
    // rotate@4159
    def.rotate(0, this.lateRotZ, this.lateRotX);
    var front.x = def._11;
    var front.y = def._12;
    var front.z = def._13;
    // math_sqrt@15808
    front.x = front.x * 1 / math_sqrt(0);
    front.y = front.y * 1 / math_sqrt(0);
    front.z = front.z * 1 / math_sqrt(0);
    // centerScenePosition@13360
    centerScenePosition(this.game.s3d, this.ship._targetLock);
    var cam = this.game.s3d.camera;
    cam.pos.x = this.ship._targetLock.x + def._41 * 1 / this.lateZoom + this.game.s3d.x;
    cam.pos.y = this.ship._targetLock.y + def._42 * 1 / this.lateZoom + this.game.s3d.y;
    cam.pos.z = this.ship._targetLock.z + def._43 * 1 / this.lateZoom + this.game.s3d.z;
    cam.up.x = 0;
    cam.up.y = 0;
    cam.up.z = 1;
    cam.target.x = cam.pos.x + front.x;
    cam.target.y = cam.pos.y + front.y;
    cam.target.z = cam.pos.z + front.z;
    cam.fovY = $Const.CameraFov + this.lateZoom - 1 * $Const.CameraFovAdjustZoom;
    cam.zNear = $Const.CameraNear / this.lateZoom;
    cam.zFar = $Const.CameraFar;
  }

  function updateShipCamera(_: Float) {
    // updateOrbitCamera@13605
    this.updateOrbitCamera(dt);
    if (this.lockedMinZoom != null) {
      if (this.lockedMinZoom.restore) {
        // math_pow@620
        this.zoom = this.zoom + 1 - math_pow(1 - $Const.CameraOrbitZoomTransitionSpeed, dt * hxd.$Timer.wantedFPS) * this.lockedMinZoom.saved - this.zoom;
      } else {
        this.lockedMinZoom = null;
      }
    } else {
      // math_pow@620
      this.zoom = this.zoom + 1 - math_pow(1 - $Const.CameraOrbitZoomTransitionSpeed, dt * hxd.$Timer.wantedFPS) * this.lockedMinZoom.min - this.zoom;
    }
    // updateUpRotation@13606
    var qt = this.updateUpRotation(dt);
    var targetCamOrbit = 1 - this.ship.maxSpeed * this.ship.thrust / $Const.ShipOrientSlowDownLimit;
    if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
      }
    }
    if (true) {
      targetCamOrbit = 0;
    }
    this.orbitAdjust = targetCamOrbit;
    if (this.orbitAdjust != targetCamOrbit) {
    }
    if (1 > 0) {
    }
    this.orbitAdjust = this.orbitAdjust + dt / $Const.CameraOrbitTransitionDuration * this.ship.thrust - dt / $Const.CameraOrbitTransitionDuration * this.ship.thrust;
    // math_pow@620
    this.lateRotX = this.lateRotX + reg26 + 6.283185307179586 * 1 - math_pow($Const.CameraRotationLag, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    this.lateRotZ = this.lateRotZ + reg30 + 6.283185307179586 * 1 - math_pow($Const.CameraRotationLag, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    this.lateZoom = this.lateZoom + 1 - math_pow($Const.CameraZoomLag, dt * hxd.$Timer.wantedFPS) * this.zoom - this.lateZoom;
    if (this.ship.planet != null) {
    }
    if (!this.ship.planet.<field92>()) {
    } else {
      // math_pow@620
    }
    this.lateBoost = this.lateBoost * math_pow($Const.CameraBoostLag, dt * hxd.$Timer.wantedFPS);
    // lerpMatrix@22927
    var def = lerpMatrix(this.flyMatrix, this.orbitMatrix, this.orbitAdjust);
    // rotate@4159
    def.rotate(0, this.lateRotZ, this.lateRotX);
    // toMatrix@4363
    // multiply@4170
    def.multiply(def, new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ)).toMatrix(null));
    // updateOffset@13607
    this.updateOffset(dt);
    var _this.x = this.camOffsetPos.x;
    var _this.y = this.camOffsetPos.y;
    var _this.z = this.camOffsetPos.z;
    // toMatrix@4363
    _this.x = _this.x * qt.toMatrix(null)._11 + _this.y * qt.toMatrix(null)._21 + _this.z * qt.toMatrix(null)._31;
    _this.y = _this.x * qt.toMatrix(null)._12 + _this.y * qt.toMatrix(null)._22 + _this.z * qt.toMatrix(null)._32;
    _this.z = _this.x * qt.toMatrix(null)._13 + _this.y * qt.toMatrix(null)._23 + _this.z * qt.toMatrix(null)._33;
    // centerScenePosition@13360
    centerScenePosition(this.game.s3d, this.ship);
    var front = new h3d.VectorImpl@664(def._11, def._12, def._13);
    // math_sqrt@15808
    front.x = front.x * 1 / math_sqrt(0);
    front.y = front.y * 1 / math_sqrt(0);
    front.z = front.z * 1 / math_sqrt(0);
    // getShakeMatrix@14193
    front.x = front.x * this.game.shake.getShakeMatrix()._11 + front.y * this.game.shake.getShakeMatrix()._21 + front.z * this.game.shake.getShakeMatrix()._31;
    front.y = front.x * this.game.shake.getShakeMatrix()._12 + front.y * this.game.shake.getShakeMatrix()._22 + front.z * this.game.shake.getShakeMatrix()._32;
    front.z = front.x * this.game.shake.getShakeMatrix()._13 + front.y * this.game.shake.getShakeMatrix()._23 + front.z * this.game.shake.getShakeMatrix()._33;
    this.shipCamInfo.position.x = this.ship.x + _this.x + def._41 * 1 / this.lateZoom + this.game.s3d.x;
    this.shipCamInfo.position.y = this.ship.y + _this.y + def._42 * 1 / this.lateZoom + this.game.s3d.y;
    this.shipCamInfo.position.z = this.ship.z + _this.z + def._43 * 1 / this.lateZoom + this.game.s3d.z;
    // initDirection@4347
    this.shipCamInfo.rotation.initDirection(front, new h3d.VectorImpl@664(2 * this.lateRotate.x * this.lateRotate.z + this.lateRotate.y * this.lateRotate.w, 2 * this.lateRotate.y * this.lateRotate.z - this.lateRotate.x * this.lateRotate.w, 1 - 2 * this.lateRotate.x * this.lateRotate.x + this.lateRotate.y * this.lateRotate.y));
    this.shipCamInfo.fov = $Const.CameraFov + this.lateZoom - 1 * $Const.CameraFovAdjustZoom + this.lateBoost * $Const.CameraFovAdjustBoost;
    this.shipCamInfo.near = $Const.CameraNear / this.lateZoom;
    this.shipCamInfo.far = $Const.CameraFar;
  }

  function updateCockpitCamera(_: Float) {
    var cockpitObj = if (this.ship.obj != null) {
      this.ship.obj.cockpitCameraAnchor;
    } else {
      null;
    };
    if (cockpitObj == null) {
      return;
    }
    // updateOrbitCamera@13605
    this.updateOrbitCamera(dt);
    this.rotX = this.rotX;
    this.rotZ = this.rotZ;
    if (!this.ctrl.dragRotate) {
      // math_pow@620
    }
    this.rotX = this.rotX + reg19 + 6.283185307179586 * 1 - math_pow($Const.CockpitCameraDragReleaseLag, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    this.rotZ = this.rotZ + reg23 + 6.283185307179586 * 1 - math_pow($Const.CockpitCameraDragReleaseLag, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    this.lateRotX = this.lateRotX + reg20 + 6.283185307179586 * 1 - math_pow($Const.CameraRotationLag, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    this.lateRotZ = this.lateRotZ + reg25 + 6.283185307179586 * 1 - math_pow($Const.CameraRotationLag, dt * hxd.$Timer.wantedFPS);
    // math_pow@620
    this.lateZoom = this.lateZoom + 1 - math_pow($Const.CameraZoomLag, dt * hxd.$Timer.wantedFPS) * this.zoom - this.lateZoom;
    if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
      }
    } else {
      // math_pow@620
    }
    this.lateBoost = this.lateBoost * math_pow($Const.CameraBoostLag, dt * hxd.$Timer.wantedFPS);
    // centerScenePosition@13360
    centerScenePosition(this.game.s3d, this.ship);
    // getAbsPos@3919
    var cockpitGlobalMatrix = cockpitObj.getAbsPos();
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(cockpitGlobalMatrix._11 * cockpitGlobalMatrix._11 + cockpitGlobalMatrix._12 * cockpitGlobalMatrix._12 + cockpitGlobalMatrix._13 * cockpitGlobalMatrix._13);
    // math_sqrt@15808
    scale.y = math_sqrt(cockpitGlobalMatrix._21 * cockpitGlobalMatrix._21 + cockpitGlobalMatrix._22 * cockpitGlobalMatrix._22 + cockpitGlobalMatrix._23 * cockpitGlobalMatrix._23);
    // math_sqrt@15808
    scale.z = math_sqrt(cockpitGlobalMatrix._31 * cockpitGlobalMatrix._31 + cockpitGlobalMatrix._32 * cockpitGlobalMatrix._32 + cockpitGlobalMatrix._33 * cockpitGlobalMatrix._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    var invScale = new h3d.MatrixImpl@649();
    // initScale@4154
    invScale.initScale(1 / scale.x, 1 / scale.y, 1 / scale.z);
    // multiply@4170
    cockpitGlobalMatrix.multiply(invScale, cockpitGlobalMatrix);
    var posScene = new h3d.VectorImpl@664(0, 0, 0);
    posScene.x = cockpitGlobalMatrix._41;
    posScene.y = cockpitGlobalMatrix._42;
    posScene.z = cockpitGlobalMatrix._43;
    var shipRot = new h3d.Quat@656(null, null, null, null);
    shipRot = new h3d.Quat@656(cockpitGlobalMatrix);
    // updateOffset@13607
    this.updateOffset(dt);
    var _this.x = this.camOffsetPos.x;
    var _this.y = this.camOffsetPos.y;
    var _this.z = this.camOffsetPos.z;
    // toMatrix@4363
    // getInverse@4173
    _this.x = _this.x * shipRot.toMatrix(null).getInverse(null)._11 + _this.y * shipRot.toMatrix(null).getInverse(null)._21 + _this.z * shipRot.toMatrix(null).getInverse(null)._31;
    _this.y = _this.x * shipRot.toMatrix(null).getInverse(null)._12 + _this.y * shipRot.toMatrix(null).getInverse(null)._22 + _this.z * shipRot.toMatrix(null).getInverse(null)._32;
    _this.z = _this.x * shipRot.toMatrix(null).getInverse(null)._13 + _this.y * shipRot.toMatrix(null).getInverse(null)._23 + _this.z * shipRot.toMatrix(null).getInverse(null)._33;
    posScene = new h3d.VectorImpl@664(posScene.x + _this.x * 0.025, posScene.y + _this.y * 0.025, posScene.z + _this.z * 0.025);
    if (this.cockpitLateRot == null) {
      this.cockpitLateRot = shipRot;
    } else {
      // math_pow@620
      var a = 1 - math_pow($Const.CockpitCameraRotationLag, dt * hxd.$Timer.wantedFPS);
      // slerp@4355
      this.cockpitLateRot.slerp(this.cockpitLateRot, shipRot, a);
      // normalize@4350
      this.cockpitLateRot.normalize();
    }
    var orbitRot = new h3d.Quat@656(null, null, null, null);
    orbitRot = new h3d.Quat@656(0, this.lateRotZ, this.lateRotX);
    var finalRot = new h3d.Quat@656(null, null, null, null);
    finalRot = new h3d.Quat@656(this.cockpitLateRot, orbitRot);
    this.shipCamInfo.position.x = posScene.x;
    this.shipCamInfo.position.y = posScene.y;
    this.shipCamInfo.position.z = posScene.z;
    this.shipCamInfo.rotation.x = finalRot.x;
    this.shipCamInfo.rotation.y = finalRot.y;
    this.shipCamInfo.rotation.z = finalRot.z;
    this.shipCamInfo.rotation.w = finalRot.w;
    this.shipCamInfo.fov = $Const.CameraFov + this.lateZoom - 1 * $Const.CameraFovAdjustZoom + this.lateBoost * $Const.CameraFovAdjustBoost;
    this.shipCamInfo.near = $Const.CockpitCameraNear / this.lateZoom;
    this.shipCamInfo.far = $Const.CameraFar;
  }

  function updateOrbitCamera(_: Float) {
    var targetMove = this.ctrl.targetMovementAmount;
    if (this.ship.speedGear > 0) {
      targetMove = targetMove + this.ship.thrust * this.ship.speedGear * $Const.CameraRecalForwardSpeed;
    }
    if (!this.ctrl.dragRotate) {
      // get_hasAutopilot@13512
      if (!this.ctrl.get_hasAutopilot()) {
        // math_sqrt@15808
        var move = math_sqrt(this.ctrl.lateTargetX * this.ctrl.lateTargetX + this.ctrl.lateTargetY * this.ctrl.lateTargetY + 0 * 0) / $Const.ShipControlTargetHudMaxDist;
        var amount = if (this.ship.speedGear != 0) {
          1;
        } else {
          move;
        };
        // math_pow@620
        var total = math_pow($Const.CameraTargetRecalMove, dt * 60 * targetMove * amount);
        this.rotX = this.rotX * total;
        this.rotZ = this.rotZ * total;
      }
    }
    if (this.ship.status.constructorIndex == 0) {
      this.rotX = this.rotX + $Const.DeathCamRotationSpeed * 3.141592653589793 / 180 * dt;
    }
    if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
        var minZoom = $Const.CameraOrbitZoomMin;
        // math_pow@620
        this.zoom = this.zoom + 1 - math_pow(1 - $Const.CameraOrbitZoomTransitionSpeed, dt * hxd.$Timer.wantedFPS) * minZoom - this.zoom;
      }
    }
  }

  function updateUpRotation(_: Float): h3d.Quat {
    var targetUp = new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ);
    if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
        targetUp.x = targetUp.x + this.orbitAdjust * this.ctrl.targetUp.x - targetUp.x;
        targetUp.y = targetUp.y + this.orbitAdjust * this.ctrl.targetUp.y - targetUp.y;
        targetUp.z = targetUp.z + this.orbitAdjust * this.ctrl.targetUp.z - targetUp.z;
      }
    }
    var qt = new h3d.Quat@656(null, null, null, null);
    qt = new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), targetUp);
    var horizonStick = new h3d.Quat@656(null, null, null, null);
    cosAngle = if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
        var pitch = this.ctrl.pitch;
        var cosAngle = 0;
        var max = $Const.MaxPitchForHorizonStickiness;
      }
      2 * pitch / max;
    } else {
      var min = $Const.MinPitchForHorizonStickiness;
      2 * reg33 / min;
    };
    var targetPitch = reg33 * 1 - $Const.MaxHorizonStickiness / 2 * 1 + [missing expr];
    var right.x = this.ship.rotateUpY * this.ship.rotateZ - this.ship.rotateUpZ * this.ship.rotateY;
    var right.y = this.ship.rotateUpZ * this.ship.rotateX - this.ship.rotateUpX * this.ship.rotateZ;
    var right.z = this.ship.rotateUpX * this.ship.rotateY - this.ship.rotateUpY * this.ship.rotateX;
    horizonStick = new h3d.Quat@656(right.x, right.y, right.z, targetPitch - reg33);
    return qt;
  }

  function updateOffset(_: Float) {
    // getMaxSpeed@9082
    var targetSpeed = this.ship.getMaxSpeed();
    var speedAlpha = 2;
    speedAlpha = this.ship.maxSpeed * this.ship.thrust / targetSpeed;
    // easingOutCubic@22912
    speedAlpha = easingOutCubic(speedAlpha, 0, 1, 1);
    var targetElasticity = speedAlpha * $Const.CameraMaxBackwardElasticityOffset * 1;
    this.currCamOffset = this.currCamOffset + targetElasticity - this.currCamOffset * $Const.CameraElasticity * dt;
    var targetTiltOffsetX = -this.ctrl.tiltX * $Const.CameraTiltOffsetX;
    // math_pow@620
    this.camOffsetPos.y = this.camOffsetPos.y + 1 - math_pow(1 - $Const.CameraTiltOffsetSpeed, dt * hxd.$Timer.wantedFPS) * targetTiltOffsetX - this.camOffsetPos.y;
    var targetTiltOffsetY = -this.ctrl.tiltY * $Const.CameraTiltOffsetY;
    // math_pow@620
    this.camOffsetPos.z = this.camOffsetPos.z + 1 - math_pow(1 - $Const.CameraTiltOffsetSpeed, dt * hxd.$Timer.wantedFPS) * targetTiltOffsetY - this.camOffsetPos.z;
    this.camOffsetPos.x = -this.currCamOffset;
    if (0 <= this.ship.speedGear) {
    }
    var shakeAlpha = if (this.ship.braking) {
      speedAlpha;
    } else {
      if (this.ship.speedGear > 0) {
        1 - shakeAlpha;
      } else {
        0;
      };
    };
    if (this.ship.braking) {
      // easingInSine@22909
      // constantShake@14188
      this.game.shake.constantShake("ShipBrake", easingInSine(shakeAlpha, null, null, null));
    } else {
      if (this.ship.speedGear > 0) {
        // easingInSine@22909
        // constantShake@14188
        this.game.shake.constantShake("ShipThrottleUp", easingInSine(shakeAlpha, null, null, null));
      } else {
        if (0 > this.ship.speedGear) {
          // easingInSine@22909
          // constantShake@14188
          this.game.shake.constantShake("ShipThrottleDown", easingInSine(shakeAlpha, null, null, null));
        }
      }
    }
    // getShake@14192
    var shake = this.game.shake.getShake();
    this.camOffsetPos.y = this.camOffsetPos.y + shake.x;
    this.camOffsetPos.z = this.camOffsetPos.z + shake.y;
  }

  function update(_: Float) {
    if (this.focusTarget) {
      if (this.ship._targetLock == null) {
        this.focusTarget = false;
      }
    }
    if (this.focusTarget) {
      if (this.ship._targetLock != null) {
        if (get_isAdmin()) {
          // updateFocusCamera@13602
          this.updateFocusCamera(dt);
          return;
        }
      }
    }
    if (this.cockpitViewActive) {
      // updateCockpitCamera@13604
      this.updateCockpitCamera(dt);
    } else {
      // updateShipCamera@13603
      this.updateShipCamera(dt);
    }
    var a = if (this.cockpitTransitionStartPosRel != null) {
      var duration = $Const.CockpitCameraTransitionDuration;
      this.cockpitTransitionProgress = this.cockpitTransitionProgress + dt / duration;
      0;
    } else {
      a = 1;
      this.cockpitTransitionProgress + dt / duration;
    };
    // math_pow@620
    var aIn = math_pow(a, 2);
    // math_pow@620
    var aOut = 1 - math_pow(1 - a, 2);
    var _this.x = this.shipCamInfo.position.x - this.game.s3d.x;
    var _this.y = this.shipCamInfo.position.y - this.game.s3d.y;
    var _this.z = this.shipCamInfo.position.z - this.game.s3d.z;
    _this.x = this.cockpitTransitionStartPosRel.x + this.ship.x + aOut * _this.x - this.cockpitTransitionStartPosRel.x + this.ship.x;
    _this.y = this.cockpitTransitionStartPosRel.y + this.ship.y + aOut * _this.y - this.cockpitTransitionStartPosRel.y + this.ship.y;
    _this.z = this.cockpitTransitionStartPosRel.z + this.ship.z + aOut * _this.z - this.cockpitTransitionStartPosRel.z + this.ship.z;
    this.shipCamInfo.position.x = _this.x + this.game.s3d.x;
    this.shipCamInfo.position.y = _this.y + this.game.s3d.y;
    this.shipCamInfo.position.z = _this.z + this.game.s3d.z;
    // slerp@4355
    this.shipCamInfo.rotation.slerp(this.cockpitTransitionStartRot, this.shipCamInfo.rotation, aOut);
    if (this.cockpitViewActive) {
    }
    this.shipCamInfo.near = this.cockpitTransitionStartNear + 1 * this.shipCamInfo.near - this.cockpitTransitionStartNear;
    var parts = this.ship.obj.cullingCollider("INTEXT");
    var showInterior = if (parts != null) {
      var threshold = $Const.CockpitViewToggleThreshold;
      if (this.cockpitViewActive) {
        true;
      } else {
        false;
      };
    } else {
      showInterior = true;
      false;
    };
    while (parts.children.length > 0) {
      var i = 0;
      i++;
      if (parts.children.length <= i) {
        var o = null;
      }
      o = parts.children.array[i];
      // indexOf@5
      if (o.name.indexOf("_INT", null) != -1) {
        if (showInterior) {
          o.flags = o.flags || 2;
        }
        o.flags = o.flags && 2 ^ -1;
      }
      // indexOf@5
      if (o.name.indexOf("_EXT", null) != -1) {
        if (!showInterior) {
          o.flags = o.flags || 2;
        }
        o.flags = o.flags && 2 ^ -1;
      }
    }
    if (this.prevShowInterior != showInterior) {
      var shipObj = this.ship.obj;
      if (shipObj.batcher != null) {
        if (shipObj.batcher != null) {
          if (shipObj.batcher.parent != null) {
            // removeChild@3915
            shipObj.batcher.parent.removeChild(shipObj.batcher);
          }
        }
        // batch@23363
        shipObj.batch(shipObj.localBounds);
      }
    }
    this.prevShowInterior = showInterior;
    if (this.ctrl.cameraTransition == null) {
      // toCamera@13356
      this.shipCamInfo.toCamera(this.game.s3d.camera, null);
    } else {
      var t = 0;
      t = 1;
      t = this.ctrl.cameraTransition.timer / this.ctrl.cameraTransition.duration;
      // lerpToCamera@13355
      lerpToCamera(this.shipCamInfo, this.shipCamInfo, this.game.s3d.camera, t, null, null);
    }
  }

  function setConstraint() {
    this.rotX = this.rotX;
    this.rotZ = this.rotZ;
  }

  function rotate(dy: Float, _: Float) {
    var newRotX = this.rotX + dx * $Const.CameraRotationTurn * 3.141592653589793 / 180;
    var newRotZ = this.rotZ + dy * $Const.CameraRotationTilt * 3.141592653589793 / 180;
    if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
        // clone@4182
        var def = this.orbitMatrix.clone();
        // rotate@4159
        def.rotate(0, newRotZ, newRotX);
        // toMatrix@4363
        // multiply@4170
        def.multiply(def, new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ)).toMatrix(null));
        var testPos = new h3d.VectorImpl@664(this.ship.x + def._41 * 1 / this.lateZoom, this.ship.y + def._42 * 1 / this.lateZoom, this.ship.z + def._43 * 1 / this.lateZoom);
        var MIN_GROUND_DIST = 1;
        // getGroundDistance@28974
        return;
      }
    }
    this.rotX = newRotX % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
    if (this.ship.planet != null) {
    }
    if (!this.ship.planet.<field92>()) {
      if (this.ship.planet != null) {
        // rawDistance@5420
        // getOrbitSize@7220
      }
    }
    if (false) {
    }
    if (!this.cockpitViewActive) {
    }
    this.rotZ = newRotZ;
  }

  function lockMinZoom(_: Float) {
    this.lockedMinZoom = {min: min, restore: false, saved: this.zoom};
  }

  function unlockMinZoom() {
    if (this.lockedMinZoom != null) {
      this.lockedMinZoom.restore = true;
    }
  }

  function applyZoom(_: Float) {
    var prevZoom = this.zoom;
    // math_pow@620
    this.zoom = this.zoom * math_pow($Const.CameraZoomFactor, delta);
    var maxZoom = $Const.CameraZoomMax;
    if (this.ship.planet != null) {
    }
    var minZoom = if (!this.ship.planet.<field92>()) {
      $Const.CameraOrbitZoomMin;
    } else {
      $Const.CameraZoomMin;
    };
    // isDown@15802
    if (isDown(17)) {
      if (get_isAdmin()) {
        minZoom = 0.00001;
      }
    }
    if (this.cockpitViewActive) {
    }
    if (false) {
      // setCockpitView@13614
      this.setCockpitView(false);
    } else {
      this.zoom = minZoom;
    }
    if (!this.cockpitViewActive) {
    }
    if (false) {
      // setCockpitView@13614
      this.setCockpitView(true);
    } else {
      this.zoom = maxZoom;
    }
    if (this.lockedMinZoom != null) {
      this.zoom = this.lockedMinZoom.min;
      if (this.lockedMinZoom.restore) {
        this.lockedMinZoom = null;
      }
    }
  }

  function setCockpitView(_: Bool) {
    this.cockpitViewActive = enable;
    if (enable) {
    }
    this.zoom = $Const.CameraZoomMax;
    if (enable) {
      this.cockpitLateRot = null;
    }
    this.cockpitTransitionStartPosRel = new h3d.VectorImpl@664(this.shipCamInfo.position.x - this.game.s3d.x - this.ship.x, this.shipCamInfo.position.y - this.game.s3d.y - this.ship.y, this.shipCamInfo.position.z - this.game.s3d.z - this.ship.z);
    this.cockpitTransitionStartRot = new h3d.Quat@656(this.shipCamInfo.rotation.x, this.shipCamInfo.rotation.y, this.shipCamInfo.rotation.z, this.shipCamInfo.rotation.w);
    this.cockpitTransitionStartNear = this.shipCamInfo.near;
    this.cockpitTransitionProgress = 0;
  }

  function isCockpitViewActive(): Bool {
    return this.cockpitViewActive;
  }

  function hideSeatTemporarily() {
    var duration = $Const.CockpitCameraTransitionDuration;
    // setSeatVisibility@13617
    this.setSeatVisibility(false);
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42634
    // wait@10277
    this.game.globalEvents.wait(duration, (_: other) -> {
      // setSeatVisibility@13617
      reg0.1.setSeatVisibility(reg0.0);
    });
  }

  function setSeatVisibility(_: Bool) {
    var seatAnchor = this.ship.obj.cullingCollider(prefab.$ShipObject.SEAT_ANCHOR_NAME);
    if (seatAnchor == null) {
      return;
    }
    var seat = seatAnchor.parent;
    if (seat == null) {
      return;
    }
    if (v) {
      seat.flags = seat.flags || 2;
    } else {
      seat.flags = seat.flags && 2 ^ -1;
    }
  }

  function reset() {
    this.lateRotate = new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ));
    this.lateRotZ = 0;
    this.rotZ = 0;
    this.lateRotX = 0;
    this.rotX = 0;
    this.lateZoom = $Const.CameraDefaultZoom;
    this.zoom = $Const.CameraDefaultZoom;
  }
}

class ui.input.ship.$ShipCamera extends hl.Class {

  dynamic function __constructor__(_: ui.input.ship.ShipController) {
    this.shipCamInfo = new ui.input.CameraInfo@2260();
    this.orbitMatrix = new h3d.MatrixImpl@649();
    this.flyMatrix = new h3d.MatrixImpl@649();
    this.orbitAdjust = -1;
    this.cockpitTransitionProgress = 0;
    this.prevShowInterior = false;
    this.cockpitViewActive = false;
    this.lockedMinZoom = null;
    this.camOffsetPos = new h3d.VectorImpl@664(0, 0, 0);
    this.ctrl = ctrl;
    this.game = $Game._inst;
    this.lateZoom = $Const.CameraDefaultZoom;
    this.zoom = $Const.CameraDefaultZoom;
  }
}

static function <none>(addOffsetZ: ui.input.ship.ShipCamera, _: other): other {
  addOffsetZ = if (reg1 == null) {
    0;
  } else {
    reg1;
  };
  var fov = addOffsetZ.game.s3d.camera.fovY * 3.141592653589793 / 180;
  var theta1 = fov * $Const.CameraFrontAngleScale + addOffsetZ;
  var theta2 = fov * $Const.CameraBackAngleScale + addOffsetZ;
  var cxsize = addOffsetZ.ship.obj.collideBox.xMax - addOffsetZ.ship.obj.collideBox.xMin;
  var czsize = addOffsetZ.ship.obj.collideBox.zMax - addOffsetZ.ship.obj.collideBox.zMin;
  // math_tan@16703
  // math_tan@16703
  // math_tan@16703
  var offsetX = czsize + cxsize * math_tan(theta1) / math_tan(theta2) - math_tan(theta1);
  // math_tan@16703
  var offsetZ = offsetX * math_tan(theta2) - czsize;
  return {x: -cxsize / 2 + offsetX, z: czsize / 2 + offsetZ};
}

static function <none>(_: other) {
  // setSeatVisibility@13617
  reg0.1.setSeatVisibility(reg0.0);
}

