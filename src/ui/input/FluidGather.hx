// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$FluidGather extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // alloc_array@333
    // <none>@334
    this.tools = <none>(alloc_array([missing expr], 0));
    // __constructor__@20568
    __constructor__(this, skill);
    this.repeatable = true;
    if ($Game._inst.me.currentShip != null) {
      if (null == null) {
      } else {
        // closure : <none>@42501
      }
      // getExternalTools@8895
    }
    if (null != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.tools = <none>(alloc_array([missing expr], 0));
  }
}

class ui.input.FluidGather extends ui.input.SkillInput {
  var geyser: ent.PlanetResource;
  var tank: st.FluidTank;
  var gatherCommand: other;
  var startGeyserCount: Int;
  var cumulatedAmount: Float;
  var fillSound: shiro.audio.SoundObject;
  var tools: hl.types.ArrayObj;

  static function __constructor__(skill: ui.input.FluidGather, _: ui.SkillInfo) {
    // alloc_array@333
    // <none>@334
    this.tools = <none>(alloc_array([missing expr], 0));
    // __constructor__@20568
    __constructor__(this, skill);
    this.repeatable = true;
    if ($Game._inst.me.currentShip != null) {
      if (null == null) {
      } else {
        // closure : <none>@42501
      }
      // getExternalTools@8895
    }
    if (null != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.tools = <none>(alloc_array([missing expr], 0));
  }

  function isOverEnabled(_: ent.Entity): Bool {
    return false;
  }

  function allowInteract(_: ent.Entity): Bool {
    return false;
  }

  function checkCanUse(): other {
    // checkCanUse@20563
    var error = this.checkCanUse();
    if (error != null) {
      return error;
    }
    if ($Game._inst.me.currentShip.systems.tanks == null) {
      return InvalidAction("FluidGather", "NoFluidStorage", null);
    }
    return null;
  }

  function activate(): Bool {
    // activate@20564
    if (!this.activate()) {
      return false;
    }
    var view = $Game._inst.ui.fluidGatherView;
    if (view == null) {
      return false;
    }
    var fluid = null;
    this.geyser = view.geyser;
    if (this.geyser != null) {
      // isResourceKindScanned@11360
      if (!$Game._inst.me.progress.isResourceKindScanned(this.geyser.<field86>())) {
        // warnSkill@13740
        return false;
      }
      fluid = this.geyser.inf.props.geyser.fluid;
    } else {
      // isUnderwater@42500
      if (this.isUnderwater()) {
        // getWaterLiquid@7235
        fluid = $Game._inst.me.currentShip.planet.getWaterLiquid();
      }
    }
    if (fluid == null) {
      // warnSkill@13740
      return false;
    }
    // findTankToFill@10619
    this.tank = $Game._inst.me.currentShip.systems.findTankToFill(fluid);
    if (this.tank == null) {
      // warnSkill@13740
      return false;
    }
    if (this.geyser != null) {
      // getCount@8197
    }
    if (null != null) {
    }
    this.startGeyserCount = 0;
    // playSkillEffect@8971
    $Game._inst.me.currentShip.playSkillEffect(this.skill.kind);
    if (this.gatherCommand != null) {
      // stopCommand@4975
      $Game._inst.stopCommand(this.gatherCommand);
    }
    var delay = 0.2;
    // closure capture
    <construct0>().0 = delay;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42502
    // startCommand@4974
    this.gatherCommand = $Game._inst.startCommand((onEnd: other, _: Function) -> {
      reg1();
      if (!onEnd.1.active) {
        return;
      }
      // isAboveGeyser@42499
      var aboveGeyser = onEnd.1.isAboveGeyser();
      // isUnderwater@42500
      var underwater = onEnd.1.isUnderwater();
      if (!aboveGeyser) {
        if (!underwater) {
          return;
        }
      }
      if (aboveGeyser) {
        // closure : <none>@42503
        // gatherGeyser@9193
        gatherGeyser($Game._inst.me.currentShip, onEnd.0, onEnd.1.geyser.planet, onEnd.1.geyser.index, onEnd.1.skill.kind, (amt: other, _: Int) -> {
          if (reg1 > 0) {
            amt.1.cumulatedAmount = amt.1.cumulatedAmount + reg1;
          }
        });
      } else {
        if (underwater) {
          // closure : <none>@42504
          // gatherWater@9194
          gatherWater($Game._inst.me.currentShip, onEnd.0, $Game._inst.me.currentShip.planet, onEnd.1.skill.kind, (amt: other, _: Int) -> {
            if (reg1 > 0) {
              amt.1.cumulatedAmount = amt.1.cumulatedAmount + reg1;
            }
          });
        }
      }
    }, delay);
    return true;
  }

  function deactivate() {
    // deactivate@13494
    this.deactivate();
    // endSkillEffect@8972
    $Game._inst.me.currentShip.endSkillEffect(this.skill.kind);
    this.startGeyserCount = 0;
    this.cumulatedAmount = 0;
    if (this.gatherCommand != null) {
      // stopCommand@4975
      $Game._inst.stopCommand(this.gatherCommand);
      this.gatherCommand = null;
    }
    // removeFillSound@42498
    this.removeFillSound();
    while (this.tools.length > 0) {
      if (this.tools.length <= 0) {
        var t = null;
      }
      t = this.tools.array[0];
      0++;
      // toggleFx@28508
      t.toggleFx(false);
    }
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if (this.active) {
      // isAboveGeyser@42499
      if (!this.isAboveGeyser()) {
        // isUnderwater@42500
      }
      if (this.isUnderwater()) {
        // gather@13823
        gather($Game._inst.ui.fluidGatherView, this.cumulatedAmount, this.tank.quantity, this.tank.capacity, this.startGeyserCount);
        while (this.tools.length > 0) {
          if (this.tools.length <= 0) {
            var t = null;
          }
          t = this.tools.array[0];
          0++;
          // toggleFx@28508
          t.toggleFx(true);
        }
        if (this.fillSound == null) {
          // playSfx@13683
          this.fillSound = $Game._inst.ui.playSfx("UI_FluidGather_Progress", null);
        }
        var ratio = this.cumulatedAmount + this.tank.quantity / this.tank.capacity;
        // setParam@8254
        this.fillSound.setParam("Full", 1);
        // removeFillSound@42498
        this.removeFillSound();
      } else {
        // setParam@8254
        this.fillSound.setParam("Value", ratio);
        // setParam@8254
        this.fillSound.setParam("Full", 0);
      }
    } else {
      // removeFillSound@42498
      this.removeFillSound();
      while (this.tools.length > 0) {
        if (this.tools.length <= 0) {
          t = null;
        }
        t = this.tools.array[0];
        0++;
        // toggleFx@28508
        t.toggleFx(false);
      }
    }
  }

  function removeFillSound() {
    if (this.fillSound != null) {
      // remove@8245
      this.fillSound.remove();
      this.fillSound = null;
    }
  }

  function isAboveGeyser(): Bool {
    if (this.geyser != null) {
      // isEmpty@8191
      if (!this.geyser.isEmpty()) {
        // isInGeyserGatherArea@8201
      }
    }
    if (this.geyser.isInGeyserGatherArea($Game._inst.me.currentShip, true, true)) {
    }
    return false;
  }

  function isUnderwater(): Bool {
    if ($Game._inst.me.currentShip.planet != null) {
      if (!$Game._inst.me.currentShip.planet.<field92>()) {
        // isUnderwater@23398
        return isUnderwater(new h3d.VectorImpl@664($Game._inst.me.currentShip.x, $Game._inst.me.currentShip.y, $Game._inst.me.currentShip.z), $Game._inst.me.currentShip.planet, null);
      }
    }
    return false;
  }
}

static function <none>(_: Function, _: ent.ux.ExternalTool): Bool {
  return reg0(reg1);
}

static function <none>(amt: other, _: Int) {
  if (reg1 > 0) {
    amt.1.cumulatedAmount = amt.1.cumulatedAmount + reg1;
  }
}

static function <none>(amt: other, _: Int) {
  if (reg1 > 0) {
    amt.1.cumulatedAmount = amt.1.cumulatedAmount + reg1;
  }
}

static function <none>(onEnd: other, _: Function) {
  reg1();
  if (!onEnd.1.active) {
    return;
  }
  // isAboveGeyser@42499
  var aboveGeyser = onEnd.1.isAboveGeyser();
  // isUnderwater@42500
  var underwater = onEnd.1.isUnderwater();
  if (!aboveGeyser) {
    if (!underwater) {
      return;
    }
  }
  if (aboveGeyser) {
    // closure : <none>@42503
    // gatherGeyser@9193
    gatherGeyser($Game._inst.me.currentShip, onEnd.0, onEnd.1.geyser.planet, onEnd.1.geyser.index, onEnd.1.skill.kind, (amt: other, _: Int) -> {
      if (reg1 > 0) {
        amt.1.cumulatedAmount = amt.1.cumulatedAmount + reg1;
      }
    });
  } else {
    if (underwater) {
      // closure : <none>@42504
      // gatherWater@9194
      gatherWater($Game._inst.me.currentShip, onEnd.0, $Game._inst.me.currentShip.planet, onEnd.1.skill.kind, (amt: other, _: Int) -> {
        if (reg1 > 0) {
          amt.1.cumulatedAmount = amt.1.cumulatedAmount + reg1;
        }
      });
    }
  }
}

