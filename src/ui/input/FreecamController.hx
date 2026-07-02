// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$FreecamController extends hl.Class {

  dynamic function __constructor__() {
    this.autoPitch = 0;
    this.autoYaw = 0;
    this.autoDir = new h3d.VectorImpl@664(0, 0, 0);
    this.AUTO_DIR_SCALE = 0.5;
    this.movementSpeed = 10;
    // __constructor__@13221
    __constructor__(this);
  }
}

class ui.input.$FreecamInput extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = true;
    this.skillsVisibility = [unknown enum variant];
    this.autoStop = false;
    this.cancelOnMove = false;
    this.cameraMode = [unknown enum variant];
    this.cameraFollowMode = [unknown enum variant];
  }
}

class ui.input.FreecamController extends ui.input.MouseCapturedController {
  var camInfo: ui.input.CameraInfo;
  var lateCamInfo: ui.input.CameraInfo;
  var deltaMouseX: Float;
  var deltaMouseY: Float;
  var deltaMouseWheel: Float;
  var movementSpeed: Float;
  var yaw: Float;
  var pitch: Float;
  var refBasis: h3d.MatrixImpl;
  var AUTO_DIR_SCALE: Float;
  var autoDir: h3d.VectorImpl;
  var autoYaw: Float;
  var autoPitch: Float;

  static function __constructor__(_: ui.input.FreecamController) {
    this.autoPitch = 0;
    this.autoYaw = 0;
    this.autoDir = new h3d.VectorImpl@664(0, 0, 0);
    this.AUTO_DIR_SCALE = 0.5;
    this.movementSpeed = 10;
    // __constructor__@13221
    __constructor__(this);
  }

  function showIndoor(): Bool {
    switch (this.game.me.persona.location.constructorIndex) {
      default:
        return false;
        return true;
        return true;
    }
  }

  function setCurrent() {
    // setCurrent@13215
    this.setCurrent();
    if (this.game.me.persona.location.constructorIndex == 2) {
      var p = this.game.me.persona.location.0;
      if (p.planetObj != null) {
        // walking@7362
        p.planetObj.walking(true);
      }
    }
  }

  function release() {
    // release@13182
    this.release();
    if (this.game.me.persona.obj != null) {
      this.game.me.persona.obj.flags = this.game.me.persona.obj.flags || 2;
    }
  }

  function update(_: Float) {
    // update@13218
    this.update(dt);
    dt = hxd.$Timer.dt;
    // set_currentInput@13170
    this.defaultInput = this.set_currentInput(new ui.input.FreecamInput@38359());
    if (this.game.me.persona.obj != null) {
      if (!$Main.PREFS.hidePlayer) {
        this.game.me.persona.obj.flags = this.game.me.persona.obj.flags || 2;
      } else {
        this.game.me.persona.obj.flags = this.game.me.persona.obj.flags && 2 ^ -1;
      }
    }
    var refEntity = if (this.game.me.currentShip != null) {
      this.game.me.currentShip;
    } else {
      this.game.me.persona;
    };
    var camera = this.game.s3d.camera;
    if (this.camInfo == null) {
      // getRotation@8738
      // toMatrix@4363
      refEntity.getRotation().toMatrix(null)._41 = refEntity.x;
      refEntity.getRotation().toMatrix(null)._42 = refEntity.y;
      refEntity.getRotation().toMatrix(null)._43 = refEntity.z;
      this.refBasis = refEntity.getRotation().toMatrix(null);
      this.camInfo = new ui.input.CameraInfo@2260();
      // loadFromCamera@13354
      this.camInfo.loadFromCamera(camera, true);
      this.camInfo.position = new h3d.VectorImpl@664(camera.pos.x - this.game.s3d.x - refEntity.x, camera.pos.y - this.game.s3d.y - refEntity.y, camera.pos.z - this.game.s3d.z - refEntity.z);
      // toMatrix@4363
      var startMat = this.camInfo.rotation.toMatrix(null);
    } else {
      // math_sqrt@15808
    }
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    var yawDir.x = startMat._11 * 1 / math_sqrt(0) * this.refBasis._11 * 1 / math_sqrt(0) + startMat._12 * 1 / math_sqrt(0) * this.refBasis._12 * 1 / math_sqrt(0) + startMat._13 * 1 / math_sqrt(0) * this.refBasis._13 * 1 / math_sqrt(0) * 1 / math_sqrt(0);
    var yawDir.y = startMat._11 * 1 / math_sqrt(0) * this.refBasis._21 * 1 / math_sqrt(0) + startMat._12 * 1 / math_sqrt(0) * this.refBasis._22 * 1 / math_sqrt(0) + startMat._13 * 1 / math_sqrt(0) * this.refBasis._23 * 1 / math_sqrt(0) * 1 / math_sqrt(0);
    // math_atan2@16707
    this.yaw = math_atan2(yawDir.y, yawDir.x);
    // math_sqrt@15808
    // math_sqrt@15808
    var pitchSine = startMat._11 * 1 / math_sqrt(0) * this.refBasis._31 * 1 / math_sqrt(0) + startMat._12 * 1 / math_sqrt(0) * this.refBasis._32 * 1 / math_sqrt(0) + startMat._13 * 1 / math_sqrt(0) * this.refBasis._33 * 1 / math_sqrt(0);
    // math_asin@16706
    this.pitch = math_asin(-pitchSine);
    // centerScenePosition@13360
    centerScenePosition(this.game.s3d, refEntity);
    // math_pow@620
    this.movementSpeed = this.movementSpeed * math_pow(1.2, -this.deltaMouseWheel);
    this.deltaMouseWheel = 0;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    // getInputDirection@13220
    var inputDir = this.getInputDirection();
    _this.x = inputDir.dx;
    _this.y = inputDir.dy;
    _this.z = inputDir.dz;
    _this.x = _this.x + this.autoDir.x;
    _this.y = _this.y + this.autoDir.y;
    _this.z = _this.z + this.autoDir.z;
    // toMatrix@4363
    var mat = this.camInfo.rotation.toMatrix(null);
    // math_sqrt@15808
    this.camInfo.position = new h3d.VectorImpl@664(this.camInfo.position.x + mat._11 * 1 / math_sqrt(0) * _this.x * this.movementSpeed * $Main.PREFS.freeCamSpeedX * dt, this.camInfo.position.y + mat._12 * 1 / math_sqrt(0) * _this.x * this.movementSpeed * $Main.PREFS.freeCamSpeedX * dt, this.camInfo.position.z + mat._13 * 1 / math_sqrt(0) * _this.x * this.movementSpeed * $Main.PREFS.freeCamSpeedX * dt);
    // math_sqrt@15808
    this.camInfo.position = new h3d.VectorImpl@664(this.camInfo.position.x + mat._21 * 1 / math_sqrt(0) * _this.y * this.movementSpeed * $Main.PREFS.freeCamSpeedY * dt, this.camInfo.position.y + mat._22 * 1 / math_sqrt(0) * _this.y * this.movementSpeed * $Main.PREFS.freeCamSpeedY * dt, this.camInfo.position.z + mat._23 * 1 / math_sqrt(0) * _this.y * this.movementSpeed * $Main.PREFS.freeCamSpeedY * dt);
    // math_sqrt@15808
    this.camInfo.position = new h3d.VectorImpl@664(this.camInfo.position.x + mat._31 * 1 / math_sqrt(0) * _this.z * this.movementSpeed * $Main.PREFS.freeCamSpeedZ * dt, this.camInfo.position.y + mat._32 * 1 / math_sqrt(0) * _this.z * this.movementSpeed * $Main.PREFS.freeCamSpeedZ * dt, this.camInfo.position.z + mat._33 * 1 / math_sqrt(0) * _this.z * this.movementSpeed * $Main.PREFS.freeCamSpeedZ * dt);
    var degPerPixel = $Main.PREFS.freeCamSens;
    var radPerPixel = degPerPixel * 3.141592653589793 / 180;
    this.yaw = this.yaw + this.deltaMouseX + this.autoYaw * radPerPixel;
    this.pitch = this.pitch + this.deltaMouseY + this.autoPitch * radPerPixel;
    this.deltaMouseX = 0;
    this.deltaMouseY = 0;
    // clone@4182
    var basis = this.refBasis.clone();
    // math_sqrt@15808
    new h3d.VectorImpl@664(basis._31, basis._32, basis._33).x = new h3d.VectorImpl@664(basis._31, basis._32, basis._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._31, basis._32, basis._33).y = new h3d.VectorImpl@664(basis._31, basis._32, basis._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._31, basis._32, basis._33).z = new h3d.VectorImpl@664(basis._31, basis._32, basis._33).z * 1 / math_sqrt(0);
    // rotateAxis@4160
    basis.rotateAxis(new h3d.VectorImpl@664(basis._31, basis._32, basis._33), this.yaw);
    // math_sqrt@15808
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).x = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).y = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).z = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).z * 1 / math_sqrt(0);
    // rotateAxis@4160
    basis.rotateAxis(new h3d.VectorImpl@664(basis._21, basis._22, basis._23), this.pitch);
    // initRotateMatrix@4349
    this.camInfo.rotation.initRotateMatrix(basis);
    if (this.lateCamInfo == null) {
      // clone@13359
      this.lateCamInfo = this.camInfo.clone();
    } else {
      // lerpTime@13358
      lerpTime(this.lateCamInfo, this.camInfo, dt, $Main.PREFS.freeCamPosLag, $Main.PREFS.freeCamRotLag);
    }
    this.lateCamInfo.position = new h3d.VectorImpl@664(this.lateCamInfo.position.x + refEntity.x, this.lateCamInfo.position.y + refEntity.y, this.lateCamInfo.position.z + refEntity.z);
    // toCamera@13356
    this.lateCamInfo.toCamera(camera, true);
    this.lateCamInfo.position = new h3d.VectorImpl@664(this.lateCamInfo.position.x - refEntity.x, this.lateCamInfo.position.y - refEntity.y, this.lateCamInfo.position.z - refEntity.z);
  }

  function onRelEvent(_: hxd.Event) {
    // onRelEvent@13185
    this.onRelEvent(e);
    if (e.kind.constructorIndex == 2) {
      this.deltaMouseX = this.deltaMouseX + e.relX;
      this.deltaMouseY = this.deltaMouseY + e.relY;
    }
  }

  function onEvent(_: hxd.Event): Bool {
    // onEvent@13216
    if (!this.onEvent(e)) {
      return false;
    }
    switch (e.kind.constructorIndex) {
      case 5:
        this.deltaMouseWheel = e.wheelDelta;
      case 8:
        switch (e.keyCode) {
          case 33:
            this.autoDir.z = this.autoDir.z + this.AUTO_DIR_SCALE;
          case 34:
            this.autoDir.z = this.autoDir.z - this.AUTO_DIR_SCALE;
          case 97:
            this.autoYaw = this.autoYaw - this.AUTO_DIR_SCALE;
          case 98:
            this.autoDir.x = this.autoDir.x - this.AUTO_DIR_SCALE;
          case 99:
            this.autoYaw = this.autoYaw + this.AUTO_DIR_SCALE;
          case 100:
            this.autoDir.y = this.autoDir.y - this.AUTO_DIR_SCALE;
          case 101:
            this.autoDir.x = 0;
            this.autoDir.y = 0;
            this.autoDir.z = 0;
            this.autoPitch = 0;
            this.autoYaw = 0;
          case 102:
            this.autoDir.y = this.autoDir.y + this.AUTO_DIR_SCALE;
          case 103:
            this.autoPitch = this.autoPitch - this.AUTO_DIR_SCALE;
          case 104:
            this.autoDir.x = this.autoDir.x + this.AUTO_DIR_SCALE;
          case 105:
            this.autoPitch = this.autoPitch + this.AUTO_DIR_SCALE;
        }
    }
    return true;
  }
}

class ui.input.FreecamInput extends ui.input.Input {

  static function __constructor__(_: ui.input.FreecamInput) {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = true;
    this.skillsVisibility = [unknown enum variant];
    this.autoStop = false;
    this.cancelOnMove = false;
    this.cameraMode = [unknown enum variant];
    this.cameraFollowMode = [unknown enum variant];
  }

  function isOverEnabled(_: ent.Entity): Bool {
    return false;
  }
}

