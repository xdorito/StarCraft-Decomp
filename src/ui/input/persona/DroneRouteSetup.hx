// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$DroneRouteSetup extends hl.Class {

  dynamic function __constructor__(start: ui.SkillInfo, item: ent.b.BaseBuilding, isOutput: st.ItemBase, _: Bool) {
    // fromCharCode@15
    this.nbsp = fromCharCode(160);
    // alloc_array@333
    // <none>@334
    this.fxs = <none>(alloc_array([missing expr], 0));
    // __constructor__@22685
    __constructor__(this, inf);
    this.start = start;
    this.item = item;
    this.isOutput = isOutput;
    this.cameraFollowMode = [unknown enum variant];
    this.interactionDistance = $Const.PersonaSkillDroneRouteSetupInteractDistance;
    // getService@12765
    this.deployService = $Game._inst.state.getService(st.service.$Deploy);
    // alertCustom@13737
    this.errorAlert = alertCustom($Game._inst.ui, this.nbsp, null, null, [unknown enum variant]);
    // keep@13808
    this.errorAlert.keep();
    // alert@13736
    this.targetAlert = alert($Game._inst.ui, this.skill.kind, "ChooseTarget", null, null, [unknown enum variant]);
    // keep@13808
    this.targetAlert.keep();
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    var startFx = start.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Validity.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // setParameter@6019
    startFx.setParameter("validity", 0.5);
    // push@64
    // check@14
    if (ent.$SpaceBase.check(start.parentState)) {
    }
    if (null.buildings == null) {
    }
    while (null.buildings.array.length > 0) {
      reg47++;
      if (null.buildings.array.length <= 0) {
        var b = null;
      }
      b = null.buildings.array.array[0];
      if (b == start) {
        continue;
      }
      if (isOutput) {
        var from = start;
      }
      from = b;
      if (isOutput) {
        var to = from;
      }
      to = from;
      if (to.configFlags && 1 << 2 != 0) {
        // lockBatch@5737
        to.lockBatch(false);
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        var fx = to.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Validity.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        // push@64
        // checkAddDroneRoute@16927
        if (this.deployService.checkAddDroneRoute(from, to, item) == null) {
          // setParameter@6019
          fx.setParameter("validity", 1);
        }
        // setParameter@6019
        fx.setParameter("validity", 0);
      }
    }
  }
}

class ui.input.persona.DroneRouteSetup extends ui.input.persona.PersonaSkillInput {
  var start: ent.b.BaseBuilding;
  var item: st.ItemBase;
  var isOutput: Bool;
  var deployService: st.service.Deploy;
  var target: ent.b.BaseBuilding;
  var targetAlert: ui.win.OverlayAlert;
  var errorAlert: ui.win.OverlayAlert;
  var fxs: hl.types.ArrayObj;
  var nbsp: <none>;

  static function __constructor__(inf: ui.input.persona.DroneRouteSetup, start: ui.SkillInfo, item: ent.b.BaseBuilding, isOutput: st.ItemBase, _: Bool) {
    // fromCharCode@15
    this.nbsp = fromCharCode(160);
    // alloc_array@333
    // <none>@334
    this.fxs = <none>(alloc_array([missing expr], 0));
    // __constructor__@22685
    __constructor__(this, inf);
    this.start = start;
    this.item = item;
    this.isOutput = isOutput;
    this.cameraFollowMode = [unknown enum variant];
    this.interactionDistance = $Const.PersonaSkillDroneRouteSetupInteractDistance;
    // getService@12765
    this.deployService = $Game._inst.state.getService(st.service.$Deploy);
    // alertCustom@13737
    this.errorAlert = alertCustom($Game._inst.ui, this.nbsp, null, null, [unknown enum variant]);
    // keep@13808
    this.errorAlert.keep();
    // alert@13736
    this.targetAlert = alert($Game._inst.ui, this.skill.kind, "ChooseTarget", null, null, [unknown enum variant]);
    // keep@13808
    this.targetAlert.keep();
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    var startFx = start.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Validity.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // setParameter@6019
    startFx.setParameter("validity", 0.5);
    // push@64
    // check@14
    if (ent.$SpaceBase.check(start.parentState)) {
    }
    if (null.buildings == null) {
    }
    while (null.buildings.array.length > 0) {
      reg47++;
      if (null.buildings.array.length <= 0) {
        var b = null;
      }
      b = null.buildings.array.array[0];
      if (b == start) {
        continue;
      }
      if (isOutput) {
        var from = start;
      }
      from = b;
      if (isOutput) {
        var to = from;
      }
      to = from;
      if (to.configFlags && 1 << 2 != 0) {
        // lockBatch@5737
        to.lockBatch(false);
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        var fx = to.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Validity.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        // push@64
        // checkAddDroneRoute@16927
        if (this.deployService.checkAddDroneRoute(from, to, item) == null) {
          // setParameter@6019
          fx.setParameter("validity", 1);
        }
        // setParameter@6019
        fx.setParameter("validity", 0);
      }
    }
  }

  function get_inputBuilding(): ent.b.BaseBuilding {
    if (this.isOutput) {
      return this.start;
    }
    return this.target;
  }

  function get_outputBuilding(): ent.b.BaseBuilding {
    if (this.isOutput) {
      return this.target;
    }
    return this.start;
  }

  function activate(): Bool {
    if (this.isOutput) {
    }
    if (this.isOutput) {
    }
    // checkAddDroneRoute@16927
    var error = this.deployService.checkAddDroneRoute(this.target, this.start, this.item);
    if (error == null) {
      // setDronePath@22692
      this.setDronePath();
    }
    return true;
  }

  function setTarget(_: ent.Entity): Bool {
    // formatError@19029
    // set_text@8414
    // set_text@8414
    this.target = null;
    // check@14
    var b = if (ent.b.$BaseBuilding.check(e)) {
      e;
    } else {
      null;
    };
    if (b == null) {
      return false;
    }
    this.target = b;
    if (this.isOutput) {
    }
    if (this.isOutput) {
    }
    // checkAddDroneRoute@16927
    var error = this.deployService.checkAddDroneRoute(this.target, this.start, this.item);
    if (error != null) {
      // formatError@19029
      // set_text@8414
      // formatError@19029
      // set_text@8414
    } else {
      // getName@5656
      // formatError@19029
      // set_text@8414
    }
    return true;
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // check@14
    var b = if (ent.b.$BaseBuilding.check(e)) {
      e;
    } else {
      null;
    };
    if (b != null) {
      if (b.configFlags && 1 << 2 != 0) {
      }
    }
    if (b != this.start) {
    }
    return false;
  }

  function doRemove() {
    // doRemove@22684
    this.doRemove();
    // stop@13809
    this.targetAlert.stop();
    // stop@13809
    this.errorAlert.stop();
    while (this.fxs.length > 0) {
      if (this.fxs.length <= 0) {
        var fx = null;
      }
      fx = this.fxs.array[0];
      0++;
      // remove@6022
      fx.remove(null);
    }
    // check@14
    if (ent.$SpaceBase.check(this.start.parentState)) {
    }
    if (null.buildings == null) {
    }
    while (null.buildings.array.length > 0) {
      reg5++;
      if (null.buildings.array.length <= 0) {
        var b = null;
      }
      b = null.buildings.array.array[0];
      if (b == this.start) {
        continue;
      }
      if (b.configFlags && 1 << 2 != 0) {
        // unlockBatch@5738
        b.unlockBatch();
      }
    }
  }

  function setDronePath() {
    if (this.isOutput) {
    }
    if (this.isOutput) {
    }
    // closure : <none>@42580
    // addDroneRoute@16937
    addDroneRoute(this.deployService, this.target, this.start, this.item, (b: Bool) -> {
      if (b) {
        // playSfx@13683
      }
    });
    // cancel@13499
    this.cancel();
  }
}

static function <none>(b: Bool) {
  if (b) {
    // playSfx@13683
  }
}

