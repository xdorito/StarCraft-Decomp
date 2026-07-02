// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.CinematicSequence extends lib.GameAccess {
  var ship: ent.Ship;
  var path: other;
  var ended: Bool;

  static function __constructor__(ship: ent.ux.CinematicSequence, _: ent.Ship) {
    this.ended = false;
    this.ship = ship;
    this.onStart();
    this.path = this.createPath();
  }

  function get_isMine(): Bool {
    if (this.ship == $Game._inst.me.currentShip) {
    }
    return false;
  }

  function update(_: Float) {
    // followPath@9418
    this.followPath(dt);
    var e = this.doUpdate(dt);
    if (e) {
      // end@9417
      this.end();
    }
  }

  function end() {
    if (this.ended) {
      return;
    }
    this.ended = true;
    this.onEnd();
    this.path = null;
    // initHud@9098
    this.ship.initHud(null);
  }

  function followPath(_: Float) {
    if (this.path == null) {
      return;
    }
    // getTargetSpeed@9439
    var targetSpeed = this.path.path.getTargetSpeed(this.path.currDist) * $Const.DISTANCE_TO_NANOPARSEC;
    // getNextT@9441
    var t = 1 - this.path.path.getNextT(this.path.currDist);
    // easingOutCircular@22915
    var braking = easingOutCircular(t, null, null, null);
    braking = 0.0000000001;
    this.ship.boosting = 0;
    var diff = targetSpeed - this.path.currSpeed * dt / braking;
    if (1 != 1) {
      this.path.currSpeed = targetSpeed;
    } else {
      this.path.currSpeed = this.path.currSpeed + diff;
    }
    this.ship.__host = null;
    // set_maxSpeed@8792
    // set_thrust@8726
    this.ship.__host = this.ship.__host;
    var prevDist = this.path.currDist;
    this.path.currDist = this.path.currDist + this.ship.thrust * this.path.currSpeed * dt / $Const.DISTANCE_TO_NANOPARSEC;
    var rotQ = new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ));
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ));
    if (prevDist == 0) {
      rotQ = q;
    }
    // math_pow@620
    // slerp@4355
    rotQ.slerp(rotQ, rotQ, 1 - math_pow(1 - $Const.ShipOrientUpForceSpace, dt * hxd.$Timer.wantedFPS));
    // normalize@4350
    rotQ.normalize();
    var _this.x = 1 - 2 * rotQ.y * rotQ.y + rotQ.z * rotQ.z;
    var _this.y = 2 * rotQ.x * rotQ.y + rotQ.z * rotQ.w;
    var _this.z = 2 * rotQ.x * rotQ.z - rotQ.y * rotQ.w;
    var rotUp.x = 2 * rotQ.x * rotQ.z + rotQ.y * rotQ.w;
    var rotUp.y = 2 * rotQ.y * rotQ.z - rotQ.x * rotQ.w;
    var rotUp.z = 1 - 2 * rotQ.x * rotQ.x + rotQ.y * rotQ.y;
    _this.x = this.ship.rotateUpX;
    _this.y = this.ship.rotateUpY;
    _this.z = this.ship.rotateUpZ;
    var localCurrentRight.x = _this.y * this.ship.rotateZ - _this.z * this.ship.rotateY;
    var localCurrentRight.y = _this.z * this.ship.rotateX - _this.x * this.ship.rotateZ;
    var localCurrentRight.z = _this.x * this.ship.rotateY - _this.y * this.ship.rotateX;
    var maxRollInRad = $Const.ShipFollowPathMaxRollInDegrees * 3.141592653589793 / 180;
    // math_atan2@16707
    var rollAngle = math_atan2(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).y * this.ship.rotateZ - new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).z * this.ship.rotateY * _this.x + new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).z * this.ship.rotateX - new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).x * this.ship.rotateZ * _this.y + new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).x * this.ship.rotateY - new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).y * this.ship.rotateX * _this.z, this.ship.rotateX * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).x + this.ship.rotateY * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).y + this.ship.rotateZ * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).z);
    rollAngle = -maxRollInRad;
    rollAngle = maxRollInRad;
    var localNewRight.x = _this.y * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).z - _this.z * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).y;
    var localNewRight.y = _this.z * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).x - _this.x * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).z;
    var localNewRight.z = _this.x * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).y - _this.y * new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).x;
    _this.x = new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).y * localNewRight.z - new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).z * localNewRight.y;
    _this.y = new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).z * localNewRight.x - new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).x * localNewRight.z;
    _this.z = new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).x * localNewRight.y - new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ).y * localNewRight.x;
    var maxPitchInRad = $Const.ShipFollowPathMaxPitchInDegrees * 3.141592653589793 / 180;
    // math_sqrt@15808
    // math_sqrt@15808
    // math_acos@16705
    var pitchAngle = math_acos(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z) * math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z));
    pitchAngle = -maxPitchInRad;
    pitchAngle = maxPitchInRad;
    this.ship.__host = null;
    // getPosition@9435
    // getPosition@9435
    // math_sqrt@15808
    while (reg2.ship.externalTools.length > 0) {
      if (reg2.ship.externalTools.length <= 0) {
      }
      0++;
      // check@14
      if (ent.ux.tool.$Thruster.check(reg2.ship.externalTools.array[0])) {
      }
      if (null != null) {
        // setThrust@28440
        null.setThrust(reg2.ship.maxSpeed * reg2.ship.thrust / reg2.ship.maxSpeed * reg2.path.path.getPosition(reg2.path.currDist).x - reg2.path.path.getPosition(prevDist).x * 1 / math_sqrt(0) * _this.x + reg2.path.path.getPosition(reg2.path.currDist).y - reg2.path.path.getPosition(prevDist).y * 1 / math_sqrt(0) * _this.y + reg2.path.path.getPosition(reg2.path.currDist).z - reg2.path.path.getPosition(prevDist).z * 1 / math_sqrt(0) * _this.z / _this.x * _this.x + _this.y * _this.y + _this.z * _this.z, this.ship.boost, null);
      }
    }
    // set_x@8754
    // set_y@8755
    // set_z@8756
    // set_rotateX@8716
    // set_rotateY@8717
    // set_rotateZ@8718
    // set_rotateUpX@8719
    // set_rotateUpY@8720
    // set_rotateUpZ@8721
    // math_pow@620
    if (this.ship.tiltX != this.ship.tiltX + 1 - math_pow(1 - $Const.ShipControlTiltDelay, dt * hxd.$Timer.wantedFPS) * rollAngle - this.ship.tiltX) {
      // networkSetBit@5031
      this.ship.networkSetBit(14);
    }
    this.ship.tiltX = this.ship.tiltX + 1 - math_pow(1 - $Const.ShipControlTiltDelay, dt * hxd.$Timer.wantedFPS) * rollAngle - this.ship.tiltX;
    // math_pow@620
    if (this.ship.tiltY != this.ship.tiltY + 1 - math_pow(1 - $Const.ShipControlTiltDelay, dt * hxd.$Timer.wantedFPS) * pitchAngle - this.ship.tiltY) {
      // networkSetBit@5031
      this.ship.networkSetBit(15);
    }
    this.ship.tiltY = this.ship.tiltY + 1 - math_pow(1 - $Const.ShipControlTiltDelay, dt * hxd.$Timer.wantedFPS) * pitchAngle - this.ship.tiltY;
    this.ship.__host = this.ship.__host;
    // syncPosition@8731
    this.ship.syncPosition();
    if (this.path.path.changed) {
      // computeData@9429
      this.path.path.computeData();
    }
    if (this.path.path.samples.length <= this.path.path.samples.length - 1) {
    }
    this.path = null;
  }

  function createPath(): other {
    throw null
  }

  function onStart() {
    throw null
  }

  function doUpdate(_: Float): Bool {
    throw null
  }

  function onEnd() {
    throw null
  }
}

class ent.ux.$CinematicSequence extends hl.Class {

  dynamic function __constructor__(_: ent.Ship) {
    this.ended = false;
    this.ship = ship;
    this.onStart();
    this.path = this.createPath();
  }
}

