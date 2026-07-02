// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.roaming.$DefaultBehavior extends hl.Class {

  dynamic function __constructor__(_: ent.Roaming) {
    this.searchTime = 0;
    this.accFactor = 0;
    this.aggroIdleTime = 0;
    this.nextPatrolTime = -1;
    this.nextAttackTime = -1;
    // __constructor__@13311
    __constructor__(this, roaming);
    this.randomFactor0 = random();
    this.randomFactor1 = random();
  }

  dynamic function vectorRotateAround(axis: h3d.VectorImpl, angle: Float): h3d.VectorImpl {
    // math_cos@16700
    // math_sin@16701
    // math_sqrt@15808
    var _this._11 = math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._12 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._13 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._14 = 0;
    var _this._21 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._22 = math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._23 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._24 = 0;
    var _this._31 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._32 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._33 = math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._34 = 0;
    var _this._41 = 0;
    var _this._42 = 0;
    var _this._43 = 0;
    var _this._44 = 1;
    v.x = v.x * _this._11 + v.y * _this._21 + v.z * _this._31 + _this._41;
    v.y = v.x * _this._12 + v.y * _this._22 + v.z * _this._32 + _this._42;
    v.z = v.x * _this._13 + v.y * _this._23 + v.z * _this._33 + _this._43;
    return v;
  }

  dynamic function getUnitCenter(): h3d.VectorImpl {
    var up.x = u.rotateUpX;
    var up.y = u.rotateUpY;
    var up.z = u.rotateUpZ;
    var pos.x = u.x;
    var pos.y = u.y;
    var pos.z = u.z;
    // getBounds@5385
    return new h3d.VectorImpl@664(pos.x + up.x * u.getBounds(null).zMax - u.getBounds(null).zMin, pos.y + up.y * u.getBounds(null).zMax - u.getBounds(null).zMin, pos.z + up.z * u.getBounds(null).zMax - u.getBounds(null).zMin);
  }
}

class ent.roaming.DefaultBehavior extends ent.roaming.Behavior {
  var target: ent.UnitFps;
  var movementTarget: h3d.VectorImpl;
  var lastPosition: h3d.VectorImpl;
  var nextAttackTime: Float;
  var attackTime: Float;
  var nextPatrolTime: Float;
  var patrolTarget: h3d.VectorImpl;
  var upSpeed: Float;
  var randomFactor0: Float;
  var randomFactor1: Float;
  var aggroIdleTime: Float;
  var accFactor: Float;
  var searchTime: Float;

  static function __constructor__(roaming: ent.roaming.DefaultBehavior, _: ent.Roaming) {
    this.searchTime = 0;
    this.accFactor = 0;
    this.aggroIdleTime = 0;
    this.nextPatrolTime = -1;
    this.nextAttackTime = -1;
    // __constructor__@13311
    __constructor__(this, roaming);
    this.randomFactor0 = random();
    this.randomFactor1 = random();
  }

  static function vectorRotateAround(v: h3d.VectorImpl, axis: h3d.VectorImpl, angle: Float): h3d.VectorImpl {
    // math_cos@16700
    // math_sin@16701
    // math_sqrt@15808
    var _this._11 = math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._12 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._13 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._14 = 0;
    var _this._21 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._22 = math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._23 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._24 = 0;
    var _this._31 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._32 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._33 = math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._34 = 0;
    var _this._41 = 0;
    var _this._42 = 0;
    var _this._43 = 0;
    var _this._44 = 1;
    v.x = v.x * _this._11 + v.y * _this._21 + v.z * _this._31 + _this._41;
    v.y = v.x * _this._12 + v.y * _this._22 + v.z * _this._32 + _this._42;
    v.z = v.x * _this._13 + v.y * _this._23 + v.z * _this._33 + _this._43;
    return v;
  }

  static function getUnitCenter(u: ent.UnitFps): h3d.VectorImpl {
    var up.x = u.rotateUpX;
    var up.y = u.rotateUpY;
    var up.z = u.rotateUpZ;
    var pos.x = u.x;
    var pos.y = u.y;
    var pos.z = u.z;
    // getBounds@5385
    return new h3d.VectorImpl@664(pos.x + up.x * u.getBounds(null).zMax - u.getBounds(null).zMin, pos.y + up.y * u.getBounds(null).zMax - u.getBounds(null).zMin, pos.z + up.z * u.getBounds(null).zMax - u.getBounds(null).zMin);
  }

  function get_attackReady(): Bool {
    return false;
  }

  function isValidTarget(_: ent.UnitFps): Bool {
    if (u != null) {
      // get_killed@10002
    }
    if (u.get_killed()) {
      return false;
    }
    return false;
    // getUnitCenter@28139
    // hasLineOfSightTo@28137
    if (!this.hasLineOfSightTo(getUnitCenter(u))) {
      return false;
    }
    return true;
  }

  function canAggro(scaleDist: ent.UnitFps, _: other): Bool {
    scaleDist = if (scaleDist == null) {
      1;
    } else {
      scaleDist;
    };
    // isValidTarget@28111
    if (!this.isValidTarget(u)) {
      return false;
    }
    // rawDistance@5420
    var dist = this.roaming.rawDistance(u);
    // getAttribute@13271
    return false;
    // getRotation@8738
    var _this.x = 1 - 2 * this.roaming.getRotation().y * this.roaming.getRotation().y + this.roaming.getRotation().z * this.roaming.getRotation().z;
    var _this.y = 2 * this.roaming.getRotation().x * this.roaming.getRotation().y + this.roaming.getRotation().z * this.roaming.getRotation().w;
    var _this.z = 2 * this.roaming.getRotation().x * this.roaming.getRotation().z - this.roaming.getRotation().y * this.roaming.getRotation().w;
    if (u.cinematicSystem != null) {
    }
    if (u.currentSystem != this.roaming.rotateZ()) {
      if (u.cinematicSystem != null) {
      }
      if (u.cinematicSystem != null) {
      }
      if (u.cinematicSystem != null) {
      }
    }
    // math_sqrt@15808
    var dirTo.x = u.currentSystem.x - this.roaming.rotateZ().x - this.roaming.x * 1 / math_sqrt(0);
    var dirTo.y = u.currentSystem.y - this.roaming.rotateZ().y - this.roaming.y * 1 / math_sqrt(0);
    var dirTo.z = u.currentSystem.z - this.roaming.rotateZ().z - this.roaming.z * 1 / math_sqrt(0);
    return false;
    return true;
  }

  function mustDeAggro(_: ent.UnitFps): Bool {
    // canAggro@28112
    return !this.canAggro(u, 1.5);
  }

  function canAttack(_: ent.UnitFps): Bool {
    // isValidTarget@28111
    if (this.isValidTarget(u)) {
      // isCloseEnoughToAttack@28115
    }
    if (this.isCloseEnoughToAttack(u)) {
    }
    return false;
  }

  function isCloseEnoughToAttack(_: ent.UnitFps): Bool {
    // rawDistance@5420
    return false;
  }

  function syncAnim() {
    switch (this.jobKind.constructorIndex) {
      case 0:
        // play@5437
        this.roaming.play("Idle", null);
      case 1:
        // play@5437
        this.roaming.play("Walk", null);
      case 2:
        // play@5437
        this.roaming.play("Run", null);
      case 3:
        // closure : onAttackEnd@28117
        new dynobj@10325()["onEnd"] = this.onAttackEnd;
        // closure : <none>@28427
        new dynobj@10325()["allowBreak"] = () -> {
          return true;
        };
        // play@5437
        this.roaming.play("Attack", new dynobj@10325());
      case 4:
        new dynobj@10325()["loop"] = false;
        // closure : onAttackEnd@28117
        new dynobj@10325()["onEnd"] = this.onAttackEnd;
        // closure : <none>@28428
        new dynobj@10325()["allowBreak"] = () -> {
          return true;
        };
        // play@5437
        this.roaming.play("Hurt", new dynobj@10325());
      case 5:
        new dynobj@10325()["loop"] = false;
        // play@5437
        this.roaming.play("Death", new dynobj@10325());
      case 6:
        // play@5437
        this.roaming.play("Run", null);
      case 7:
        new dynobj@10325()["loop"] = true;
        // play@5437
        this.roaming.play("IdleBreak", new dynobj@10325());
      case 8:
        // play@5437
        this.roaming.play("Idle", null);
    }
    if (this.roaming.obj.currentAnimation != null) {
      this.roaming.obj.currentAnimation.speed = this.getAnimSpeed();
    }
    this.roaming.baseAnimSpeed = null;
  }

  function onAttackEnd() {
    // getAttribute@13271
    this.nextAttackTime = sys_time() + this.roaming.getAttribute("AttackDelay");
    // set_jobKind@13304
    this.aggroIdleTime = 0.4;
  }

  function onAnimEvent(_: <none>) {
    if (name == "hit") {
      if (this.jobKind == [unknown enum variant]) {
        // rawDistance@5420
        if (this.target != null) {
          // getHitDamages@13273
          // takeDamages@10022
          this.target.takeDamages(this.roaming.getHitDamages());
        }
      }
    }
  }

  function getMoveSpeed(): Float {
    if (this.jobKind == [unknown enum variant]) {
    }
    // getAttribute@13271
    return this.roaming.getAttribute("MoveSpeed");
  }

  function getAnimSpeed(): Float {
    return 1;
  }

  function updateMovement(_: Float) {
    // hasAuthority@28124
    if (!this.hasAuthority()) {
      return;
    }
    var velocity = new h3d.VectorImpl@664(0, 0, 0);
    var currPos = new h3d.VectorImpl@664(this.roaming.x, this.roaming.y, this.roaming.z);
    // getRotation@8738
    var dir = new h3d.VectorImpl@664(1 - 2 * this.roaming.getRotation().y * this.roaming.getRotation().y + this.roaming.getRotation().z * this.roaming.getRotation().z, 2 * this.roaming.getRotation().x * this.roaming.getRotation().y + this.roaming.getRotation().z * this.roaming.getRotation().w, 2 * this.roaming.getRotation().x * this.roaming.getRotation().z - this.roaming.getRotation().y * this.roaming.getRotation().w);
    this.lastPosition = currPos;
    if (this.movementTarget != null) {
      var reachDistance = 1;
      // getUnitCenter@28139
      var _this.x = this.movementTarget.x - currPos.x;
      var _this.y = this.movementTarget.y - currPos.y;
      var _this.z = this.movementTarget.z - currPos.z;
      _this.z = 0;
    } else {
      // math_sqrt@15808
    }
    dir = new h3d.VectorImpl@664(_this.x * 1 / math_sqrt(0), _this.y * 1 / math_sqrt(0), _this.z * 1 / math_sqrt(0));
    this.accFactor = this.accFactor + 3 * dt;
    var up.x = this.roaming.rotateUpX;
    var up.y = this.roaming.rotateUpY;
    var up.z = this.roaming.rotateUpZ;
    var wiggleAngle = 10 + 2 * this.randomFactor0 - 1 * 3.141592653589793 / 180;
    // math_sqrt@15808
    var k = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z) / $Const.Roaming_MeleeMinDist * this.accFactor;
    wiggleAngle = wiggleAngle * k;
    var wiggleFreq = 2 + this.randomFactor1 - 0.5;
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_sqrt@15808
    dir.x = dir.x * math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + dir.y * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + dir.z * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) - -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + 0;
    dir.y = dir.x * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) - -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + dir.y * math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + dir.z * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + 0;
    dir.z = dir.x * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + dir.y * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) - -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + dir.z * math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(wiggleAngle * math_sin(sys_time() * wiggleFreq * 3.141592653589793)) + 0;
    if (this.roaming.obj.currentAnimation != null) {
      this.roaming.obj.currentAnimation.speed = this.accFactor * this.getAnimSpeed();
    }
    this.roaming.baseAnimSpeed = null;
    velocity = new h3d.VectorImpl@664(velocity.x + dir.x * this.getMoveSpeed() * this.accFactor, velocity.y + dir.y * this.getMoveSpeed() * this.accFactor, velocity.z + dir.z * this.getMoveSpeed() * this.accFactor);
    // getUnits@9605
    while (this.building.getUnits().length > 0) {
      if (this.building.getUnits().length <= 0) {
        var u = null;
      }
      u = this.building.getUnits().array[0];
      0++;
      if (u == this.roaming) {
        continue;
      }
      _this.x = u.x - currPos.x;
      _this.y = u.y - currPos.y;
      _this.z = u.z - currPos.z;
      // math_sqrt@15808
      var dist = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
      var dmin = $Const.Roaming_RepelRange;
      // math_sqrt@15808
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      velocity = new h3d.VectorImpl@664(velocity.x - _this.x * this.accFactor * dmin / dist, velocity.y - _this.y * this.accFactor * dmin / dist, velocity.z - _this.z * this.accFactor * dmin / dist);
    }
    dir = new h3d.VectorImpl@664(velocity.x, velocity.y, velocity.z);
    // math_sqrt@15808
    dir.x = dir.x * 1 / math_sqrt(0);
    dir.y = dir.y * 1 / math_sqrt(0);
    dir.z = dir.z * 1 / math_sqrt(0);
    this.movementTarget = null;
    this.accFactor = 0;
    if (this.roaming.obj.currentAnimation != null) {
      this.roaming.obj.currentAnimation.speed = this.getAnimSpeed();
    }
    this.upSpeed = this.upSpeed - $Const.PlanetPseudoGravity * dt;
    this.upSpeed = this.upSpeed - $Const.PlanetPseudoGravity * dt;
    velocity.z = velocity.z + this.upSpeed;
    _this.x = velocity.x * dt;
    _this.y = velocity.y * dt;
    _this.z = velocity.z * dt;
    // math_sqrt@15808
    var movementDistance = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    var stepLen = $Const.PersonaCollisionMinimumDepth;
    // math_ceil@621
    var stepCount = if (math_ceil(movementDistance / stepLen) > 1) {
      math_ceil(movementDistance / stepLen);
    } else {
      1;
    };
    // toMatrix@4363
    this.roaming.prevPos().toMatrix(null)._41 = this.roaming.x;
    this.roaming.prevPos().toMatrix(null)._42 = this.roaming.y;
    this.roaming.prevPos().toMatrix(null)._43 = this.roaming.z;
    var sysMat = this.roaming.prevPos().toMatrix(null);
    var stepDt = dt / stepCount;
    var step = 0;
    while (stepCount > step) {
      step++;
      sysMat._41 = currPos.x;
      sysMat._42 = currPos.y;
      sysMat._43 = currPos.z;
      currPos = new h3d.VectorImpl@664(currPos.x + _this.x * 1 / reg120, currPos.y + _this.y * 1 / reg120, currPos.z + _this.z * 1 / reg120);
      // solvePhysicsFPS@5352
      var response = solvePhysicsFPS($Game._inst.physics, sysMat, this.roaming.standBody, currPos, stepDt);
      currPos = response.dest;
      if (response.flags && 1 != 0) {
        if (response.flags && 2 == 0) {
          this.upSpeed = 0;
        }
      }
    }
    // getOrientLerp@28123
    // _setPosOrient@8809
    this.roaming._setPosOrient(this.roaming.locationId, {qw: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y + this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z, 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).x * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y + this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).w, 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).x * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z - this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).w), null).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y + this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z, 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).x * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y + this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).w, 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).x * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z - this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).w), null).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y + this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z, 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).x * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y + this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).w, 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).x * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z - this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).w), null).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y + this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z, 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).x * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y + this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).w, 2 * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).x * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).z - this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).y * this.getOrientLerp(new h3d.VectorImpl@664(currPos.x + dir.x, currPos.y + dir.y, currPos.z + dir.z)).w), null).z, x: currPos.x, y: currPos.y, z: currPos.z});
  }

  function orientTo(_: h3d.VectorImpl) {
    // hasAuthority@28124
    if (!this.hasAuthority()) {
      return;
    }
    // getOrientLerp@28123
    // isNearlyZero@17607
    if (isNearlyZero(1 - 2 * this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).y + this.getOrientLerp(targetPos).z * this.getOrientLerp(targetPos).z - this.roaming.rotateX, 0.0001)) {
      // isNearlyZero@17607
      if (isNearlyZero(2 * this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).y + this.getOrientLerp(targetPos).z * this.getOrientLerp(targetPos).w - this.roaming.rotateY, reg27)) {
        // isNearlyZero@17607
        if (isNearlyZero(2 * this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).z - this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).w - this.roaming.rotateZ, reg29)) {
          // isNearlyZero@17607
          if (isNearlyZero(2 * this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).z + this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).w - this.roaming.rotateUpX, reg30)) {
            // isNearlyZero@17607
            if (isNearlyZero(2 * this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).z - this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).w - this.roaming.rotateUpY, reg31)) {
              // isNearlyZero@17607
              if (isNearlyZero(1 - 2 * this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).x + this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).y - this.roaming.rotateUpZ, reg32)) {
                // isNearlyZero@17607
                if (isNearlyZero(0 - this.roaming.tiltX, reg33)) {
                  // isNearlyZero@17607
                }
              }
            }
          }
        }
      }
    }
    if (!isNearlyZero(0 - this.roaming.tiltY, reg35)) {
      // _orientTo@8810
      _orientTo(this.roaming, this.roaming.locationId, 1 - 2 * this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).y + this.getOrientLerp(targetPos).z * this.getOrientLerp(targetPos).z, 2 * this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).y + this.getOrientLerp(targetPos).z * this.getOrientLerp(targetPos).w, 2 * this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).z - this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).w, 2 * this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).z + this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).w, 2 * this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).z - this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).w, 1 - 2 * this.getOrientLerp(targetPos).x * this.getOrientLerp(targetPos).x + this.getOrientLerp(targetPos).y * this.getOrientLerp(targetPos).y, 0, 0);
    }
  }

  function getOrientLerp(_: h3d.VectorImpl): h3d.Quat {
    var dir = new h3d.VectorImpl@664(targetPos.x - this.roaming.x, targetPos.y - this.roaming.y, targetPos.z - this.roaming.z);
    var to = new h3d.Quat@656(null, null, null, null);
    to = new h3d.Quat@656(dir, null);
    var rotQ = new h3d.Quat@656(null, null, null, null);
    rotQ = new h3d.Quat@656(new h3d.VectorImpl@664(this.roaming.rotateX, this.roaming.rotateY, this.roaming.rotateZ), new h3d.VectorImpl@664(this.roaming.rotateUpX, this.roaming.rotateUpY, this.roaming.rotateUpZ));
    rotQ.x = rotQ.x * 1 - 0.2 + to.x * -0.2;
    rotQ.y = rotQ.y * 1 - 0.2 + to.y * -0.2;
    rotQ.z = rotQ.z * 1 - 0.2 + to.z * -0.2;
    rotQ.w = rotQ.w * 1 - 0.2 + to.w * -0.2;
    // normalize@4350
    rotQ.normalize();
    return rotQ;
  }

  function hasAuthority(): Bool {
    // clientAuthority@13260
    return this.roaming.clientAuthority($Game._inst.me);
  }

  function updateJob(_: Float) {
    switch (this.jobKind.constructorIndex) {
      case 0:
        this.movementTarget = null;
        // checkTarget@28131
        this.checkTarget();
        if (this.target == null) {
          // checkPatrol@28132
          this.checkPatrol();
        } else {
          // orientTo@28122
          this.orientTo(new h3d.VectorImpl@664(this.target.x, this.target.y, this.target.z));
        }
      case 1:
        // checkTarget@28131
        this.checkTarget();
        if (this.target == null) {
          // updatePatrol@28133
          this.updatePatrol(dt);
        }
      case 2:
        // updateAggro@28134
        this.updateAggro(dt);
      case 3:
        this.updateAttack(dt);
      case 4:
      case 5:
        this.target = null;
        this.movementTarget = null;
      case 6:
        // updateSearchRun@28128
        this.updateSearchRun(dt);
      case 7:
        // updateSearchLooking@28129
        this.updateSearchLooking(dt);
      case 8:
        // updateAggroIdle@28135
        this.updateAggroIdle(dt);
    }
    // updateMovement@28121
    this.updateMovement(dt);
  }

  function startSearch() {
    if (this.movementTarget != null) {
    }
    // set_jobKind@13304
    this.searchTime = 5;
  }

  function canSearch(): Bool {
    if (this.target != null) {
      // get_killed@10002
    }
    if (!this.target.get_killed()) {
    }
    return false;
  }

  function updateSearchRun(_: Float) {
    this.searchTime = this.searchTime - dt;
    // canSearch@28127
    if (!this.canSearch()) {
      // set_jobKind@13304
      this.target = null;
      return;
    }
    if (this.movementTarget != null) {
      // math_sqrt@15808
    }
    if (true) {
      this.movementTarget = null;
      // set_jobKind@13304
      return;
    }
    // checkTarget@28131
    this.checkTarget();
  }

  function updateSearchLooking(_: Float) {
    this.searchTime = this.searchTime - dt;
    // canSearch@28127
    if (!this.canSearch()) {
      // set_jobKind@13304
      this.target = null;
      return;
    }
    if (this.movementTarget == null) {
      // tryLookAhead@28130
      var laPos = this.tryLookAhead();
      if (laPos != null) {
        this.movementTarget = laPos;
      }
    }
    if (this.movementTarget != null) {
      // set_jobKind@13304
      return;
    }
    // checkTarget@28131
    this.checkTarget();
  }

  function tryLookAhead(): h3d.VectorImpl {
    // getUnitCenter@28139
    var meCenter = getUnitCenter(this.roaming);
    // getUnitCenter@28139
    var targetCenter = getUnitCenter(this.target);
    var coneWidth = 2.0943951023931953;
    var angle = coneWidth * random() - 0.5;
    // toMatrix@4363
    var sysMat = this.roaming.prevPos().toMatrix(null);
    sysMat._41 = this.roaming.x;
    sysMat._42 = this.roaming.y;
    sysMat._43 = this.roaming.z;
    // math_sqrt@15808
    var dir.x = targetCenter.x - meCenter.x * 1 / math_sqrt(0);
    var dir.y = targetCenter.y - meCenter.y * 1 / math_sqrt(0);
    var dir.z = targetCenter.z - meCenter.z * 1 / math_sqrt(0);
    var up.x = sysMat._31;
    var up.y = sysMat._32;
    var up.z = sysMat._33;
    // math_sqrt@15808
    up.x = up.x * 1 / math_sqrt(0);
    up.y = up.y * 1 / math_sqrt(0);
    up.z = up.z * 1 / math_sqrt(0);
    // math_cos@16700
    // math_sin@16701
    // math_sqrt@15808
    dir.x = dir.x * math_cos(angle) + -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) + dir.y * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) + -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(angle) + dir.z * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) - -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(angle) + 0;
    dir.y = dir.x * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) - -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(angle) + dir.y * math_cos(angle) + -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) + dir.z * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) + -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(angle) + 0;
    dir.z = dir.x * -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) + -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(angle) + dir.y * -up.y * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) - -up.x * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * math_sin(angle) + dir.z * math_cos(angle) + -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * -up.z * 1 / math_sqrt(-up.x * -up.x + -up.y * -up.y + -up.z * -up.z) * 1 - math_cos(angle) + 0;
    var ray = new h3d.col.Ray@1406();
    ray.px = meCenter.x;
    ray.py = meCenter.y;
    ray.pz = meCenter.z;
    ray.lx = meCenter.x + dir.x - meCenter.x;
    ray.ly = meCenter.y + dir.y - meCenter.y;
    ray.lz = meCenter.z + dir.z - meCenter.z;
    // normalize@7425
    ray.normalize();
    // math_sqrt@15808
    var meToTargetDistance = math_sqrt(targetCenter.x - meCenter.x * targetCenter.x - meCenter.x + targetCenter.y - meCenter.y * targetCenter.y - meCenter.y + targetCenter.z - meCenter.z * targetCenter.z - meCenter.z);
    if (null == null) {
    } else {
      // closure : <none>@28429
    }
    // rayIntersectionEx@5347
    var hitDistance = rayIntersectionEx($Game._inst.physics, ray, meToTargetDistance, null, null.<none>);
    hitDistance = meToTargetDistance;
    var margin = 1;
    hitDistance = 0;
    var lookAheadPos = new h3d.VectorImpl@664(ray.px + hitDistance * ray.lx, ray.py + hitDistance * ray.ly, ray.pz + hitDistance * ray.lz);
    // hasLineOfSightFromTo@28138
    if (this.hasLineOfSightFromTo(lookAheadPos, targetCenter)) {
      return lookAheadPos;
    }
    return null;
  }

  function checkTarget() {
    // isValidTarget@28111
    if (!reg1.isValidTarget(this.target)) {
      // alloc_array@333
      // <none>@334
      var targets = <none>(alloc_array([missing expr], 0));
      if (this.building.players == null) {
      }
      while (this.building.players.array.length > 0) {
        reg14++;
        if (this.building.players.array.length <= 0) {
          var p = null;
        }
        p = this.building.players.array.array[0];
        // canAggro@28112
        if (reg1.canAggro(p.persona, null)) {
          // push@64
        }
      }
      if (targets.length > 0) {
        // closure : <none>@28430
        if (this.<none> == null) {
        } else {
          // closure : <none>@28431
        }
        // sort@68
        targets.sort(this.<none>.<none>);
        if (targets.length <= 0) {
        }
        this.target = targets.array[0].persona;
      }
    }
    if (this.target != null) {
      if (this.canAttack(this.target)) {
        // get_attackReady@28110
        if (reg1.get_attackReady()) {
          this.attackTime = 0;
          // set_jobKind@13304
        }
      } else {
        // canAggro@28112
        if (reg1.canAggro(this.target, null)) {
          // set_jobKind@13304
        }
      }
      return;
    }
  }

  function checkPatrol() {
    var range = random() * 5;
    // srand@20919
    // srand@20919
    // math_sqrt@15808
    var dir.x = srand(null) * 1 / math_sqrt(0) * range;
    var dir.y = srand(null) * 1 / math_sqrt(0) * range;
    var dir.z = 0 * 1 / math_sqrt(0) * range;
    var spawnPos.x = this.roaming.spawnPoint.x;
    var spawnPos.y = this.roaming.spawnPoint.y;
    var spawnPos.z = this.roaming.spawnPoint.z;
    var up.x = this.roaming.rotateUpX;
    var up.y = this.roaming.rotateUpY;
    var up.z = this.roaming.rotateUpZ;
    // hasLineOfSightTo@28137
    if (this.hasLineOfSightTo(new h3d.VectorImpl@664(spawnPos.x + up.x, spawnPos.y + up.y, spawnPos.z + up.z))) {
      this.patrolTarget = new h3d.VectorImpl@664(spawnPos.x + dir.x, spawnPos.y + dir.y, spawnPos.z + dir.z);
      // set_jobKind@13304
    } else {
      this.nextPatrolTime = sys_time() + 1;
    }
  }

  function updatePatrol(_: Float) {
    this.movementTarget = this.patrolTarget;
    if (this.patrolTarget == null) {
      // set_jobKind@13304
      return;
    }
    var currPos.x = this.roaming.x;
    var currPos.y = this.roaming.y;
    var currPos.z = this.roaming.z;
    // math_sqrt@15808
    if (0.1 <= math_sqrt(currPos.x - this.patrolTarget.x * currPos.x - this.patrolTarget.x + currPos.y - this.patrolTarget.y * currPos.y - this.patrolTarget.y + currPos.z - this.patrolTarget.z * currPos.z - this.patrolTarget.z)) {
      if (this.accFactor == 1) {
        if (this.lastPosition != null) {
          // math_sqrt@15808
        }
      }
    }
    if (!true) {
    }
    this.nextPatrolTime = sys_time() + 3 + random() * 5;
    // set_jobKind@13304
  }

  function updateAggro(_: Float) {
    // mustDeAggro@28113
    if (this.mustDeAggro(this.target)) {
      if (this.target != null) {
        // get_killed@10002
      }
      if (this.target.get_killed()) {
        this.target = null;
        // set_jobKind@13304
      } else {
        // startSearch@28126
        this.startSearch();
      }
      return;
    }
    // isCloseEnoughToAttack@28115
    if (this.isCloseEnoughToAttack(this.target)) {
      // get_attackReady@28110
      if (this.get_attackReady()) {
        // set_jobKind@13304
      } else {
        // set_jobKind@13304
        this.aggroIdleTime = 0.4;
      }
      return;
    }
    this.movementTarget = new h3d.VectorImpl@664(this.target.x, this.target.y, this.target.z);
  }

  function updateAggroIdle(_: Float) {
    // mustDeAggro@28113
    if (this.mustDeAggro(this.target)) {
      if (this.target != null) {
        // get_killed@10002
      }
      if (this.target.get_killed()) {
        this.target = null;
        // set_jobKind@13304
      } else {
        // startSearch@28126
        this.startSearch();
      }
      return;
    }
    // isCloseEnoughToAttack@28115
    if (this.isCloseEnoughToAttack(this.target)) {
      // get_attackReady@28110
      if (this.get_attackReady()) {
        // set_jobKind@13304
        return;
      }
    } else {
      // set_jobKind@13304
      return;
    }
    this.movementTarget = null;
    // orientTo@28122
    this.orientTo(new h3d.VectorImpl@664(this.target.x, this.target.y, this.target.z));
    this.aggroIdleTime = this.aggroIdleTime - dt;
  }

  function updateAttack(_: Float) {
    this.movementTarget = null;
    // orientTo@28122
    this.orientTo(new h3d.VectorImpl@664(this.target.x, this.target.y, this.target.z));
  }

  function hasLineOfSightTo(_: h3d.VectorImpl): Bool {
    // getUnitCenter@28139
    // hasLineOfSightFromTo@28138
    return this.hasLineOfSightFromTo(getUnitCenter(this.roaming), targetPos);
  }

  function hasLineOfSightFromTo(targetPos: h3d.VectorImpl, _: h3d.VectorImpl): Bool {
    var ray = new h3d.col.Ray@1406();
    ray.px = fromPos.x;
    ray.py = fromPos.y;
    ray.pz = fromPos.z;
    ray.lx = targetPos.x - fromPos.x;
    ray.ly = targetPos.y - fromPos.y;
    ray.lz = targetPos.z - fromPos.z;
    // normalize@7425
    ray.normalize();
    // math_sqrt@15808
    // from@19646
    if (null == null) {
    } else {
      // closure : <none>@28432
    }
    // rayIntersectionEx@5347
    if (rayIntersectionEx($Game._inst.physics, ray, math_sqrt(targetPos.x - fromPos.x * targetPos.x - fromPos.x + targetPos.y - fromPos.y * targetPos.y - fromPos.y + targetPos.z - fromPos.z * targetPos.z - fromPos.z), from([unknown enum variant]), null.<none>) == -1) {
    }
    return false;
  }
}

static function <none>(): Bool {
  return true;
}

static function <none>(): Bool {
  return true;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(a: ent.roaming.DefaultBehavior, b: st.Player, _: st.Player): Int {
  // rawDistance@5420
  // rawDistance@5420
  return -1;
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

