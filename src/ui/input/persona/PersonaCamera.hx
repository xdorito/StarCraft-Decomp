// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.PersonaCamera extends lib.GameAccess {
  var ctrl: ui.input.persona.PersonaController;
  var defaultCam: hrt.prefab.l3d.Camera;
  var crouchCam: hrt.prefab.l3d.Camera;
  var tpsMin: hrt.prefab.Object3D;
  var tpsMax: hrt.prefab.Object3D;
  var tpsMinCamera: hrt.prefab.l3d.Camera;
  var tpsMaxCamera: hrt.prefab.l3d.Camera;
  var wantedZoom: Float;
  var currentZoom: Float;
  var crouchCursor: Float;
  var transitionCursor: Float;
  var currentCameraInfo: ui.input.CameraInfo;
  var crouchCameraInfo: ui.input.CameraInfo;
  var previousCameraFollow: other;
  var transitionZoom: Float;
  var isInTransition: Bool;
  var rotX: Float;
  var rotZ: Float;
  var bobTime: Float;
  var lateSpeedFactor: Float;

  static function __constructor__(ctrl: ui.input.persona.PersonaCamera, _: ui.input.persona.PersonaController) {
    this.isInTransition = false;
    this.transitionZoom = 0;
    this.transitionCursor = 0;
    this.crouchCursor = 0;
    this.currentZoom = 0;
    this.wantedZoom = 0;
    this.ctrl = ctrl;
    // loadCache@11798
    var personaPrefab = get_loader().loadCache("prefabs/persona/personaFPS.prefab", hrt.prefab.$Resource).reloadedVersion();
    // get@4782
    this.defaultCam = personaPrefab.get(hrt.prefab.l3d.$Camera, "defCam");
    // get@4782
    this.crouchCam = personaPrefab.get(hrt.prefab.l3d.$Camera, "crouchCam");
    // get@4782
    this.tpsMin = personaPrefab.get(hrt.prefab.$Object3D, "TPS_MinZoom");
    // get@4782
    this.tpsMinCamera = this.tpsMin.get(hrt.prefab.l3d.$Camera, "Camera");
    // get@4782
    this.tpsMax = personaPrefab.get(hrt.prefab.$Object3D, "TPS_MaxZoom");
    // get@4782
    this.tpsMaxCamera = this.tpsMax.get(hrt.prefab.l3d.$Camera, "Camera");
    this.currentCameraInfo = new ui.input.CameraInfo@2260();
    this.crouchCameraInfo = new ui.input.CameraInfo@2260();
  }

  function get_persona(): ent.Persona {
    return this.ctrl.persona;
  }

  function get_currentInput(): ui.input.Input {
    return this.ctrl.currentInput;
  }

  function updateZoom(_: Float) {
    // isDown@15802
    if (!isDown(16)) {
      if (this.isInTransition) {
        // endTransition@13353
        this.endTransition();
      }
      this.wantedZoom = this.wantedZoom + wheelDelta * $Const.PersonaZoomSpeed;
    }
    this.wantedZoom = this.wantedZoom + wheelDelta * $Const.PersonaZoomSpeed;
  }

  function rotate(dy: Float, _: Float) {
    this.rotX = this.rotX + dx * $Const.CameraRotationTurn * 3.141592653589793 / 180 % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
    this.rotZ = this.rotZ + dy * $Const.CameraRotationTilt * 3.141592653589793 / 180;
  }

  function updateFpsCamera(_: Float) {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ));
    if (this.ctrl.persona.tiltX == 0) {
    }
    if (this.ctrl.persona.tiltY != 0) {
      // multiply@4352
      q.multiply(q, new h3d.Quat@656(this.ctrl.persona.tiltX, this.ctrl.persona.tiltY, 0));
    }
    // getAbsPos@4870
    var m = this.defaultCam.getAbsPos(null);
    // prependRotation@4165
    m.prependRotation(0, this.ctrl.pitch, this.ctrl.ladderYaw);
    // toMatrix@4363
    // multiply@4170
    m.multiply(m, q.toMatrix(null));
    // getShakeMatrix@14193
    // multiply@4170
    m.multiply(m, $Game._inst.shake.getShakeMatrix());
    if ($Main.PREFS.personaCameraBob) {
      var bobHAmpMax = $Const.PersonaFPS_BobHorizontalAmount;
      var bobVAmpMax = $Const.PersonaFPS_BobVerticalAmount;
      var bobRAmpMax = $Const.PersonaFPS_BobRollAmount;
      var bobFreq = 3.141592653589793 * $Const.PersonaFPS_BobFrequency;
      var bobLag = $Const.PersonaFPS_BobLag;
      var maxSpeed = $Const.PersonaRunSpeed;
      // math_sqrt@15808
      var movementSpeed = math_sqrt(this.ctrl.move.x * this.ctrl.move.x + this.ctrl.move.y * this.ctrl.move.y + 0 * 0);
      var speedFactor = movementSpeed / maxSpeed;
    }
    this.lateSpeedFactor = this.lateSpeedFactor + dt / bobLag * speedFactor - this.lateSpeedFactor;
    // getInputDirection@13247
    var input = this.ctrl.getInputDirection();
    // isNearlyZero@17607
    if (isNearlyZero(input.dx, null)) {
      // isNearlyZero@17607
      if (isNearlyZero(input.dy, null)) {
        if (this.lateSpeedFactor != 0) {
        }
        if (1 > 0) {
        }
      }
      this.lateSpeedFactor = this.lateSpeedFactor + dt * 10 - dt * 10;
    }
    switch (this.ctrl.persona.location.constructorIndex) {
      default:
        var locationFactor = 1;
      case 1:
        locationFactor = $Const.PersonaFPS_BobFactorInBuilding;
      case 3:
        locationFactor = $Const.PersonaFPS_BobFactorInBuilding;
    }
    var bobHAmp = bobHAmpMax * this.lateSpeedFactor * locationFactor;
    var bobVAmp = bobVAmpMax * this.lateSpeedFactor * locationFactor;
    var bobRAmp = bobRAmpMax * this.lateSpeedFactor * locationFactor;
    this.bobTime = this.bobTime + dt * bobFreq * this.lateSpeedFactor;
    var front = new h3d.VectorImpl@664(m._11, m._12, m._13);
    // math_sqrt@15808
    front.x = front.x * 1 / math_sqrt(0);
    front.y = front.y * 1 / math_sqrt(0);
    front.z = front.z * 1 / math_sqrt(0);
    var right = new h3d.VectorImpl@664(m._21, m._22, m._23);
    // math_sqrt@15808
    right.x = right.x * 1 / math_sqrt(0);
    right.y = right.y * 1 / math_sqrt(0);
    right.z = right.z * 1 / math_sqrt(0);
    var up = new h3d.VectorImpl@664(m._31, m._32, m._33);
    // math_sqrt@15808
    up.x = up.x * 1 / math_sqrt(0);
    up.y = up.y * 1 / math_sqrt(0);
    up.z = up.z * 1 / math_sqrt(0);
    // math_sin@16701
    // rotateAxis@4160
    m.rotateAxis(up, math_sin(this.bobTime) * bobHAmp);
    // math_sin@16701
    // rotateAxis@4160
    m.rotateAxis(right, math_sin(this.bobTime * 2) * bobVAmp);
    // math_sin@16701
    // rotateAxis@4160
    m.rotateAxis(front, math_sin(this.bobTime) * bobRAmp);
    // getPitchOffset@13345
    this.currentCameraInfo.position = new h3d.VectorImpl@664(this.ctrl.persona.x + m._41 + this.getPitchOffset().x, this.ctrl.persona.y + m._42 + this.getPitchOffset().y, this.ctrl.persona.z + m._43 + this.getPitchOffset().z);
    // initRotateMatrix@4349
    this.currentCameraInfo.rotation.initRotateMatrix(m);
    this.currentCameraInfo.fov = this.defaultCam.fovY;
    this.currentCameraInfo.far = this.defaultCam.zFar;
    this.currentCameraInfo.near = this.defaultCam.zNear;
    if (this.crouchCursor != 0) {
      // updateCrouchCamera@13346
      this.updateCrouchCamera();
    }
    // lerp@13357
    this.currentCameraInfo.lerp(this.crouchCameraInfo, this.crouchCursor, null);
  }

  function getPitchOffset(): h3d.VectorImpl {
    if (this.ctrl.ladderBody != null) {
      return new h3d.VectorImpl@664(0, 0, 0);
    }
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ));
    if (this.ctrl.persona.tiltX == 0) {
    }
    if (this.ctrl.persona.tiltY != 0) {
      // multiply@4352
      q.multiply(q, new h3d.Quat@656(this.ctrl.persona.tiltX, this.ctrl.persona.tiltY, 0));
    }
    var k = 0;
    k = 1;
    k = this.ctrl.pitch / 1.5707963267948966;
    // math_sqrt@15808
    var dir.x = 1 - 2 * q.y * q.y + q.z * q.z * 1 / math_sqrt(0);
    var dir.y = 2 * q.x * q.y + q.z * q.w * 1 / math_sqrt(0);
    var dir.z = 2 * q.x * q.z - q.y * q.w * 1 / math_sqrt(0);
    var pitchPosition = new h3d.VectorImpl@664(0, 0, 0);
    pitchPosition.x = dir.x;
    pitchPosition.y = dir.y;
    pitchPosition.z = dir.z;
    pitchPosition.x = pitchPosition.x * k * $Const.PersonaFPS_PitchOffset;
    pitchPosition.y = pitchPosition.y * k * $Const.PersonaFPS_PitchOffset;
    pitchPosition.z = pitchPosition.z * k * $Const.PersonaFPS_PitchOffset;
    return pitchPosition;
  }

  function updateCrouchCamera() {
    // getAbsPos@4870
    var m = this.crouchCam.getAbsPos(null);
    if (this.ctrl.persona.tiltX == 0) {
    }
    if (this.ctrl.persona.tiltY != 0) {
      // multiply@4352
      new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)), new h3d.Quat@656(this.ctrl.persona.tiltX, this.ctrl.persona.tiltY, 0));
    }
    // toMatrix@4363
    // multiply@4170
    m.multiply(m, new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).toMatrix(null));
    // getPitchOffset@13345
    this.crouchCameraInfo.position = new h3d.VectorImpl@664(this.ctrl.persona.x + m._41 + this.getPitchOffset().x, this.ctrl.persona.y + m._42 + this.getPitchOffset().y, this.ctrl.persona.z + m._43 + this.getPitchOffset().z);
    this.crouchCameraInfo.rotation = this.currentCameraInfo.rotation;
    this.crouchCameraInfo.fov = this.crouchCam.fovY;
    this.crouchCameraInfo.far = this.crouchCam.zFar;
    this.crouchCameraInfo.near = this.crouchCam.zNear;
  }

  function updateTpsCamera() {
    if (this.ctrl.persona.tiltX == 0) {
    }
    if (this.ctrl.persona.tiltY != 0) {
      // multiply@4352
      new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)), new h3d.Quat@656(this.ctrl.persona.tiltX, this.ctrl.persona.tiltY, 0));
    }
    // toMatrix@4363
    var cameraMatrix = new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).toMatrix(null);
    // prependRotation@4165
    cameraMatrix.prependRotation(0, this.ctrl.pitch, this.ctrl.ladderYaw);
    // getShakeMatrix@14193
    // multiply@4170
    cameraMatrix.multiply(cameraMatrix, $Game._inst.shake.getShakeMatrix());
    var camOffsetMin = new h3d.VectorImpl@664(this.tpsMinCamera.x, this.tpsMinCamera.y, this.tpsMinCamera.z);
    var camOffsetMax = new h3d.VectorImpl@664(this.tpsMaxCamera.x, this.tpsMaxCamera.y, this.tpsMaxCamera.z);
    // interpolate3D@22906
    var cameraOffset = interpolate3D(camOffsetMin, camOffsetMax, this.currentZoom);
    cameraOffset.x = cameraOffset.x * cameraMatrix._11 + cameraOffset.y * cameraMatrix._21 + cameraOffset.z * cameraMatrix._31;
    cameraOffset.y = cameraOffset.x * cameraMatrix._12 + cameraOffset.y * cameraMatrix._22 + cameraOffset.z * cameraMatrix._32;
    cameraOffset.z = cameraOffset.x * cameraMatrix._13 + cameraOffset.y * cameraMatrix._23 + cameraOffset.z * cameraMatrix._33;
    // getTransform@4867
    var headMin = new h3d.VectorImpl@664(0, 0, 0);
    headMin.x = this.tpsMin.getTransform(null)._41;
    headMin.y = this.tpsMin.getTransform(null)._42;
    headMin.z = this.tpsMin.getTransform(null)._43;
    // getTransform@4867
    var headMax = new h3d.VectorImpl@664(0, 0, 0);
    headMax.x = this.tpsMax.getTransform(null)._41;
    headMax.y = this.tpsMax.getTransform(null)._42;
    headMax.z = this.tpsMax.getTransform(null)._43;
    // interpolate3D@22906
    var headOffset = interpolate3D(headMin, headMax, this.currentZoom);
    if (this.ctrl.persona.tiltX == 0) {
    }
    if (this.ctrl.persona.tiltY != 0) {
      // multiply@4352
      new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)), new h3d.Quat@656(this.ctrl.persona.tiltX, this.ctrl.persona.tiltY, 0));
    }
    // toMatrix@4363
    var personaMatrix = new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).toMatrix(null);
    var lookAtPos.x = this.ctrl.persona.x + headOffset.x * personaMatrix._11 + headOffset.y * personaMatrix._21 + headOffset.z * personaMatrix._31 + personaMatrix._41;
    var lookAtPos.y = this.ctrl.persona.y + headOffset.x * personaMatrix._12 + headOffset.y * personaMatrix._22 + headOffset.z * personaMatrix._32 + personaMatrix._42;
    var lookAtPos.z = this.ctrl.persona.z + headOffset.x * personaMatrix._13 + headOffset.y * personaMatrix._23 + headOffset.z * personaMatrix._33 + personaMatrix._43;
    var camPos = new h3d.VectorImpl@664(lookAtPos.x + cameraOffset.x, lookAtPos.y + cameraOffset.y, lookAtPos.z + cameraOffset.z);
    var camTarget.x = camPos.x - cameraOffset.x;
    var camTarget.y = camPos.y - cameraOffset.y;
    var camTarget.z = camPos.z - cameraOffset.z;
    this.currentCameraInfo.position = camPos;
    if (this.ctrl.persona.tiltX == 0) {
    }
    if (this.ctrl.persona.tiltY != 0) {
      // multiply@4352
      new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)), new h3d.Quat@656(this.ctrl.persona.tiltX, this.ctrl.persona.tiltY, 0));
    }
    // initDirection@4347
    this.currentCameraInfo.rotation.initDirection(new h3d.VectorImpl@664(camTarget.x - camPos.x, camTarget.y - camPos.y, camTarget.z - camPos.z), new h3d.VectorImpl@664(2 * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).x * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).z + new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).y * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).w, 2 * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).y * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).z - new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).x * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).w, 1 - 2 * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).x * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).x + new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).y * new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).y));
    this.currentCameraInfo.fov = this.tpsMinCamera.fovY + this.currentZoom * this.tpsMaxCamera.fovY - this.tpsMinCamera.fovY;
    this.currentCameraInfo.far = this.tpsMinCamera.zFar + this.currentZoom * this.tpsMaxCamera.zFar - this.tpsMinCamera.zFar;
    this.currentCameraInfo.near = this.tpsMinCamera.zNear + this.currentZoom * this.tpsMaxCamera.zNear - this.tpsMinCamera.zNear;
  }

  function updateFreezeCam(_: Float) {
    var dmax = $Const.PersonaFreezeCamDistance;
    var distSq = this.ctrl.persona.x - this.currentCameraInfo.position.x * this.ctrl.persona.x - this.currentCameraInfo.position.x + this.ctrl.persona.y - this.currentCameraInfo.position.y * this.ctrl.persona.y - this.currentCameraInfo.position.y + this.ctrl.persona.z - this.currentCameraInfo.position.z * this.ctrl.persona.z - this.currentCameraInfo.position.z;
    // updateFpsCamera@13344
    this.updateFpsCamera(dt);
    this.currentCameraInfo.fov = this.defaultCam.fovY;
    this.currentCameraInfo.far = this.defaultCam.zFar;
    this.currentCameraInfo.near = this.defaultCam.zNear;
  }

  function updateLongitudinalCamera(radius: Float, height: Float, targetHeight: Float, transitionSpeed: Float, _: Float) {
    var pPos.x = this.ctrl.persona.x;
    var pPos.y = this.ctrl.persona.y;
    var pPos.z = this.ctrl.persona.z;
    if (this.ctrl.persona.tiltX == 0) {
    }
    if (this.ctrl.persona.tiltY != 0) {
      // multiply@4352
      new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)), new h3d.Quat@656(this.ctrl.persona.tiltX, this.ctrl.persona.tiltY, 0));
    }
    // toMatrix@4363
    var pRotM = new h3d.Quat@656(new h3d.VectorImpl@664(this.ctrl.persona.rotateX, this.ctrl.persona.rotateY, this.ctrl.persona.rotateZ), new h3d.VectorImpl@664(this.ctrl.persona.rotateUpX, this.ctrl.persona.rotateUpY, this.ctrl.persona.rotateUpZ)).toMatrix(null);
    var up = new h3d.VectorImpl@664(pRotM._31, pRotM._32, pRotM._33);
    // math_sqrt@15808
    up.x = up.x * 1 / math_sqrt(0);
    up.y = up.y * 1 / math_sqrt(0);
    up.z = up.z * 1 / math_sqrt(0);
    // math_cos@16700
    var _this.x = radius * math_cos(this.rotX);
    // math_sin@16701
    var _this.y = radius * math_sin(this.rotX);
    _this.x = _this.x * pRotM._11 + _this.y * pRotM._21 + height * pRotM._31;
    _this.y = _this.x * pRotM._12 + _this.y * pRotM._22 + height * pRotM._32;
    var _this.z = _this.x * pRotM._13 + _this.y * pRotM._23 + height * pRotM._33;
    var camPos = new h3d.VectorImpl@664(pPos.x + _this.x, pPos.y + _this.y, pPos.z + _this.z);
    var camTarget.x = pPos.x + up.x * targetHeight;
    var camTarget.y = pPos.y + up.y * targetHeight;
    var camTarget.z = pPos.z + up.z * targetHeight;
    var cInfo = new ui.input.CameraInfo@2260();
    cInfo.position = camPos;
    // initDirection@4347
    cInfo.rotation.initDirection(new h3d.VectorImpl@664(camTarget.x - camPos.x, camTarget.y - camPos.y, camTarget.z - camPos.z), up);
    cInfo.fov = this.tpsMinCamera.fovY;
    cInfo.far = this.tpsMinCamera.zFar;
    cInfo.near = this.tpsMinCamera.zNear;
    // math_pow@620
    this.transitionCursor = this.transitionCursor + 1 - math_pow(1 - transitionSpeed, dt * hxd.$Timer.wantedFPS) * 1 - this.transitionCursor;
    // lerp@13357
    this.currentCameraInfo.lerp(cInfo, this.transitionCursor, null);
  }

  function update(_: Float) {
    if (this.ctrl.currentInput.cameraMode == [unknown enum variant]) {
      return;
    }
    // centerScenePosition@13360
    centerScenePosition($Game._inst.s3d, this.ctrl.persona);
    if (this.ctrl.currentInput.cameraFollowMode != this.previousCameraFollow) {
      this.transitionCursor = 0;
      // startTransition@13351
      this.startTransition();
    }
    if (this.isInTransition) {
      // updateTransition@13352
      this.updateTransition(dt);
    }
    if ($Main.PREFS.freezeCam) {
      // updateFreezeCam@13348
      this.updateFreezeCam(dt);
    } else {
      switch (this.ctrl.currentInput.cameraFollowMode.constructorIndex) {
        case 0:
          var crouchTarget = if (this.ctrl.isCrouching) {
            1;
          } else {
            crouchTarget = $Const.PersonaCrouchAttemptCamMagnitude;
            0;
          };
          // math_pow@620
          this.crouchCursor = this.crouchCursor + 1 - math_pow($Const.PersonaCrouchCamAdjust, dt * hxd.$Timer.wantedFPS) * crouchTarget - this.crouchCursor;
          // updateFpsCamera@13344
          this.updateFpsCamera(dt);
        case 1:
          // math_pow@620
          this.currentZoom = this.currentZoom + 1 - math_pow($Const.CameraRotationLag, dt * hxd.$Timer.wantedFPS) * this.wantedZoom - this.currentZoom;
          // updateTpsCamera@13347
          this.updateTpsCamera();
        case 2:
          var cInfo = this.ctrl.currentInput.cameraFollowMode.0;
          var speed = this.ctrl.currentInput.cameraFollowMode.2;
          if (speed != null) {
          }
          // math_pow@620
          this.transitionCursor = this.crouchCursor + 1 - math_pow(1 - $Const.FixedCameraTransitionLag, dt * hxd.$Timer.wantedFPS) * 1 - this.crouchCursor;
          // lerp@13357
          this.currentCameraInfo.lerp(cInfo, this.transitionCursor, null);
        case 3:
          var radius = this.ctrl.currentInput.cameraFollowMode.0;
          var height = this.ctrl.currentInput.cameraFollowMode.1;
          var tHeight = this.ctrl.currentInput.cameraFollowMode.2;
          speed = this.ctrl.currentInput.cameraFollowMode.3;
          // updateLongitudinalCamera@13349
          updateLongitudinalCamera(this, dt, radius, height, tHeight, speed);
      }
    }
    if (this.ctrl.currentInput.cameraFollowMode.constructorIndex == 2) {
    }
    if (this.ctrl.currentInput.cameraFollowMode.1 != false) {
    }
    if (!$Main.PREFS.hidePlayer) {
    }
    if (this.ctrl.persona.obj != null) {
      if (false) {
        this.ctrl.persona.obj.flags = this.ctrl.persona.obj.flags || 2;
      } else {
        this.ctrl.persona.obj.flags = this.ctrl.persona.obj.flags && 2 ^ -1;
      }
    }
    // toCamera@13356
    this.currentCameraInfo.toCamera($Game._inst.s3d.camera, true);
  }

  function startTransition() {
    if (this.previousCameraFollow == [unknown enum variant]) {
    }
    if (this.ctrl.currentInput.cameraFollowMode == [unknown enum variant]) {
      this.isInTransition = true;
    } else {
      // endTransition@13353
      this.endTransition();
    }
    this.currentZoom = 0;
    this.wantedZoom = 0;
    this.previousCameraFollow = this.ctrl.currentInput.cameraFollowMode;
  }

  function updateTransition(_: Float) {
    var speed = $Const.PersonaTransitionZoomSpeed;
    this.transitionZoom = this.transitionZoom + dt * speed;
    this.wantedZoom = this.wantedZoom + dt * speed;
    // get_killed@10002
    if (this.ctrl.persona.get_killed()) {
      // endTransition@13353
      this.endTransition();
    } else {
      // endTransition@13353
      this.endTransition();
    }
  }

  function endTransition() {
    this.isInTransition = false;
    this.transitionZoom = 0;
  }
}

class ui.input.persona.$PersonaCamera extends hl.Class {

  dynamic function __constructor__(_: ui.input.persona.PersonaController) {
    this.isInTransition = false;
    this.transitionZoom = 0;
    this.transitionCursor = 0;
    this.crouchCursor = 0;
    this.currentZoom = 0;
    this.wantedZoom = 0;
    this.ctrl = ctrl;
    // loadCache@11798
    var personaPrefab = get_loader().loadCache("prefabs/persona/personaFPS.prefab", hrt.prefab.$Resource).reloadedVersion();
    // get@4782
    this.defaultCam = personaPrefab.get(hrt.prefab.l3d.$Camera, "defCam");
    // get@4782
    this.crouchCam = personaPrefab.get(hrt.prefab.l3d.$Camera, "crouchCam");
    // get@4782
    this.tpsMin = personaPrefab.get(hrt.prefab.$Object3D, "TPS_MinZoom");
    // get@4782
    this.tpsMinCamera = this.tpsMin.get(hrt.prefab.l3d.$Camera, "Camera");
    // get@4782
    this.tpsMax = personaPrefab.get(hrt.prefab.$Object3D, "TPS_MaxZoom");
    // get@4782
    this.tpsMaxCamera = this.tpsMax.get(hrt.prefab.l3d.$Camera, "Camera");
    this.currentCameraInfo = new ui.input.CameraInfo@2260();
    this.crouchCameraInfo = new ui.input.CameraInfo@2260();
  }
}

