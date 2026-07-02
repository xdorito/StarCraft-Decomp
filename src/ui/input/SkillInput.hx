// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$SkillInput extends hl.Class {

  dynamic function getLocationFlag(): other {
    switch (persona.location.constructorIndex) {
      case 0:
        return null;
        return 1;
        return 0;
        var b = persona.location.0;
        // get@809
        var instanceInf = get(b.instanceType);
        switch (instanceInf.type) {
          case 0:
            return 1;
            return 2;
        }
    }
    return null;
  }

  dynamic function __constructor__(_: ui.SkillInfo) {
    this.skill = skill;
    // __constructor__@13505
    __constructor__(this);
    var hold = if (skill.inf.props.flags && 1 << 4 != 0) {
      true;
    } else {
      false;
    };
    this.alwaysActive = hold;
    this.autoStop = !hold;
    this.allowControl = hold;
    this.cancelOnMove = !hold;
    if ($Game._inst.me.currentShip != null) {
      // setActiveSkill@8970
      $Game._inst.me.currentShip.setActiveSkill(skill.kind);
    }
    // __add__@21
    // resolve@551
    this.sound = $Data.sound.resolve("Skill_Loop_" + skill.inf.id, true, null);
  }
}

class ui.input.SkillInput extends ui.input.Input {
  var skill: ui.SkillInfo;
  var sound: other;
  var sfx: shiro.audio.SoundObject;

  static function getLocationFlag(persona: ent.Persona): other {
    switch (persona.location.constructorIndex) {
      case 0:
        return null;
        return 1;
        return 0;
        var b = persona.location.0;
        // get@809
        var instanceInf = get(b.instanceType);
        switch (instanceInf.type) {
          case 0:
            return 1;
            return 2;
        }
    }
    return null;
  }

  static function __constructor__(skill: ui.input.SkillInput, _: ui.SkillInfo) {
    this.skill = skill;
    // __constructor__@13505
    __constructor__(this);
    var hold = if (skill.inf.props.flags && 1 << 4 != 0) {
      true;
    } else {
      false;
    };
    this.alwaysActive = hold;
    this.autoStop = !hold;
    this.allowControl = hold;
    this.cancelOnMove = !hold;
    if ($Game._inst.me.currentShip != null) {
      // setActiveSkill@8970
      $Game._inst.me.currentShip.setActiveSkill(skill.kind);
    }
    // __add__@21
    // resolve@551
    this.sound = $Data.sound.resolve("Skill_Loop_" + skill.inf.id, true, null);
  }

  function isSkill(_: <none>): Bool {
    if (this.skill.kind == k) {
    }
    return false;
  }

  function tryCancel(): Bool {
    // tryCancel@13500
    if (!this.tryCancel()) {
      return false;
    }
    if (this.skill.inf.props.flags && 1 << 4 != 0) {
      return false;
    }
    return true;
  }

  function checkCanUse(): other {
    if ($Game._inst.ctrl == $Game._inst.persoCtrl) {
      if ($Game._inst.me.persona.inHandItem != null) {
        if ($Game._inst.me.persona.inHandItem.constructorIndex == 1) {
          return InvalidAction("Persona", "HoldingSomething", null);
        }
      }
    }
    var allowedLocations = if (this.skill.inf.props != null) {
      this.skill.inf.props.allowedLocations;
    } else {
      null;
    };
    if (allowedLocations != null) {
      // getLocationFlag@20567
      var locationFlag = getLocationFlag($Game._inst.me.persona);
      if (locationFlag != null) {
      }
      if (allowedLocations && 1 << locationFlag == 0) {
        return InvalidAction("Persona", "NotAllowedLocation", null);
      }
    }
    if ($Game._inst.me.currentShip != null) {
      var ship = $Game._inst.me.currentShip;
      // hasEnoughPowerToActivate@20615
      if (!hasEnoughPowerToActivate(ship, this.skill.module, null)) {
        return InvalidAction("Ship", "NoPower", null);
      }
      // hasSkillOverheatFailure@10634
      if (ship.systems.hasSkillOverheatFailure(this.skill.kind)) {
        return InvalidAction("Ship", "Overheat", null);
      }
      // hasSkillFreezeFailure@10635
      if (ship.systems.hasSkillFreezeFailure()) {
        return InvalidAction("Ship", "Freeze", null);
      }
      if (this.skill.inf.props.flags && 1 << 11 != 0) {
        // isOverweight@9074
        if (ship.isOverweight()) {
          return InvalidAction("Travel", "Overweight", null);
        }
      }
    }
    return null;
  }

  function activate(): Bool {
    if (this.sound != null) {
      if (this.sfx == null) {
        if ($Game._inst.me.currentShip != null) {
        }
        this.sfx = $Game._inst.me.persona.<field80>(this.sound.id, null, null);
      }
    }
    var error = this.checkCanUse();
    if (error != null) {
      // formatError@19029
      // alertCustom@13737
      return false;
    }
    return true;
  }

  function onActivate(_: Bool) {
    var b = _tmp_b;
    if (this.sfx != null) {
      // setParam@8254
      this.sfx.setParam("Active", b);
    }
  }

  function doRemove() {
    // doRemove@13501
    this.doRemove();
    if ($Game._inst.me.currentShip != null) {
      if ($Game._inst.me.currentShip.activeSkill == this.skill.kind) {
        // setActiveSkill@8970
        $Game._inst.me.currentShip.setActiveSkill(null);
      }
    }
    if (this.sfx != null) {
      // remove@8245
      this.sfx.remove();
    }
  }
}

