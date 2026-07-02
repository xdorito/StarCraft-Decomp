// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.FluidGatherView extends ui.Window {
  var geyser: ent.PlanetResource;
  var underwater: Bool;
  var appear: Float;
  var geyserCont: h2d.Flow;
  var resHud: ui.comp.hud.ResourceHud;
  var info: ui.comp.FmtText;
  var tankProgress: ui.comp.ProgressBar;
  static var ref: domkit.CompFluidGatherView;

  static function __constructor__(_: ui.win.ship.FluidGatherView) {
    // __constructor__@10257
    __constructor__(this);
    // setSkill@8369
    this.resHud.setSkill("FluidGather");
    // set_visible@3102
    // get@532
    // set_suffix@8680
    // set_visible@3102
  }

  function pollGeyser(): ent.PlanetResource {
    // get_game@8357
    if (reg1.get_game().me.currentShip == null) {
      return null;
    }
    // get_game@8357
    // closure : <none>@23484
    if ((r: ent.PlanetResource) -> {
      // isType@8195
      return r.isType(5);
    } == null) {
    } else {
      // closure : <none>@23485
    }
    // getEntities@4954
    var nearbyGeysers = reg1.get_game().getEntities(ent.$PlanetResource, (r: ent.PlanetResource) -> {
      // isType@8195
      return r.isType(5);
    }.<none>, null);
    var res = null;
    while (nearbyGeysers.length > 0) {
      if (nearbyGeysers.length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(nearbyGeysers.array[0])) {
          continue;
        }
      }
      // get_game@8357
      // rawDistanceSq@5421
    }
    if (nearbyGeysers.array[0] != null) {
      // isEmpty@8191
      if (!nearbyGeysers.array[0].isEmpty()) {
        // get_game@8357
        // isInGeyserGatherArea@8201
        if (nearbyGeysers.array[0].isInGeyserGatherArea(reg1.get_game().me.currentShip, null, null)) {
          return nearbyGeysers.array[0];
        }
      }
    }
    return null;
  }

  function isUnderwater(): Bool {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // get_game@8357
      if (this.get_game().me.currentShip.planet != null) {
      }
      if (!this.get_game().me.currentShip.planet.<field92>()) {
      }
    }
    if (false) {
      // get_game@8357
      // get_game@8357
      // isUnderwater@23398
      return isUnderwater(new h3d.VectorImpl@664(this.get_game().me.currentShip.x, this.get_game().me.currentShip.y, this.get_game().me.currentShip.z), this.get_game().me.currentShip.planet, null);
    }
    return false;
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // get_game@8357
    var ship = this.get_game().me.currentShip;
    var prevGeyser = this.geyser;
    // pollGeyser@13820
    this.geyser = this.pollGeyser();
    if (prevGeyser == null) {
      if (this.geyser != null) {
        // get_game@8357
        // getCount@8197
        // get_maxCount@8149
        // updateProgress@8370
        this.resHud.updateProgress(this.geyser.getCount(this.get_game().me) / this.geyser.get_maxCount());
        // findTankToFill@10619
        var tank = ship.systems.findTankToFill(this.geyser.inf.props.geyser.fluid);
        if (tank != null) {
          // set_max@8688
          // set_value@8689
        }
      }
    }
    var prevUnderwater = this.underwater;
    // isUnderwater@13821
    this.underwater = this.isUnderwater();
    if (!prevUnderwater) {
      if (this.underwater) {
        // getWaterLiquid@7235
        // findTankToFill@10619
        tank = ship.systems.findTankToFill(ship.planet.getWaterLiquid());
        if (tank != null) {
          // set_max@8688
          // set_value@8689
        }
      }
    }
    if (this.geyser != null) {
      // get_game@8357
      // isResourceKindScanned@11360
    }
    var show = if (this.get_game().me.progress.isResourceKindScanned(this.geyser.<field86>())) {
      true;
    } else {
      false;
    };
    if (show) {
    }
    if (this.appear != 0) {
    }
    if (1 > 0) {
    }
    this.appear = this.appear + dt * 5 - dt * 5;
    if (this.underwater) {
      this.appear = 1;
    }
    this.alpha = this.appear;
    // getProperties@8284
    this.getProperties(this.windowContent).offsetY = 300 + this.appear * -225;
    // set_visible@10235
    if (this.visible) {
      // get_game@8357
      // getSkillKeyName@13874
      var skill = this.get_game().ui.skillBar.getSkillKeyName("FluidGather");
      // get_game@8357
      // isUsingSkill@13206
      var useSkill = this.get_game().ctrl.isUsingSkill("FluidGather", null);
      var infoTxt = "";
      if (this.geyser != null) {
        // setResource@8368
        this.resHud.setResource(this.geyser);
        infoTxt = if (useSkill) {
          if (this.geyser.isErupting) {
            if (this.geyser.inf.props.geyser.fluid == null) {
            } else {
              // getCache@17608
            }
            // formatItem@20770
            $Texts.fluid_gather_collecting_item({item: formatItem(getCache(this.geyser.inf.props.geyser.fluid))});
          } else {
            $Texts.fluid_gather_collecting_nothing;
          };
        } else {
          if (skill != null) {
            $Texts.fluid_gather_action({key: skill});
          } else {
            $Texts.fluid_gather_no_module;
          };
        };
      }
      // set_text@8414
      if (useSkill) {
        if (this.geyser == null) {
        }
      }
      if (this.underwater) {
      }
      // set_visible@3102
    } else {
      // setResource@8368
      this.resHud.setResource(null);
      // set_visible@3102
    }
  }

  function gather(tankQuantity: Float, tankCapacity: Int, geyserCount: Int, _: Int) {
    if (this.geyser != null) {
      if (this.resHud != null) {
        // get_maxCount@8149
        // updateProgress@8370
        this.resHud.updateProgress(geyserCount - amt / this.geyser.get_maxCount());
      }
    }
    // set_max@8688
    // set_value@8689
  }

  function init() {
    // init@10236
    this.init();
    this.geyserCont = null;
    this.resHud = null;
    this.info = null;
    this.tankProgress = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fluid-gather-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fluid-gather-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "geyser-cont";
    new dynobj@10325()["id"] = "geyser-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.geyserCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("resource-hud", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "resHud"});
    this.resHud = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "info";
    new dynobj@10325()["id"] = "info";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.info = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "tankProgress"});
    this.tankProgress = tmp.obj;
  }
}

class ui.win.ship.$FluidGatherView extends hl.Class {
  var ref: domkit.CompFluidGatherView;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // setSkill@8369
    this.resHud.setSkill("FluidGather");
    // set_visible@3102
    // get@532
    // set_suffix@8680
    // set_visible@3102
  }
}

static function <none>(r: ent.PlanetResource): Bool {
  // isType@8195
  return r.isType(5);
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

