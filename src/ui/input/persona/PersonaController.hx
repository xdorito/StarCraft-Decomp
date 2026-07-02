// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.PersonaController extends ui.input.MouseCapturedController {
  var persona: ent.Persona;
  var cam: ui.input.persona.PersonaCamera;
  var isWalking: Bool;
  var isJumping: Bool;
  var isJetpacking: Bool;
  var isCrouching: Bool;
  var pitch: Float;
  var ladderYaw: Float;
  var crouchAttemptTime: Float;
  var targetSpeed: Float;
  var deltaYaw: Float;
  var wantedPitch: Float;
  var move: h3d.VectorImpl;
  var letGoLadder: Bool;
  var ladderBody: other;
  var timeSinceFalling: Float;
  var lastLocation: other;
  var elevatorManager: gfx.ElevatorManager;
  var roamingController: ui.input.persona.RoamingController;

  static function __constructor__(_: ui.input.persona.PersonaController) {
    this.lastLocation = [unknown enum variant];
    // __constructor__@13221
    __constructor__(this);
    // set_currentInput@13170
    this.defaultInput = this.set_currentInput(new ui.input.PersonaInput@31939());
    this.cam = new ui.input.persona.PersonaCamera@2325(this);
    this.defaultActiveDistance = "PersonaInteractDistance";
    this.persona = this.game.me.persona;
    this.move = new h3d.VectorImpl@664(0, 0, 0);
  }

  function showIndoor(): Bool {
    switch (this.persona.location.constructorIndex) {
      default:
        return false;
        return true;
        return true;
    }
  }

  function setCurrent() {
    // setCurrent@13215
    this.setCurrent();
    // setType@5337
    this.game.physics.setType(Persona(this.persona));
    // showCrosshair@14029
    this.game.ui.huds.showCrosshair(true);
    this.game.s3d.interactiveOffset = -0.1;
  }

  function releaseLocation(_: other) {
    switch (loc.constructorIndex) {
      case 0:
      case 1:
        var st = loc.0;
        var room = loc.1;
      case 2:
        var p = loc.0;
        if (p.planetObj != null) {
          // getScene@3918
          if (p.planetObj.getScene() != null) {
            // walking@7362
            p.planetObj.walking(false);
          }
        }
      case 3:
        var e = loc.0;
        // clientLeave@9600
        e.clientLeave();
        // onLeaveInstance@13226
        this.onLeaveInstance();
    }
  }

  function syncLocation() {
    if (this.persona.location == this.lastLocation) {
      return;
    }
    if (this.lastLocation != null) {
      // type_enum_eq@16377
      if (type_enum_eq(this.persona.location, this.lastLocation)) {
        this.lastLocation = this.persona.location;
        return;
      }
    }
    // releaseLocation@13224
    this.releaseLocation(this.lastLocation);
    switch (this.persona.location.constructorIndex) {
      case 0:
      case 1:
        var st = this.persona.location.0;
      case 2:
        var p = this.persona.location.0;
        if (p.planetObj != null) {
          // walking@7362
          p.planetObj.walking(true);
        }
      case 3:
        var b = this.persona.location.0;
        // clientEnter@9599
        b.clientEnter();
        // onEnterInstance@13227
        this.onEnterInstance(b);
    }
    // syncAmbiance@13120
    this.game.ambiance.syncAmbiance();
    this.lastLocation = this.persona.location;
    this.game.physics.dirty = true;
  }

  function onLeaveInstance() {
    if (this.roamingController != null) {
      // clear@13257
      this.roamingController.clear();
    }
    this.roamingController = null;
  }

  function onEnterInstance(_: ent.b.InstanceBuilding) {
    this.roamingController = new ui.input.persona.RoamingController@2337(this.persona, b);
  }

  function updateMovement(startPos: Float, moveVec: h3d.VectorImpl, _: h3d.VectorImpl): h3d.VectorImpl {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.persona.rotateX, this.persona.rotateY, this.persona.rotateZ), new h3d.VectorImpl@664(this.persona.rotateUpX, this.persona.rotateUpY, this.persona.rotateUpZ));
    if (this.persona.tiltX == 0) {
    }
    if (this.persona.tiltY != 0) {
      // multiply@4352
      q.multiply(q, new h3d.Quat@656(this.persona.tiltX, this.persona.tiltY, 0));
    }
    var front.x = 1 - 2 * q.y * q.y + q.z * q.z;
    var front.y = 2 * q.x * q.y + q.z * q.w;
    var front.z = 2 * q.x * q.z - q.y * q.w;
    var up = new h3d.VectorImpl@664(2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y);
    var right.x = 2 * q.x * q.y - q.z * q.w;
    var right.y = 1 - 2 * q.x * q.x + q.z * q.z;
    var right.z = 2 * q.y * q.z + q.x * q.w;
    if (!this.game.physics.active) {
      var pos = new h3d.VectorImpl@664(startPos.x, startPos.y, startPos.z);
      pos = new h3d.VectorImpl@664(pos.x + front.x * moveVec.x * dt + right.x * moveVec.y * dt + up.x * moveVec.z * dt, pos.y + front.y * moveVec.x * dt + right.y * moveVec.y * dt + up.y * moveVec.z * dt, pos.z + front.z * moveVec.x * dt + right.z * moveVec.y * dt + up.z * moveVec.z * dt);
      return pos;
    }
    var dynamicBody = if (this.isCrouching) {
      this.persona.crouchBody;
    } else {
      this.persona.standBody;
    };
    pos = new h3d.VectorImpl@664(startPos.x, startPos.y, startPos.z);
    var deltaZ = moveVec.z * dt;
    // math_sqrt@15808
    var hspeed = math_sqrt(moveVec.x * moveVec.x + moveVec.y * moveVec.y + 0 * 0);
    var facing = if (hspeed != 0) {
      var m = moveVec.x * dt;
      var s = moveVec.y * dt;
      if (this.ladderBody != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = false;
        // <none>@334
        var ladderContact = <none>(alloc_array([missing expr], 1));
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = false;
        // <none>@334
        var floorContact = <none>(alloc_array([missing expr], 1));
        // toMatrix@4363
        var mat = this.persona.prevPos().toMatrix(null);
        mat._41 = this.persona.x;
        mat._42 = this.persona.y;
        mat._43 = this.persona.z;
      }
      true;
    } else {
      false;
    };
    var mup = m * $Const.LadderClimbSpeed;
    mup = if (!facing) {
      -mup;
    } else {
      0;
    };
    mup = -mup;
    mat._41 = mat._41 + up.x * mup;
    mat._42 = mat._42 + up.y * mup;
    mat._43 = mat._43 + up.z * mup;
    // from@19646
    // closure capture
    <construct0>().0 = ladderContact;
    // closure capture
    <construct0>().1 = floorContact;
    // closure : <none>@42604
    // dynamicCast@5344
    dynamicCast(this.game.physics, dynamicBody, mat, up, 0, from([unknown enum variant]), (contact: other, _: other) -> {
      if (reg1.body.isLadder) {
        if (contact.0.length <= 0) {
          // __expand@84
          contact.0.__expand(0);
        }
        contact.0.array[0] = true;
      } else {
        if (contact.1.length <= 0) {
          // __expand@84
          contact.1.__expand(0);
        }
        contact.1.array[0] = true;
      }
      return true;
    });
    if (ladderContact.length <= 0) {
    }
    if (ladderContact.array[0]) {
      deltaZ = mup;
    } else {
      deltaZ = 0;
      pos = new h3d.VectorImpl@664(pos.x + front.x * m, pos.y + front.y * m, pos.z + front.z * m);
    }
    if (floorContact.length <= 0) {
    }
    if (floorContact.array[0]) {
      if (facing) {
      }
      pos = new h3d.VectorImpl@664(pos.x + front.x * deltaZ, pos.y + front.y * deltaZ, pos.z + front.z * deltaZ);
    }
    deltaZ = reg52;
    pos = new h3d.VectorImpl@664(pos.x + front.x * reg52, pos.y + front.y * reg52, pos.z + front.z * reg52);
    pos = new h3d.VectorImpl@664(pos.x + right.x * s, pos.y + right.y * s, pos.z + right.z * s);
    if (this.ladderBody != null) {
      deltaZ = 0;
    }
    pos = new h3d.VectorImpl@664(pos.x + up.x * deltaZ, pos.y + up.y * deltaZ, pos.z + up.z * deltaZ);
    // toMatrix@4363
    m = this.persona.prevPos().toMatrix(null);
    m._41 = this.persona.x;
    m._42 = this.persona.y;
    m._43 = this.persona.z;
    m._41 = startPos.x;
    m._42 = startPos.y;
    m._43 = startPos.z;
    // solvePhysicsFPS@5352
    var resp = solvePhysicsFPS(this.game.physics, m, dynamicBody, pos, dt);
    if (resp.flags && 8 != 0) {
      return startPos;
    }
    if (resp != null) {
    }
    if (null != null) {
    }
    this.persona.lastFloorContact = null;
    this.ladderBody = resp.ladderBody;
    if (!this.letGoLadder) {
      if (hspeed != 0) {
        if (this.ladderBody != null) {
          // getAbsPos@3919
        } else {
          // math_sqrt@15808
        }
      } else {
        // math_sqrt@15808
      }
    }
    if (null != null) {
    }
    if (true) {
      this.ladderBody = null;
    }
    if (resp.flags && 1 != 0) {
      if (resp.flags && 2 == 0) {
        this.move.z = 0;
        if (!this.isJumping) {
          if (this.isJumping) {
          }
        }
        this.isJumping = false;
      }
      // set@533
      new haxe.ds.StringMap@137().set("Value", this.timeSinceFalling / $Const.FallingSoundParamRatio);
      // playSfx@5433
      this.timeSinceFalling = 0;
      // closure : <none>@42605
      var hasInputDir = this.<none>;
      if (!hasInputDir()) {
        new dynobj@10325()["loop"] = false;
        // closure : <none>@42606
        new dynobj@10325()["allowBreak"] = hasInputDir.<none>;
        // play@10120
        this.persona.play("JumpEnd", new dynobj@10325());
      }
      this.timeSinceFalling = 0;
      this.letGoLadder = false;
    } else {
      if (this.ladderBody != null) {
      }
      this.timeSinceFalling = this.timeSinceFalling + dt;
    }
    if (this.ladderBody != null) {
      new dynobj@10325()["loop"] = true;
      new dynobj@10325()["speed"] = 0;
      // closure : <none>@42607
      new dynobj@10325()["allowBreak"] = this.<none>;
      // play@10120
      this.persona.play("Climb", new dynobj@10325());
      this.isJumping = false;
    }
    return resp.dest;
  }

  function getInputKeys(): other {
    // isDown@4951
    if (this.game.isDown("Walk")) {
      // isDown@4951
    }
    var walkD = if (!this.game.isDown("Crouch")) {
      true;
    } else {
      false;
    };
    // isPressed@4950
    if (this.game.isPressed("Walk", null)) {
      // isDown@4951
    }
    var walkP = if (!this.game.isDown("Crouch")) {
      true;
    } else {
      false;
    };
    // isDown@4951
    var jumpD = this.game.isDown("Jump");
    // isPressed@4950
    var jumpP = this.game.isPressed("Jump", null);
    // getFocus@3074
    if (this.game.sevents.getFocus() != null) {
      jumpP = false;
      jumpD = jumpP;
      walkP = jumpD;
      walkD = walkP;
    }
    return {jumpDown: jumpD, jumpPressed: jumpP, walkDown: walkD, walkPressed: walkP};
  }

  function updatePersona(_: Float) {
    // syncLocation@13225
    reg2.syncLocation();
    // hasCheat@6951
    this.game.physics.active = !this.persona.player.hasCheat([unknown enum variant]);
    var pos = new h3d.VectorImpl@664(this.persona.x, this.persona.y, this.persona.z);
    var prevPos.x = pos.x;
    var prevPos.y = pos.y;
    var prevPos.z = pos.z;
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.persona.rotateUpZ * this.persona.rotateX - this.persona.rotateUpX * this.persona.rotateZ * this.persona.movePlane().z - this.persona.rotateUpX * this.persona.rotateY - this.persona.rotateUpY * this.persona.rotateX * this.persona.movePlane().y, this.persona.rotateUpX * this.persona.rotateY - this.persona.rotateUpY * this.persona.rotateX * this.persona.movePlane().x - this.persona.rotateUpY * this.persona.rotateZ - this.persona.rotateUpZ * this.persona.rotateY * this.persona.movePlane().z, this.persona.rotateUpY * this.persona.rotateZ - this.persona.rotateUpZ * this.persona.rotateY * this.persona.movePlane().y - this.persona.rotateUpZ * this.persona.rotateX - this.persona.rotateUpX * this.persona.rotateZ * this.persona.movePlane().x), [missing expr]);
    this.persona.__host = null;
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
    this.persona.__host = this.persona.__host;
    if (this.deltaYaw != 0) {
      if (this.ladderBody != null) {
      }
      this.ladderYaw = this.ladderYaw + this.deltaYaw * 3.141592653589793 / 180 % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
    }
    this.ladderYaw = this.ladderYaw;
    var q2 = new h3d.Quat@656(null, null, null, null);
    q2 = new h3d.Quat@656(0, 0, this.deltaYaw * 3.141592653589793 / 180);
    // multiply@4352
    q.multiply(q, q2);
    // normalize@4350
    q.normalize();
    this.deltaYaw = 0;
    // math_pow@620
    this.pitch = this.pitch + reg46 + 6.283185307179586 * 1 - math_pow($Const.PersonaRotationZLag, dt * hxd.$Timer.wantedFPS);
    // setArmPitch@10122
    this.persona.setArmPitch(this.pitch);
    var ladderInvalid = false;
    if (this.ladderBody != null) {
      // getScene@3918
      if (this.ladderBody.obj.getScene() == null) {
        this.letGoLadder = true;
        ladderInvalid = true;
      }
    }
    if (this.ladderBody != null) {
      if (!ladderInvalid) {
        // getRelPos@3920
        // getEulerAngles@4187
        var angle = this.ladderBody.obj.getRelPos(this.persona.obj).getEulerAngles().z;
        q2 = new h3d.Quat@656(null, null, null, null);
        q2 = new h3d.Quat@656(0, 0, angle * dt * $Const.LadderYawAlignSpeed);
        // multiply@4352
        q.multiply(q, q2);
        // normalize@4350
        q.normalize();
        // getRelPos@3920
        var diff = this.ladderBody.obj.getRelPos(this.persona.obj);
        var personaWidth = 0.25;
        var offsetX = diff._41 - personaWidth - this.ladderBody.obj.scaleX / 2;
        var front.x = 1 - 2 * q.y * q.y + q.z * q.z;
        var front.y = 2 * q.x * q.y + q.z * q.w;
        var front.z = 2 * q.x * q.z - q.y * q.w;
        front.x = front.x * offsetX * dt * $Const.LadderCenterAlignSpeed;
        front.y = front.y * offsetX * dt * $Const.LadderCenterAlignSpeed;
        front.z = front.z * offsetX * dt * $Const.LadderCenterAlignSpeed;
        pos = new h3d.VectorImpl@664(pos.x + front.x, pos.y + front.y, pos.z + front.z);
        var offsetY = diff._42;
        var right.x = 2 * q.x * q.y - q.z * q.w;
        var right.y = 1 - 2 * q.x * q.x + q.z * q.z;
        var right.z = 2 * q.y * q.z + q.x * q.w;
        right.x = right.x * offsetY * dt * $Const.LadderCenterAlignSpeed;
        right.y = right.y * offsetY * dt * $Const.LadderCenterAlignSpeed;
        right.z = right.z * offsetY * dt * $Const.LadderCenterAlignSpeed;
        pos = new h3d.VectorImpl@664(pos.x + right.x, pos.y + right.y, pos.z + right.z);
      }
    } else {
      if (this.ladderYaw != 0) {
        q2 = new h3d.Quat@656(null, null, null, null);
        q2 = new h3d.Quat@656(0, 0, this.ladderYaw);
        // multiply@4352
        q.multiply(q, q2);
        // normalize@4350
        q.normalize();
        this.ladderYaw = 0;
      }
    }
    front.x = 1 - 2 * q.y * q.y + q.z * q.z;
    front.y = 2 * q.x * q.y + q.z * q.w;
    front.z = 2 * q.x * q.z - q.y * q.w;
    var up.x = 2 * q.x * q.z + q.y * q.w;
    var up.y = 2 * q.y * q.z - q.x * q.w;
    var up.z = 1 - 2 * q.x * q.x + q.y * q.y;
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
    if (reg72.__host == null) {
      // isNearlyZero@17607
      if (isNearlyZero(front.x - reg2.persona.rotateX, 0.0001)) {
        // isNearlyZero@17607
        if (isNearlyZero(front.y - reg2.persona.rotateY, reg96)) {
          // isNearlyZero@17607
          if (isNearlyZero(front.z - reg2.persona.rotateZ, reg97)) {
            // isNearlyZero@17607
            if (isNearlyZero(up.x - reg2.persona.rotateUpX, reg98)) {
              // isNearlyZero@17607
              if (isNearlyZero(up.y - reg2.persona.rotateUpY, reg99)) {
                // isNearlyZero@17607
                if (isNearlyZero(up.z - reg2.persona.rotateUpZ, reg100)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(0 - reg2.persona.tiltX, reg101)) {
                    // isNearlyZero@17607
                  }
                }
              }
            }
          }
        }
      }
      if (isNearlyZero(0 - reg2.persona.tiltY, reg102)) {
      } else {
        // _orientTo@8810
        _orientTo(reg2.persona, reg2.persona.locationId, front.x, front.y, front.z, up.x, up.y, up.z, 0, 0);
      }
      if (true) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.persona);
      }
    } else {
      reg2.persona.__host = null;
      // isNearlyZero@17607
      if (isNearlyZero(front.x - reg2.persona.rotateX, 0.0001)) {
        // isNearlyZero@17607
        if (isNearlyZero(front.y - reg2.persona.rotateY, reg105)) {
          // isNearlyZero@17607
          if (isNearlyZero(front.z - reg2.persona.rotateZ, reg106)) {
            // isNearlyZero@17607
            if (isNearlyZero(up.x - reg2.persona.rotateUpX, reg107)) {
              // isNearlyZero@17607
              if (isNearlyZero(up.y - reg2.persona.rotateUpY, reg108)) {
                // isNearlyZero@17607
                if (isNearlyZero(up.z - reg2.persona.rotateUpZ, reg109)) {
                  // isNearlyZero@17607
                  if (isNearlyZero(0 - reg2.persona.tiltX, reg112)) {
                    // isNearlyZero@17607
                  }
                }
              }
            }
          }
        }
      }
      if (isNearlyZero(0 - reg2.persona.tiltY, reg113)) {
      } else {
        // _orientTo@8810
        _orientTo(reg2.persona, reg2.persona.locationId, front.x, front.y, front.z, up.x, up.y, up.z, 0, 0);
      }
      if (true) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.persona);
      }
      this.persona.__host = reg2.persona.__host;
    }
    this.game.rpcThrottler.scope = false;
    // getInputKeys@13229
    var keys = reg2.getInputKeys();
    // isActive@13217
    var allowKeys = reg2.isActive();
    if (allowKeys) {
      if (keys.walkDown) {
        if (!this.isCrouching) {
        }
      }
      if (this.ladderBody == null) {
      }
      this.isWalking = false;
    }
    if (!$Main.PREFS.personaDefaultRun) {
      this.isWalking = !this.isWalking;
    }
    // getInputDirection@13247
    var dir = reg2.getInputDirection();
    if (this.ladderBody != null) {
    }
    // math_sqrt@15808
    var d = math_sqrt(dir.dx * dir.dx + dir.dy * dir.dy + 0 * 0);
    if (d != 0) {
      if (this.game.physics.active) {
        if (!this.isJumping) {
          if (this.isJumping) {
          }
          if (this.timeSinceFalling <= $Const.PersonaFallingThreshold) {
            if (this.isCrouching) {
              this.targetSpeed = $Const.PersonaCrouchSpeed;
            } else {
              if (this.isWalking) {
                this.targetSpeed = $Const.PersonaWalkSpeed;
              } else {
                this.targetSpeed = $Const.PersonaRunSpeed;
              }
            }
          }
        }
      } else {
        this.targetSpeed = $Const.PersonaRunSpeed;
      }
      // math_sqrt@15808
      var hspeed = math_sqrt(this.move.x * this.move.x + this.move.y * this.move.y + 0 * 0);
      // math_pow@620
      var newSpeed = hspeed + 1 - math_pow(1 - $Const.PersonaMoveSpeedAdjust, dt * hxd.$Timer.wantedFPS) * this.targetSpeed - hspeed;
      this.move.x = dir.dx * newSpeed / d;
      this.move.y = dir.dy * newSpeed / d;
    } else {
      if (!this.isJumping) {
        if (this.isJumping) {
        }
      }
      // math_pow@620
      this.move.x = this.move.x + 1 - math_pow(1 - $Const.PersonaFallSpeedAdjust, dt * hxd.$Timer.wantedFPS) * 0 - this.move.x;
      // math_pow@620
      this.move.y = this.move.y + 1 - math_pow(1 - $Const.PersonaFallSpeedAdjust, dt * hxd.$Timer.wantedFPS) * 0 - this.move.y;
      if (this.ladderBody != null) {
        this.move.x = 0;
        this.move.y = 0;
      } else {
        // math_pow@620
        this.move.x = this.move.x + 1 - math_pow(1 - $Const.PersonaStopSpeedAdjust, dt * hxd.$Timer.wantedFPS) * 0 - this.move.x;
        // math_pow@620
        this.move.y = this.move.y + 1 - math_pow(1 - $Const.PersonaStopSpeedAdjust, dt * hxd.$Timer.wantedFPS) * 0 - this.move.y;
      }
    }
    if (allowKeys) {
      if (!this.isCrouching) {
        // isHoldingHeavyItem@10108
      }
    }
    var canJump = if (!this.persona.isHoldingHeavyItem(null)) {
      true;
    } else {
      false;
    };
    if (canJump) {
    }
    var jumpPressed = if (keys.jumpPressed) {
      true;
    } else {
      false;
    };
    if (canJump) {
    }
    var jumpHold = if (keys.jumpDown) {
      true;
    } else {
      false;
    };
    var zAccel = 0;
    if (this.game.physics.active) {
      if (jumpPressed) {
        if (!this.isJumping) {
          this.isJumping = true;
          if (this.ladderBody == null) {
            this.move.z = $Const.PlanetJumpPower;
          } else {
            this.letGoLadder = true;
            this.move.z = $Const.LadderJumpPower;
          }
          new dynobj@10325()["loop"] = false;
          // closure : <none>@42608
          new dynobj@10325()["onEnd"] = reg2.<none>;
          // play@10120
          this.persona.play("Jump", new dynobj@10325());
        } else {
          // getAttribute@6927
          this.isJetpacking = true;
        }
      }
      if (this.isJetpacking) {
        this.isJetpacking = jumpHold;
        zAccel = zAccel + $Const.PlanetJetpackPower;
      }
      if (this.ladderBody != null) {
      }
      if (this.letGoLadder) {
        if (this.persona.planet != null) {
          // hasAttribute@7213
        }
        var gravScale = if (null) {
          $Const.PlanetLowGravityAmount;
        } else {
          1;
        };
        zAccel = zAccel + -$Const.PlanetPseudoGravity * gravScale;
      } else {
        zAccel = 0;
        this.move.z = 0;
      }
    } else {
      this.move.z = 0;
    }
    if (!this.game.physics.active) {
      // isDown@15802
      if (!isDown(16)) {
      }
      if (jumpHold) {
        this.move.z = this.move.z + $Const.PersonaRunSpeed;
      }
      // isDown@15802
      if (isDown(17)) {
        this.move.z = this.move.z - $Const.PersonaRunSpeed;
      }
    }
    var _this.x = this.move.x;
    var _this.y = this.move.y;
    var _this.z = this.move.z + zAccel * dt;
    // math_sqrt@15808
    var deltaDist = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z) * dt;
    // math_ceil@621
    var steps = if (math_ceil(deltaDist / $Const.PersonaCollisionMinimumDepth) > $Const.PersonaCollisionMaxSteps) {
      $Const.PersonaCollisionMaxSteps;
    } else {
      math_ceil(deltaDist / $Const.PersonaCollisionMinimumDepth);
    };
    var subDt = dt / steps;
    var i = 0;
    while (steps > i) {
      i++;
      this.move.z = this.move.z + zAccel * subDt;
      this.move.z = this.move.z + zAccel * subDt;
      // updateMovement@13228
      pos = reg2.updateMovement(subDt, pos, this.move);
    }
    pos.x = prevPos.x;
    pos.y = prevPos.y;
    pos.z = prevPos.z;
    reg2.crouchAttemptTime = reg2.crouchAttemptTime - dt;
    if (allowKeys) {
      if (0 > dir.dz) {
        if (!this.isJumping) {
          if (this.isJumping) {
          }
          if (this.timeSinceFalling <= $Const.PersonaFallingThreshold) {
            if (this.persona.currentAnim != "Punch") {
            }
          }
        }
      }
      var crouch = if (this.ladderBody == null) {
        true;
      } else {
        false;
      };
      if (crouch) {
        // isHoldingHeavyItem@10108
        if (!this.persona.isHoldingHeavyItem(null)) {
          this.isCrouching = true;
        } else {
          this.crouchAttemptTime = $Const.PersonaCrouchAttemptTime;
        }
      } else {
        if (this.isCrouching) {
          this.isCrouching = false;
          // toMatrix@4363
          var uncrouchSysMat = this.persona.prevPos().toMatrix(null);
          uncrouchSysMat._41 = this.persona.x;
          uncrouchSysMat._42 = this.persona.y;
          uncrouchSysMat._43 = this.persona.z;
          up.x = uncrouchSysMat._31;
          up.y = uncrouchSysMat._32;
          up.z = uncrouchSysMat._33;
        } else {
          // math_sqrt@15808
        }
        up.x = up.x * 1 / math_sqrt(0);
        up.y = up.y * 1 / math_sqrt(0);
        up.z = up.z * 1 / math_sqrt(0);
        right.x = uncrouchSysMat._21;
        right.y = uncrouchSysMat._22;
        right.z = uncrouchSysMat._23;
        // math_sqrt@15808
        right.x = right.x * 1 / math_sqrt(0);
        right.y = right.y * 1 / math_sqrt(0);
        right.z = right.z * 1 / math_sqrt(0);
        var front = new h3d.VectorImpl@664(uncrouchSysMat._11, uncrouchSysMat._12, uncrouchSysMat._13);
        // math_sqrt@15808
        front.x = front.x * 1 / math_sqrt(0);
        front.y = front.y * 1 / math_sqrt(0);
        front.z = front.z * 1 / math_sqrt(0);
        var frame = hxd.$Timer.frameCount;
        var margin = 0.01;
        var uoff.x = up.x + right.x * frame % 2 * 2 - 1 + front.x * frame / 2 % 2 * 2 - 1 * margin;
        var uoff.y = up.y + right.y * frame % 2 * 2 - 1 + front.y * frame / 2 % 2 * 2 - 1 * margin;
        var uoff.z = up.z + right.z * frame % 2 * 2 - 1 + front.z * frame / 2 % 2 * 2 - 1 * margin;
        // translate@4157
        uncrouchSysMat.translate(uoff.x, uoff.y, uoff.z);
        // from@19646
        // closure : <none>@42610
        // dynamicCast@5344
        dynamicCast(this.game.physics, this.persona.standBody, uncrouchSysMat, front, null, from([unknown enum variant]), this.<none>);
      }
    }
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
    this.game.rpcThrottler.scopeKey = 0;
    if (!this.game.rpcThrottler.allowSend) {
    }
    if (reg72.__host == null) {
      // updatePosition@8709
      if (this.persona.updatePosition(pos.x, pos.y, pos.z)) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.persona);
      }
    } else {
      this.persona.__host = null;
      // updatePosition@8709
      if (this.persona.updatePosition(pos.x, pos.y, pos.z)) {
        // onRPC@4988
        this.game.rpcThrottler.onRPC(this.persona);
      }
      this.persona.__host = this.persona.__host;
    }
    this.game.rpcThrottler.scope = false;
    // syncPosition@8731
    this.persona.syncPosition();
    if (this.isJumping) {
    }
    new dynobj@10325()["loop"] = true;
    // closure : <none>@42611
    new dynobj@10325()["allowBreak"] = this.<none>;
    // play@10120
    this.persona.play("FallLoop", new dynobj@10325());
    if (this.isCrouching) {
      if (d == 0) {
        // closure : <none>@42612
        new dynobj@10325()["allowBreak"] = this.<none>;
        // play@10120
        this.persona.play("Crouch", new dynobj@10325());
      } else {
        // closure : <none>@42613
        new dynobj@10325()["allowBreak"] = this.<none>;
        // play@10120
        this.persona.play("CrouchWalk", new dynobj@10325());
      }
    } else {
      // isInMenu@13726
      if (this.game.ui.isInMenu()) {
      }
      if (this.persona.animState != "Watch") {
        // syncAnim@10121
        this.persona.syncAnim("Watch");
      } else {
        // isInMenu@13726
        if (!this.game.ui.isInMenu()) {
          if (this.persona.animState == "Watch") {
            // resetLocomotion@10078
            this.persona.resetLocomotion();
          }
        }
      }
    }
  }

  function usingElevator(): Bool {
    if (this.elevatorManager != null) {
    }
    return false;
  }

  function getCurrentBuilding(): ent.Building {
    switch (this.persona.location.constructorIndex) {
      default:
        return null;
        var st = this.persona.location.0;
        var room = this.persona.location.1;
        if (room && 63 != 63) {
        }
        if (room && 63 == 61) {
        } else {
          if (st.soInf.props != null) {
            if (st.soInf.props.floors.length <= room && 63) {
            }
          }
          if (null != null) {
            // get_instance@781
          }
          if (null != null) {
          }
          if (null.props.flags && 1 << 0 != 0) {
          }
        }
        if (false) {
          return st;
        }
        if (st.floors.array.length <= room && 63) {
        }
        return st.floors.array.array[room && 63];
        var b = this.persona.location.0;
        return b;
    }
  }

  function getClosestSpecialPropObj(building: Int, fromPos: ent.Building, _: h3d.VectorImpl): h3d.scene.Object {
    if (building == null) {
      // getCurrentBuilding@13232
      building = this.getCurrentBuilding();
    }
    if (building == null) {
      return null;
    }
    var mePos = if (fromPos != null) {
      fromPos;
    } else {
      new h3d.VectorImpl@664(this.persona.x, this.persona.y, this.persona.z);
    };
    if (building.setup == null) {
    }
    // getSystemPositions@11741
    var prefabs = building.setup.getSystemPositions(kind, null, null);
    var closestObj = null;
    var closestD = 1000000000000000000000000000000;
    while (prefabs.length > 0) {
      if (prefabs.length <= 0) {
        var prefab = null;
      }
      prefab = prefabs.array[0];
      0++;
      // locatePrefab@5436
      var obj = building.locatePrefab(prefab);
      if (obj != null) {
        // getAbsPos@3919
        new h3d.VectorImpl@664(0, 0, 0).x = obj.getAbsPos()._41;
        new h3d.VectorImpl@664(0, 0, 0).y = obj.getAbsPos()._42;
        new h3d.VectorImpl@664(0, 0, 0).z = obj.getAbsPos()._43;
        // getScene@3918
        if (obj.getScene() == null) {
        }
        var ds = mePos.x - new h3d.VectorImpl@664(reg32.x - obj.getScene().x, reg32.y - obj.getScene().y, reg32.z - obj.getScene().z).x * mePos.x - new h3d.VectorImpl@664(reg32.x - obj.getScene().x, reg32.y - obj.getScene().y, reg32.z - obj.getScene().z).x + mePos.y - new h3d.VectorImpl@664(reg32.x - obj.getScene().x, reg32.y - obj.getScene().y, reg32.z - obj.getScene().z).y * mePos.y - new h3d.VectorImpl@664(reg32.x - obj.getScene().x, reg32.y - obj.getScene().y, reg32.z - obj.getScene().z).y + mePos.z - new h3d.VectorImpl@664(reg32.x - obj.getScene().x, reg32.y - obj.getScene().y, reg32.z - obj.getScene().z).z * mePos.z - new h3d.VectorImpl@664(reg32.x - obj.getScene().x, reg32.y - obj.getScene().y, reg32.z - obj.getScene().z).z;
        closestD = ds;
        closestObj = obj;
      }
    }
    return closestObj;
  }

  function useInstanceInternalElevator(sideZ: <none>, _: Int): Bool {
    // getCurrentBuilding@13232
    var building = this.getCurrentBuilding();
    // getElement@5639
    var dstElement = building.getElement(dstElementKind);
    if (dstElement == null) {
      if (dstElementKind == null) {
      }
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ui/input/persona/PersonaController.hx";
      new dynobj@10325()["lineNumber"] = 518;
      new dynobj@10325()["className"] = "ui.input.persona.PersonaController";
      new dynobj@10325()["methodName"] = "useInstanceInternalElevator";
      trace("WARNING: Could not find element " + dstElementKind);
      return false;
    }
    // closure capture
    <construct0>().0 = dstElement;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42614
    // useInstanceElevator@13237
    return useInstanceElevator(this, null, null, sideZ, (rpo: other, done: other, _: Function) -> {
      // getRotation@5384
      // toMatrix@4363
      var dstElementMat = rpo.0.getRotation().toMatrix(null);
      dstElementMat._41 = rpo.0.x;
      dstElementMat._42 = rpo.0.y;
      dstElementMat._43 = rpo.0.z;
      // math_sqrt@15808
      // math_sqrt@15808
      // _setPosOrient@8809
      rpo.1.persona._setPosOrient(rpo.1.persona.locationId, {qw: new h3d.Quat@656(new h3d.VectorImpl@664(dstElementMat._11 * 1 / math_sqrt(0) * -1, dstElementMat._12 * 1 / math_sqrt(0) * -1, dstElementMat._13 * 1 / math_sqrt(0) * -1), null).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(dstElementMat._11 * 1 / math_sqrt(0) * -1, dstElementMat._12 * 1 / math_sqrt(0) * -1, dstElementMat._13 * 1 / math_sqrt(0) * -1), null).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(dstElementMat._11 * 1 / math_sqrt(0) * -1, dstElementMat._12 * 1 / math_sqrt(0) * -1, dstElementMat._13 * 1 / math_sqrt(0) * -1), null).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(dstElementMat._11 * 1 / math_sqrt(0) * -1, dstElementMat._12 * 1 / math_sqrt(0) * -1, dstElementMat._13 * 1 / math_sqrt(0) * -1), null).z, x: dstElementMat._41 + dstElementMat._11 * 1 / math_sqrt(0), y: dstElementMat._42 + dstElementMat._12 * 1 / math_sqrt(0), z: dstElementMat._43 + dstElementMat._13 * 1 / math_sqrt(0)});
      reg2(true);
    });
  }

  function useInstanceEntranceElevator(_: ent.b.InstanceEntrance): Bool {
    // closure : <none>@42615
    // useInstanceElevator@13237
    return useInstanceElevator(this, entrance, null, -1, entrance.<none>);
  }

  function useInstanceExitElevator(_: ent.b.InstanceBuilding): Bool {
    var e = if (building.origin.constructorIndex == 0) {
      building.origin.0;
    } else {
      null;
    };
    // closure : <none>@42616
    // useInstanceElevator@13237
    return useInstanceElevator(this, building, dstBuilding, 1, building.<none>);
  }

  function useInstanceElevator(dstBuilding: ent.Building, sideZ: ent.Building, teleportFunc: Int, _: Function): Bool {
    // usingElevator@13231
    if (this.usingElevator()) {
      return false;
    }
    // getClosestSpecialPropObj@13233
    var srcElevatorObj = this.getClosestSpecialPropObj(20, srcBuilding, null);
    if (srcElevatorObj == null) {
      if (srcBuilding != null) {
      }
      if (null != null) {
      }
      if (null == null) {
      }
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ui/input/persona/PersonaController.hx";
      new dynobj@10325()["lineNumber"] = 563;
      new dynobj@10325()["className"] = "ui.input.persona.PersonaController";
      new dynobj@10325()["methodName"] = "useInstanceElevator";
      trace("WARNING: Can't locate elevator in " + null);
      return false;
    }
    this.elevatorManager = new gfx.ElevatorManager@2332(srcElevatorObj);
    // closure capture
    <construct0>().0 = dstBuilding;
    // closure capture
    <construct0>().1 = teleportFunc;
    // closure capture
    <construct0>().2 = srcElevatorObj;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@42617
    // start@13316
    this.elevatorManager.start(sideZ, (_: other) -> {
      // getAbsPos@3919
      // clone@4182
      var srcElevatorMat = reg0.2.getAbsPos().clone();
      // getScene@3918
      if (reg0.2.getScene() != null) {
        srcElevatorMat._41 = srcElevatorMat._41 - reg0.2.getScene().x;
        srcElevatorMat._42 = srcElevatorMat._42 - reg0.2.getScene().y;
        srcElevatorMat._43 = srcElevatorMat._43 - reg0.2.getScene().z;
      }
      // toMatrix@4363
      var personaMatL = reg0.3.persona.prevPos().toMatrix(null);
      personaMatL._41 = reg0.3.persona.x;
      personaMatL._42 = reg0.3.persona.y;
      personaMatL._43 = reg0.3.persona.z;
      // getInverse@4173
      // multiply@4170
      personaMatL.multiply(personaMatL, srcElevatorMat.getInverse(null));
      // lockInput@13204
      reg0.3.lockInput(null);
      // closure capture
      <construct0>().0 = reg0.0;
      // closure capture
      <construct0>().1 = reg0.3;
      // closure capture
      <construct0>().2 = personaMatL;
      // closure : <none>@42618
      reg0.1({qw: new h3d.Quat@656(personaMatL).w, qx: new h3d.Quat@656(personaMatL).x, qy: new h3d.Quat@656(personaMatL).y, qz: new h3d.Quat@656(personaMatL).z, x: personaMatL._41, y: personaMatL._42, z: personaMatL._43}, (success: other, _: Bool) -> {
        // unlockInput@13205
        success.1.unlockInput();
        if (!reg1) {
          return;
        }
        // syncWorld@4965
        success.1.game.syncWorld();
        // getClosestSpecialPropObj@13233
        var dstElevatorObj = success.1.getClosestSpecialPropObj(20, success.0, null);
        if (dstElevatorObj != null) {
          // getAbsPos@3919
          // clone@4182
          var elevatorMat = dstElevatorObj.getAbsPos().clone();
          // getScene@3918
          if (dstElevatorObj.getScene() != null) {
            elevatorMat._41 = elevatorMat._41 - dstElevatorObj.getScene().x;
            elevatorMat._42 = elevatorMat._42 - dstElevatorObj.getScene().y;
            elevatorMat._43 = elevatorMat._43 - dstElevatorObj.getScene().z;
          }
          var personaMat = new h3d.MatrixImpl@649();
          // multiply@4170
          personaMat.multiply(success.2, elevatorMat);
          // _setPosOrient@8809
          success.1.persona._setPosOrient(success.1.persona.locationId, {qw: new h3d.Quat@656(personaMat).w, qx: new h3d.Quat@656(personaMat).x, qy: new h3d.Quat@656(personaMat).y, qz: new h3d.Quat@656(personaMat).z, x: personaMat._41, y: personaMat._42, z: personaMat._43});
          var srcElevator = success.1.elevatorManager;
          success.1.elevatorManager = new gfx.ElevatorManager@2332(dstElevatorObj);
          // closeGate@13320
          success.1.elevatorManager.closeGate(true, null);
          // closure capture
          <construct0>().0 = success.1;
          // closure capture
          <construct0>().1 = srcElevator;
          // closure : <none>@42619
          // openGate@13319
          success.1.elevatorManager.openGate(null, (_: other) -> {
            reg0.0.elevatorManager = null;
            // openGate@13319
            reg0.1.openGate(true, null);
          });
        } else {
          if (success.0 != null) {
          }
          if (null != null) {
          }
          if (null == null) {
          }
          // __add__@21
          new dynobj@10325()["fileName"] = "src/ui/input/persona/PersonaController.hx";
          new dynobj@10325()["lineNumber"] = 608;
          new dynobj@10325()["className"] = "ui.input.persona.PersonaController";
          new dynobj@10325()["methodName"] = "useInstanceElevator";
          trace("WARNING: No entrance elevator found in special props of " + null);
          success.1.elevatorManager = null;
        }
      });
    });
    return true;
  }

  function useStationElevator(targetRoom: Int, _: Int): Bool {
    // usingElevator@13231
    if (this.usingElevator()) {
      return false;
    }
    // getStation@10098
    var station = this.persona.getStation();
    if (station == null) {
      return false;
    }
    // getSystemObj@9468
    var from = station.getSystemObj(currentRoom, 20);
    if (from == null) {
      return false;
    }
    var side = targetRoom && 63 - currentRoom && 63;
    if (targetRoom && 63 != 63) {
    }
    if (targetRoom && 63 == 61) {
    } else {
      if (station.soInf.props != null) {
        if (station.soInf.props.floors.length <= targetRoom && 63) {
        }
      }
      if (null != null) {
        // get_instance@781
      }
      if (null != null) {
      }
      if (null.props.flags && 1 << 0 != 0) {
      }
    }
    var floor = if (false) {
      station;
    } else {
      if (floor.floors.array.length <= targetRoom && 63) {
      }
      floor.floors.array.array[targetRoom && 63];
    };
    if (floor != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = floor;
      // <none>@334
      // run@15777
      new lib.Preload@10458().run(<none>(alloc_array([missing expr], 1)), [unknown enum variant]);
    }
    var oldMngr = new gfx.ElevatorManager@2332(from);
    this.elevatorManager = oldMngr;
    // closure capture
    <construct0>().0 = targetRoom;
    // closure capture
    <construct0>().1 = floor;
    // closure capture
    <construct0>().2 = from;
    // closure capture
    <construct0>().3 = oldMngr;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@42620
    // start@13316
    this.elevatorManager.start(side, (_: other) -> {
      reg0.4.elevatorManager = null;
      var posOrient = null;
      // from@19646
      // getSystemPrefab@9467
      var prefab = reg0.1.getSystemPrefab(reg0.0, 20, from([unknown enum variant]));
      if (prefab != null) {
        // getAbsPos@4870
        var absPos = prefab.getAbsPos(null);
        // getAbsPos@3919
        // getDirection@4186
        var dir = reg0.2.getAbsPos().getDirection();
        // getDirection@4186
        // math_atan2@16707
        var da = math_atan2(dir.y * absPos.getDirection().z - dir.z * absPos.getDirection().y * 0 + dir.z * absPos.getDirection().x - dir.x * absPos.getDirection().z * 0 + dir.x * absPos.getDirection().y - dir.y * absPos.getDirection().x * 1, absPos.getDirection().x * dir.x + absPos.getDirection().y * dir.y + absPos.getDirection().z * dir.z);
        var m = new h3d.MatrixImpl@649();
        // initRotationZ@4152
        m.initRotationZ(da);
        // getAbsPos@3919
        new h3d.VectorImpl@664(0, 0, 0).x = reg0.2.getAbsPos()._41;
        new h3d.VectorImpl@664(0, 0, 0).y = reg0.2.getAbsPos()._42;
        new h3d.VectorImpl@664(0, 0, 0).z = reg0.2.getAbsPos()._43;
        // getScene@3918
        if (reg0.2.getScene() == null) {
        }
        var _this.x = reg0.4.persona.x - new h3d.VectorImpl@664(reg38.x - reg0.2.getScene().x, reg38.y - reg0.2.getScene().y, reg38.z - reg0.2.getScene().z).x;
        var _this.y = reg0.4.persona.y - new h3d.VectorImpl@664(reg38.x - reg0.2.getScene().x, reg38.y - reg0.2.getScene().y, reg38.z - reg0.2.getScene().z).y;
        var _this.z = reg0.4.persona.z - new h3d.VectorImpl@664(reg38.x - reg0.2.getScene().x, reg38.y - reg0.2.getScene().y, reg38.z - reg0.2.getScene().z).z;
        // getServerGlobalPosition@5631
        var pos = reg0.1.getServerGlobalPosition(new h3d.VectorImpl@664(absPos._41 + _this.x * m._11 + _this.y * m._21 + _this.z * m._31, absPos._42 + _this.x * m._12 + _this.y * m._22 + _this.z * m._32, absPos._43 + _this.x * m._13 + _this.y * m._23 + _this.z * m._33));
        var orient = new h3d.VectorImpl@664(reg0.4.persona.rotateX * m._11 + reg0.4.persona.rotateY * m._21 + reg0.4.persona.rotateZ * m._31, reg0.4.persona.rotateX * m._12 + reg0.4.persona.rotateY * m._22 + reg0.4.persona.rotateZ * m._32, reg0.4.persona.rotateX * m._13 + reg0.4.persona.rotateY * m._23 + reg0.4.persona.rotateZ * m._33);
        posOrient = {qw: new h3d.Quat@656(orient, null).w, qx: new h3d.Quat@656(orient, null).x, qy: new h3d.Quat@656(orient, null).y, qz: new h3d.Quat@656(orient, null).z, x: pos.x, y: pos.y, z: pos.z};
      }
      // closure capture
      <construct0>().0 = reg0.0;
      // closure capture
      <construct0>().1 = reg0.1;
      // closure capture
      <construct0>().2 = reg0.3;
      // closure capture
      <construct0>().3 = reg0.4;
      // closure capture
      <construct0>().4 = prefab;
      // closure : <none>@42621
      // teleportTo@9521
      reg0.1.teleportTo(reg0.0, posOrient, (ok: other, _: Bool) -> {
        if (!reg1) {
          return;
        }
        // syncWorld@4965
        ok.3.game.syncWorld();
        // openGate@13319
        ok.2.openGate(true, null);
        if (ok.4 != null) {
          // getSystemObj@9468
          var to = ok.1.getSystemObj(ok.0, 20);
          ok.3.elevatorManager = new gfx.ElevatorManager@2332(to);
          // closeGate@13320
          ok.3.elevatorManager.closeGate(true, null);
          // closure : <none>@42622
          // openGate@13319
          ok.3.elevatorManager.openGate(null, (_: other) -> {
            reg0.3.elevatorManager = null;
          });
        }
      });
    });
    return true;
  }

  function playEmote(_: <none>) {
    if (this.persona.currentAnim != "Punch") {
      if (!this.isCrouching) {
        if (this.ladderBody == null) {
          if (!this.isJumping) {
            if (this.isJumping) {
            }
            if (this.timeSinceFalling <= $Const.PersonaFallingThreshold) {
              // isHoldingHeavyItem@10108
            }
          }
        }
      }
    }
    if (this.persona.isHoldingHeavyItem(null)) {
      return;
    }
    this.cam.rotX = 3.141592653589793;
    // check@14
    var input = if (ui.input.persona.$EmotePlayer.check(this.currentInput)) {
      this.currentInput;
    } else {
      null;
    };
    if (input == null) {
      // setInput@13203
      this.setInput(new ui.input.persona.EmotePlayer@38667("Emote"));
    }
  }

  function playAttack() {
    if (this.persona.currentAnim != "Punch") {
      if (!this.isCrouching) {
      }
    }
    if (this.ladderBody != null) {
      return;
    }
    new dynobj@10325()["loop"] = false;
    // play@10120
    this.persona.play("Punch", new dynobj@10325());
  }

  function get_isAttacking(): Bool {
    if (this.persona.currentAnim == "Punch") {
    }
    return false;
  }

  function get_usingLadder(): Bool {
    if (this.ladderBody != null) {
    }
    return false;
  }

  function get_isFalling(): Bool {
    if (this.isJumping) {
    }
    return false;
  }

  function onEvent(_: hxd.Event): Bool {
    // isMouseCaptured@13184
    if (this.isMouseCaptured()) {
      if (this.currentInput.allowControl) {
        switch (e.kind.constructorIndex) {
          case 0:
            switch (e.button) {
              case 0:
                this.activeDown = true;
                // isOfType@387
                if (isOfType(this.currentInput, ui.input.$PersonaInput)) {
                  // playAttack@13240
                  this.playAttack();
                } else {
                  // tryActivate@13488
                  this.currentInput.tryActivate();
                }
                return false;
                this.rightPush = {moved: 0, time: sys_time(), x: e.relX, y: e.relY};
            }
          case 5:
            // isDown@4951
            if (!this.game.isDown("Walk")) {
              // updateZoom@13342
              this.cam.updateZoom(e.wheelDelta);
            }
        }
      }
    }
    // onEvent@13216
    return this.onEvent(e);
  }

  function release() {
    // release@13182
    this.release();
    // releaseLocation@13224
    this.releaseLocation(this.lastLocation);
    this.lastLocation = [unknown enum variant];
    // setPlanetsVisibility@13249
    this.setPlanetsVisibility(true);
    this.game.s3d.interactiveOffset = 0;
  }

  function onRelEvent(_: hxd.Event) {
    // onRelEvent@13185
    this.onRelEvent(e);
    if (!this.currentInput.allowControl) {
    }
    if (this.currentInput.allowRotate) {
      if (e.kind.constructorIndex == 2) {
        if ($Main.PREFS.invertYPersona) {
          e.relY = e.relY * -1;
        }
        this.deltaYaw = this.deltaYaw + e.relX * $Const.PersonaRotationSpeed * $Main.PREFS.sensitivityPersona;
        this.wantedPitch = this.wantedPitch + e.relY * $Const.PersonaRotationZSpeed * $Main.PREFS.sensitivityPersona;
        if (this.ladderBody != null) {
        }
      }
      this.wantedPitch = this.wantedPitch + e.relY * $Const.PersonaRotationZSpeed * $Main.PREFS.sensitivityPersona;
    } else {
      if (this.currentInput.cameraFollowMode.constructorIndex == 3) {
        // rotate@13343
        this.cam.rotate(e.relX, 0);
      }
    }
  }

  function getInputDirection(): other {
    // getInputDirection@13220
    var dir = this.getInputDirection();
    if (this.ladderBody != null) {
      dir.dy = 0;
    }
    return dir;
  }

  function update(_: Float) {
    if (this.game.ctrl != this) {
      return;
    }
    // update@13218
    this.update(dt);
    if (!this.currentInput.allowControl) {
    }
    if (this.currentInput.allowRotate) {
      // updatePersona@13230
      this.updatePersona(dt);
    } else {
      this.move.x = 0;
      this.move.y = 0;
      this.move.z = 0;
    }
    // update@13350
    this.cam.update(dt);
    if (this.elevatorManager != null) {
      // update@13323
      this.elevatorManager.update(dt);
    }
    if (this.roamingController != null) {
      // update@13251
      this.roamingController.update(dt);
    }
    if (this.persona.inHandItem != null) {
      // get_killed@10002
      if (!this.persona.get_killed()) {
        if (this.persona.inHandItem.constructorIndex == 1) {
          var el = this.persona.inHandItem.0;
          // check@14
          var input = if (ui.input.persona.$InHandElement.check(this.currentInput)) {
            this.currentInput;
          } else {
            null;
          };
          if (input != null) {
          }
          if (input.el != el) {
            // setInput@13203
            this.setInput(new ui.input.persona.InHandElement@38673(el));
          }
        }
      }
    }
  }

  function setPlanetsVisibility(_: Bool) {
    if (this.persona.cinematicSystem != null) {
    }
    if (this.persona.currentSystem.planets == null) {
    }
    while (this.persona.currentSystem.planets.array.length > 0) {
      reg10++;
      if (this.persona.currentSystem.planets.array.length <= 0) {
        var p = null;
      }
      p = this.persona.currentSystem.planets.array.array[0];
      if (p.planetObj != null) {
        if (b) {
          p.planetObj.flags = p.planetObj.flags || 2;
        }
        p.planetObj.flags = p.planetObj.flags && 2 ^ -1;
      }
    }
  }

  function validateInteractiveOver(e: h3d.VectorImpl, _: ent.Entity): Bool {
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
    // getBounds@5385
    var headPos = new h3d.VectorImpl@664(this.persona.x + get_value(st.$State.CURRENT_MODE).0.s3d.x + this.persona.rotateUpX * this.persona.getBounds(null).yMax - this.persona.getBounds(null).yMin * 0.8, this.persona.y + get_value(st.$State.CURRENT_MODE).0.s3d.y + this.persona.rotateUpY * this.persona.getBounds(null).yMax - this.persona.getBounds(null).yMin * 0.8, this.persona.z + get_value(st.$State.CURRENT_MODE).0.s3d.z + this.persona.rotateUpZ * this.persona.getBounds(null).yMax - this.persona.getBounds(null).yMin * 0.8);
    var distSq = headPos.x - interactHitPosScene.x * headPos.x - interactHitPosScene.x + headPos.y - interactHitPosScene.y * headPos.y - interactHitPosScene.y + headPos.z - interactHitPosScene.z * headPos.z - interactHitPosScene.z;
    // getMaxInteractionDistance@13169
    var maxDistance = this.getMaxInteractionDistance(e, null);
    // raySweepTest@13198
    if (!this.raySweepTest(headPos, e, maxDistance)) {
      return false;
    }
    return true;
  }
}

class ui.input.persona.$PersonaController extends hl.Class {

  dynamic function __constructor__() {
    this.lastLocation = [unknown enum variant];
    // __constructor__@13221
    __constructor__(this);
    // set_currentInput@13170
    this.defaultInput = this.set_currentInput(new ui.input.PersonaInput@31939());
    this.cam = new ui.input.persona.PersonaCamera@2325(this);
    this.defaultActiveDistance = "PersonaInteractDistance";
    this.persona = this.game.me.persona;
    this.move = new h3d.VectorImpl@664(0, 0, 0);
  }
}

static function <none>(contact: other, _: other): Bool {
  if (reg1.body.isLadder) {
    if (contact.0.length <= 0) {
      // __expand@84
      contact.0.__expand(0);
    }
    contact.0.array[0] = true;
  } else {
    if (contact.1.length <= 0) {
      // __expand@84
      contact.1.__expand(0);
    }
    contact.1.array[0] = true;
  }
  return true;
}

static function <none>(_: ui.input.persona.PersonaController): Bool {
  // getInputDirection@13247
  var dir = reg0.getInputDirection();
  if (dir.dx == 0) {
  }
  if (dir.dy == 0) {
  }
  return true;
}

static function <none>(_: Function): Bool {
  return reg0();
}

static function <none>(_: ui.input.persona.PersonaController): Bool {
  if (reg0.ladderBody != null) {
  }
  if (!reg0.isJumping) {
  }
  return true;
}

static function <none>(_: ui.input.persona.PersonaController): Bool {
  return !reg0.isJumping;
}

static function <none>(_: ui.input.persona.PersonaController) {
  new dynobj@10325()["loop"] = true;
  // closure : <none>@42609
  new dynobj@10325()["allowBreak"] = reg0.<none>;
  // play@10120
  reg0.persona.play("FallLoop", new dynobj@10325());
}

static function <none>(hit: ui.input.persona.PersonaController, _: other): Bool {
  if (!reg1.body.isLadder) {
    if (!reg1.body.isPlanet) {
      hit.isCrouching = true;
    }
  }
  return true;
}

static function <none>(_: ui.input.persona.PersonaController): Bool {
  if (reg0.isJumping) {
  }
  return !false;
}

static function <none>(_: ui.input.persona.PersonaController): Bool {
  if (reg0.isCrouching) {
    if (reg0.isCrouching) {
    }
    return false;
    return false;
  }
  return true;
}

static function <none>(_: ui.input.persona.PersonaController): Bool {
  if (reg0.isCrouching) {
    if (reg0.isCrouching) {
    }
    return false;
    return false;
  }
  return true;
}

static function <none>(rpo: other, done: other, _: Function) {
  // getRotation@5384
  // toMatrix@4363
  var dstElementMat = rpo.0.getRotation().toMatrix(null);
  dstElementMat._41 = rpo.0.x;
  dstElementMat._42 = rpo.0.y;
  dstElementMat._43 = rpo.0.z;
  // math_sqrt@15808
  // math_sqrt@15808
  // _setPosOrient@8809
  rpo.1.persona._setPosOrient(rpo.1.persona.locationId, {qw: new h3d.Quat@656(new h3d.VectorImpl@664(dstElementMat._11 * 1 / math_sqrt(0) * -1, dstElementMat._12 * 1 / math_sqrt(0) * -1, dstElementMat._13 * 1 / math_sqrt(0) * -1), null).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(dstElementMat._11 * 1 / math_sqrt(0) * -1, dstElementMat._12 * 1 / math_sqrt(0) * -1, dstElementMat._13 * 1 / math_sqrt(0) * -1), null).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(dstElementMat._11 * 1 / math_sqrt(0) * -1, dstElementMat._12 * 1 / math_sqrt(0) * -1, dstElementMat._13 * 1 / math_sqrt(0) * -1), null).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(dstElementMat._11 * 1 / math_sqrt(0) * -1, dstElementMat._12 * 1 / math_sqrt(0) * -1, dstElementMat._13 * 1 / math_sqrt(0) * -1), null).z, x: dstElementMat._41 + dstElementMat._11 * 1 / math_sqrt(0), y: dstElementMat._42 + dstElementMat._12 * 1 / math_sqrt(0), z: dstElementMat._43 + dstElementMat._13 * 1 / math_sqrt(0)});
  reg2(true);
}

static function <none>(rpo: ent.b.InstanceEntrance, done: other, _: Function) {
  // enterInstance@9662
  rpo.enterInstance({relElevatorPos: done}, reg2);
}

static function <none>(rpo: ent.b.InstanceBuilding, done: other, _: Function) {
  // leaveInstance@9633
  rpo.leaveInstance(done, reg2);
}

static function <none>(_: other) {
  reg0.0.elevatorManager = null;
  // openGate@13319
  reg0.1.openGate(true, null);
}

static function <none>(success: other, _: Bool) {
  // unlockInput@13205
  success.1.unlockInput();
  if (!reg1) {
    return;
  }
  // syncWorld@4965
  success.1.game.syncWorld();
  // getClosestSpecialPropObj@13233
  var dstElevatorObj = success.1.getClosestSpecialPropObj(20, success.0, null);
  if (dstElevatorObj != null) {
    // getAbsPos@3919
    // clone@4182
    var elevatorMat = dstElevatorObj.getAbsPos().clone();
    // getScene@3918
    if (dstElevatorObj.getScene() != null) {
      elevatorMat._41 = elevatorMat._41 - dstElevatorObj.getScene().x;
      elevatorMat._42 = elevatorMat._42 - dstElevatorObj.getScene().y;
      elevatorMat._43 = elevatorMat._43 - dstElevatorObj.getScene().z;
    }
    var personaMat = new h3d.MatrixImpl@649();
    // multiply@4170
    personaMat.multiply(success.2, elevatorMat);
    // _setPosOrient@8809
    success.1.persona._setPosOrient(success.1.persona.locationId, {qw: new h3d.Quat@656(personaMat).w, qx: new h3d.Quat@656(personaMat).x, qy: new h3d.Quat@656(personaMat).y, qz: new h3d.Quat@656(personaMat).z, x: personaMat._41, y: personaMat._42, z: personaMat._43});
    var srcElevator = success.1.elevatorManager;
    success.1.elevatorManager = new gfx.ElevatorManager@2332(dstElevatorObj);
    // closeGate@13320
    success.1.elevatorManager.closeGate(true, null);
    // closure capture
    <construct0>().0 = success.1;
    // closure capture
    <construct0>().1 = srcElevator;
    // closure : <none>@42619
    // openGate@13319
    success.1.elevatorManager.openGate(null, (_: other) -> {
      reg0.0.elevatorManager = null;
      // openGate@13319
      reg0.1.openGate(true, null);
    });
  } else {
    if (success.0 != null) {
    }
    if (null != null) {
    }
    if (null == null) {
    }
    // __add__@21
    new dynobj@10325()["fileName"] = "src/ui/input/persona/PersonaController.hx";
    new dynobj@10325()["lineNumber"] = 608;
    new dynobj@10325()["className"] = "ui.input.persona.PersonaController";
    new dynobj@10325()["methodName"] = "useInstanceElevator";
    trace("WARNING: No entrance elevator found in special props of " + null);
    success.1.elevatorManager = null;
  }
}

static function <none>(_: other) {
  // getAbsPos@3919
  // clone@4182
  var srcElevatorMat = reg0.2.getAbsPos().clone();
  // getScene@3918
  if (reg0.2.getScene() != null) {
    srcElevatorMat._41 = srcElevatorMat._41 - reg0.2.getScene().x;
    srcElevatorMat._42 = srcElevatorMat._42 - reg0.2.getScene().y;
    srcElevatorMat._43 = srcElevatorMat._43 - reg0.2.getScene().z;
  }
  // toMatrix@4363
  var personaMatL = reg0.3.persona.prevPos().toMatrix(null);
  personaMatL._41 = reg0.3.persona.x;
  personaMatL._42 = reg0.3.persona.y;
  personaMatL._43 = reg0.3.persona.z;
  // getInverse@4173
  // multiply@4170
  personaMatL.multiply(personaMatL, srcElevatorMat.getInverse(null));
  // lockInput@13204
  reg0.3.lockInput(null);
  // closure capture
  <construct0>().0 = reg0.0;
  // closure capture
  <construct0>().1 = reg0.3;
  // closure capture
  <construct0>().2 = personaMatL;
  // closure : <none>@42618
  reg0.1({qw: new h3d.Quat@656(personaMatL).w, qx: new h3d.Quat@656(personaMatL).x, qy: new h3d.Quat@656(personaMatL).y, qz: new h3d.Quat@656(personaMatL).z, x: personaMatL._41, y: personaMatL._42, z: personaMatL._43}, (success: other, _: Bool) -> {
    // unlockInput@13205
    success.1.unlockInput();
    if (!reg1) {
      return;
    }
    // syncWorld@4965
    success.1.game.syncWorld();
    // getClosestSpecialPropObj@13233
    var dstElevatorObj = success.1.getClosestSpecialPropObj(20, success.0, null);
    if (dstElevatorObj != null) {
      // getAbsPos@3919
      // clone@4182
      var elevatorMat = dstElevatorObj.getAbsPos().clone();
      // getScene@3918
      if (dstElevatorObj.getScene() != null) {
        elevatorMat._41 = elevatorMat._41 - dstElevatorObj.getScene().x;
        elevatorMat._42 = elevatorMat._42 - dstElevatorObj.getScene().y;
        elevatorMat._43 = elevatorMat._43 - dstElevatorObj.getScene().z;
      }
      var personaMat = new h3d.MatrixImpl@649();
      // multiply@4170
      personaMat.multiply(success.2, elevatorMat);
      // _setPosOrient@8809
      success.1.persona._setPosOrient(success.1.persona.locationId, {qw: new h3d.Quat@656(personaMat).w, qx: new h3d.Quat@656(personaMat).x, qy: new h3d.Quat@656(personaMat).y, qz: new h3d.Quat@656(personaMat).z, x: personaMat._41, y: personaMat._42, z: personaMat._43});
      var srcElevator = success.1.elevatorManager;
      success.1.elevatorManager = new gfx.ElevatorManager@2332(dstElevatorObj);
      // closeGate@13320
      success.1.elevatorManager.closeGate(true, null);
      // closure capture
      <construct0>().0 = success.1;
      // closure capture
      <construct0>().1 = srcElevator;
      // closure : <none>@42619
      // openGate@13319
      success.1.elevatorManager.openGate(null, (_: other) -> {
        reg0.0.elevatorManager = null;
        // openGate@13319
        reg0.1.openGate(true, null);
      });
    } else {
      if (success.0 != null) {
      }
      if (null != null) {
      }
      if (null == null) {
      }
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ui/input/persona/PersonaController.hx";
      new dynobj@10325()["lineNumber"] = 608;
      new dynobj@10325()["className"] = "ui.input.persona.PersonaController";
      new dynobj@10325()["methodName"] = "useInstanceElevator";
      trace("WARNING: No entrance elevator found in special props of " + null);
      success.1.elevatorManager = null;
    }
  });
}

static function <none>(_: other) {
  reg0.3.elevatorManager = null;
}

static function <none>(ok: other, _: Bool) {
  if (!reg1) {
    return;
  }
  // syncWorld@4965
  ok.3.game.syncWorld();
  // openGate@13319
  ok.2.openGate(true, null);
  if (ok.4 != null) {
    // getSystemObj@9468
    var to = ok.1.getSystemObj(ok.0, 20);
    ok.3.elevatorManager = new gfx.ElevatorManager@2332(to);
    // closeGate@13320
    ok.3.elevatorManager.closeGate(true, null);
    // closure : <none>@42622
    // openGate@13319
    ok.3.elevatorManager.openGate(null, (_: other) -> {
      reg0.3.elevatorManager = null;
    });
  }
}

static function <none>(_: other) {
  reg0.4.elevatorManager = null;
  var posOrient = null;
  // from@19646
  // getSystemPrefab@9467
  var prefab = reg0.1.getSystemPrefab(reg0.0, 20, from([unknown enum variant]));
  if (prefab != null) {
    // getAbsPos@4870
    var absPos = prefab.getAbsPos(null);
    // getAbsPos@3919
    // getDirection@4186
    var dir = reg0.2.getAbsPos().getDirection();
    // getDirection@4186
    // math_atan2@16707
    var da = math_atan2(dir.y * absPos.getDirection().z - dir.z * absPos.getDirection().y * 0 + dir.z * absPos.getDirection().x - dir.x * absPos.getDirection().z * 0 + dir.x * absPos.getDirection().y - dir.y * absPos.getDirection().x * 1, absPos.getDirection().x * dir.x + absPos.getDirection().y * dir.y + absPos.getDirection().z * dir.z);
    var m = new h3d.MatrixImpl@649();
    // initRotationZ@4152
    m.initRotationZ(da);
    // getAbsPos@3919
    new h3d.VectorImpl@664(0, 0, 0).x = reg0.2.getAbsPos()._41;
    new h3d.VectorImpl@664(0, 0, 0).y = reg0.2.getAbsPos()._42;
    new h3d.VectorImpl@664(0, 0, 0).z = reg0.2.getAbsPos()._43;
    // getScene@3918
    if (reg0.2.getScene() == null) {
    }
    var _this.x = reg0.4.persona.x - new h3d.VectorImpl@664(reg38.x - reg0.2.getScene().x, reg38.y - reg0.2.getScene().y, reg38.z - reg0.2.getScene().z).x;
    var _this.y = reg0.4.persona.y - new h3d.VectorImpl@664(reg38.x - reg0.2.getScene().x, reg38.y - reg0.2.getScene().y, reg38.z - reg0.2.getScene().z).y;
    var _this.z = reg0.4.persona.z - new h3d.VectorImpl@664(reg38.x - reg0.2.getScene().x, reg38.y - reg0.2.getScene().y, reg38.z - reg0.2.getScene().z).z;
    // getServerGlobalPosition@5631
    var pos = reg0.1.getServerGlobalPosition(new h3d.VectorImpl@664(absPos._41 + _this.x * m._11 + _this.y * m._21 + _this.z * m._31, absPos._42 + _this.x * m._12 + _this.y * m._22 + _this.z * m._32, absPos._43 + _this.x * m._13 + _this.y * m._23 + _this.z * m._33));
    var orient = new h3d.VectorImpl@664(reg0.4.persona.rotateX * m._11 + reg0.4.persona.rotateY * m._21 + reg0.4.persona.rotateZ * m._31, reg0.4.persona.rotateX * m._12 + reg0.4.persona.rotateY * m._22 + reg0.4.persona.rotateZ * m._32, reg0.4.persona.rotateX * m._13 + reg0.4.persona.rotateY * m._23 + reg0.4.persona.rotateZ * m._33);
    posOrient = {qw: new h3d.Quat@656(orient, null).w, qx: new h3d.Quat@656(orient, null).x, qy: new h3d.Quat@656(orient, null).y, qz: new h3d.Quat@656(orient, null).z, x: pos.x, y: pos.y, z: pos.z};
  }
  // closure capture
  <construct0>().0 = reg0.0;
  // closure capture
  <construct0>().1 = reg0.1;
  // closure capture
  <construct0>().2 = reg0.3;
  // closure capture
  <construct0>().3 = reg0.4;
  // closure capture
  <construct0>().4 = prefab;
  // closure : <none>@42621
  // teleportTo@9521
  reg0.1.teleportTo(reg0.0, posOrient, (ok: other, _: Bool) -> {
    if (!reg1) {
      return;
    }
    // syncWorld@4965
    ok.3.game.syncWorld();
    // openGate@13319
    ok.2.openGate(true, null);
    if (ok.4 != null) {
      // getSystemObj@9468
      var to = ok.1.getSystemObj(ok.0, 20);
      ok.3.elevatorManager = new gfx.ElevatorManager@2332(to);
      // closeGate@13320
      ok.3.elevatorManager.closeGate(true, null);
      // closure : <none>@42622
      // openGate@13319
      ok.3.elevatorManager.openGate(null, (_: other) -> {
        reg0.3.elevatorManager = null;
      });
    }
  });
}

