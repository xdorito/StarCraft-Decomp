// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$TargetSkillInput extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    this.deactivateWhenNotFacingTarget = false;
    // __constructor__@20568
    __constructor__(this, skill);
  }
}

class ui.input.TargetSkillInput extends ui.input.SkillInput {
  var deactivateWhenNotFacingTarget: Bool;
  var _target: ent.Entity;
  var _prevTarget: ent.Entity;

  static function __constructor__(skill: ui.input.TargetSkillInput, _: ui.SkillInfo) {
    this.deactivateWhenNotFacingTarget = false;
    // __constructor__@20568
    __constructor__(this, skill);
  }

  function get_target(): ent.Entity {
    try {
      return this._target;
    }
    if (true) {
      return null;
    }
    throw [missing expr]
  }

  function get_prevTarget(): ent.Entity {
    try {
      return this._prevTarget;
    }
    if (true) {
      return null;
    }
    throw [missing expr]
  }

  function activate(): Bool {
    // activate@20564
    if (!this.activate()) {
      return false;
    }
    // isMouseCaptured@13184
    if (!$Game._inst.ctrl.isMouseCaptured()) {
      return false;
    }
    return true;
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if (this.deactivateWhenNotFacingTarget) {
      if (this.active) {
        if (this._target != null) {
          var ctrl = if ($Game._inst.me.currentShip != null) {
            $Game._inst.me.currentShip;
          } else {
            $Game._inst.me.persona;
          };
          var forward.x = ctrl.rotateX;
          var forward.y = ctrl.rotateY;
          var forward.z = ctrl.rotateZ;
          var _this.x = this._target.x - ctrl.x;
          var _this.y = this._target.y - ctrl.y;
          var _this.z = this._target.z - ctrl.z;
        } else {
          // math_sqrt@15808
        }
        _this.x = _this.x * 1 / math_sqrt(0);
        _this.y = _this.y * 1 / math_sqrt(0);
        _this.z = _this.z * 1 / math_sqrt(0);
        this.deactivate();
      }
    }
  }

  function setTarget(_: ent.Entity): Bool {
    this._target = e;
    if (this._target != null) {
      if (!this.canTarget(e)) {
        this._target = null;
        return false;
      }
    }
    if (this._target != null) {
      if (this._prevTarget != null) {
        if (this._prevTarget != this._target) {
          this._prevTarget = this._target;
        }
      }
    }
    if (this._target != null) {
    }
    return false;
  }

  function canTarget(_: ent.Entity): Bool {
    return false;
  }
}

