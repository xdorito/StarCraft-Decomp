// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.roaming.$CritterBehavior extends hl.Class {

  dynamic function __constructor__(_: ent.Roaming) {
    this.jumpMoveSpeed = 36;
    this.jumpAttackDist = 8;
    // __constructor__@28141
    __constructor__(this, roaming);
  }
}

class ent.roaming.CritterBehavior extends ent.roaming.DefaultBehavior {
  var jumpAttackDist: Int;
  var jumpMoveSpeed: Int;

  static function __constructor__(roaming: ent.roaming.CritterBehavior, _: ent.Roaming) {
    this.jumpMoveSpeed = 36;
    this.jumpAttackDist = 8;
    // __constructor__@28141
    __constructor__(this, roaming);
  }

  function canAttack(_: ent.UnitFps): Bool {
    // isValidTarget@28111
    if (!this.isValidTarget(u)) {
      return false;
    }
    // get_attackReady@28110
    if (this.get_attackReady()) {
      // isRangeAttack@28419
      if (this.isRangeAttack()) {
        return true;
      }
    }
    // canAttack@28114
    return this.canAttack(u);
  }

  function isRangeAttack(): Bool {
    // rawDistance@5420
    // rawDistance@5420
    return false;
  }

  function syncAnim() {
    if (this.jobKind.constructorIndex == 3) {
      // isRangeAttack@28419
      if (this.isRangeAttack()) {
        // closure : onAttackEnd@28117
        new dynobj@10325()["onEnd"] = this.onAttackEnd;
        // closure : <none>@28433
        new dynobj@10325()["allowBreak"] = () -> {
          return true;
        };
        // play@5437
        this.roaming.play("JumpAttack", new dynobj@10325());
      } else {
        // syncAnim@28116
        this.syncAnim();
      }
    } else {
      // syncAnim@28116
      this.syncAnim();
    }
  }

  function syncFx() {
    switch (this.jobKind.constructorIndex) {
      case 4:
        // loadCache@11798
        // fromPrefabRes@21634
        // playFx@5432
      case 5:
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = false;
        // playFx@5432
        while (this.roaming.obj.children(null, null).length > 0) {
          if (this.roaming.obj.children(null, null).length <= 0) {
            var m = null;
          }
          m = this.roaming.obj.children(null, null).array[0];
          0++;
          if (m.name == "Mat_Critter") {
            // closure : <none>@28434
            // wait@10277
            $Game._inst.globalEvents.wait(0.2, m.<none>);
            break;
          }
        }
    }
  }

  function getMoveSpeed(): Float {
    if (this.roaming.currentAnim == "JumpAttack") {
      return this.jumpMoveSpeed;
    }
    // getMoveSpeed@28119
    return this.getMoveSpeed();
  }

  function getAnimSpeed(): Float {
    if (this.roaming.currentAnim != null) {
      if (this.roaming.currentAnim.length == 3) {
        // string_compare@2484
      }
    }
    if (string_compare(this.roaming.currentAnim.bytes, "Run", this.roaming.currentAnim.length) != 0) {
      if (this.roaming.currentAnim != null) {
        if (this.roaming.currentAnim.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.roaming.currentAnim.bytes, "Walk", this.roaming.currentAnim.length) != 0) {
      // getAnimSpeed@28120
      return this.getAnimSpeed();
      return 1.5;
    }
    return 1.5;
  }

  function updateAttack(_: Float) {
    // updateAttack@28136
    this.updateAttack(dt);
    // get_attackReady@28110
    if (this.get_attackReady()) {
      if (this.roaming.currentAnim == "JumpAttack") {
        // rawDistance@5420
        var anim = this.roaming.obj.currentAnimation;
        this.movementTarget = new h3d.VectorImpl@664(this.target.x, this.target.y, this.target.z);
      }
    }
  }

  function updateJob(_: Float) {
    // updateJob@28125
    this.updateJob(dt);
    if (this.jobKind == [unknown enum variant]) {
      if (this.roaming.currentAnim == "Idle") {
        // closure : <none>@28435
        new dynobj@10325()["onEnd"] = this.<none>;
        // closure : <none>@28436
        new dynobj@10325()["allowBreak"] = () -> {
          return true;
        };
        // play@5437
        this.roaming.play("IdleBreak", new dynobj@10325());
      }
    }
  }
}

static function <none>(): Bool {
  return true;
}

static function <none>(_: h3d.mat.Material) {
  // getShader@3478
  if (reg0.passes.getShader(h3d.shader.pbr.$PropsTexture) != null) {
    reg0.passes.getShader(h3d.shader.pbr.$PropsTexture).emissiveValue__ = 0;
  }
  while (reg0.passes.shaders != reg0.passes.parentShaders) {
    var sh = reg0.passes.shaders.s;
    // indexOf@5
    if (sh.<field7>().indexOf("EmissivePulse", null) != -1) {
      // removeShader@3476
      break;
    }
  }
}

static function <none>(_: ent.roaming.CritterBehavior) {
  // play@5437
  reg0.roaming.play("Idle", null);
}

static function <none>(): Bool {
  return true;
}

