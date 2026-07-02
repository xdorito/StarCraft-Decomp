// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$PlantSeed extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    this.seed = null;
    // __constructor__@22685
    __constructor__(this, inf);
    this.cameraFollowMode = [unknown enum variant];
    this.interactionDistance = 2;
    // closure : setSeed@42629
    // closure : <none>@42631
    new dynobj@10325()["filter"] = this.<none>;
    this.selectWin = new ui.win.SelectItem@2941(this.setSeed, new dynobj@10325());
    // closure : <none>@42632
    this.selectWin.onClose = this.<none>;
    var toolObj = this.persona.inHandObj;
    if (toolObj != null) {
      this.muzzle = toolObj.cullingCollider("Muzzle");
    }
  }
}

class ui.input.persona.PlantSeed extends ui.input.persona.PersonaSkillInput {
  var selectWin: ui.Window;
  var seed: st.ItemBase;
  var targetPlot: ent.e.FarmPlot;
  var targetAlert: ui.win.OverlayAlert;
  var muzzle: h3d.scene.Object;

  static function __constructor__(inf: ui.input.persona.PlantSeed, _: ui.SkillInfo) {
    this.seed = null;
    // __constructor__@22685
    __constructor__(this, inf);
    this.cameraFollowMode = [unknown enum variant];
    this.interactionDistance = 2;
    // closure : setSeed@42629
    // closure : <none>@42631
    new dynobj@10325()["filter"] = this.<none>;
    this.selectWin = new ui.win.SelectItem@2941(this.setSeed, new dynobj@10325());
    // closure : <none>@42632
    this.selectWin.onClose = this.<none>;
    var toolObj = this.persona.inHandObj;
    if (toolObj != null) {
      this.muzzle = toolObj.cullingCollider("Muzzle");
    }
  }

  function isOverEnabled(_: ent.Entity): Bool {
    if (this.seed == null) {
      return false;
    }
    // check@14
    var plot = if (ent.e.$FarmPlot.check(e)) {
      e;
    } else {
      null;
    };
    if (plot != null) {
    }
    return false;
  }

  function setTarget(_: ent.Entity): Bool {
    if (this.targetPlot != null) {
      // togglePreview@28408
      this.targetPlot.togglePreview(false, this.seed);
    }
    if (this.targetPlot != e) {
      // check@14
      if (ent.e.$FarmPlot.check(e)) {
      }
      this.targetPlot = null;
    }
    if (this.seed != null) {
      if (this.targetPlot != null) {
        if (this.targetPlot.plant.id == "EmptyPlot") {
          // togglePreview@28408
          this.targetPlot.togglePreview(true, this.seed);
        }
      }
    }
    return true;
  }

  function activate(): Bool {
    // activate@20564
    if (this.targetPlot != null) {
    }
    if (this.targetPlot.plant.id != "EmptyPlot") {
      return false;
    }
    // plantSeed@28407
    this.targetPlot.plantSeed(this.seed);
    // togglePreview@28408
    this.targetPlot.togglePreview(false, this.seed);
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = false;
    new dynobj@10325()["follow"] = this.muzzle;
    // playFx@5432
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = false;
    // playFx@5432
    return true;
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if (this.seed != null) {
      // consumableCount@7141
      var count = $Game._inst.me.storage.consumableCount(this.seed);
      if (count == 0) {
        // cancel@13499
        this.cancel();
      }
    }
  }

  function doRemove() {
    // doRemove@22684
    this.doRemove();
    if (this.targetAlert != null) {
      // stop@13809
      this.targetAlert.stop();
    }
  }

  function setSeed(_: st.ItemBase) {
    this.seed = i;
    this.allowControl = true;
    // getKind@6667
    // toPlant@21912
    // alert@13736
    this.targetAlert = alert($Game._inst.ui, this.skill.kind, "ChooseTarget", {plant: toPlant(i.getKind()).name}, null, [unknown enum variant]);
    // keep@13808
    this.targetAlert.keep();
  }

  function isPlantSeedKnown(_: st.ItemBase): Bool {
    // hasCheat@6951
    if ($Game._inst.me.hasCheat([unknown enum variant])) {
      return true;
    }
    // getKind@6667
    // toPlant@21912
    var plant = toPlant(i.getKind());
    if (plant == null) {
      return false;
    }
    // isPlantKnown@11369
    return $Game._inst.me.progress.isPlantKnown(plant.id);
  }
}

static function <none>(i: ui.input.persona.PlantSeed, _: st.ItemBase): Bool {
  // hasTag@6651
  if (reg1.hasTag("FarmSeed")) {
    // getKind@6667
    if (reg1.getKind() == null) {
    } else {
      // getCache@17608
    }
    // isPlantSeedKnown@42630
    return i.isPlantSeedKnown(getCache(reg1.getKind()));
  }
  return false;
}

static function <none>(_: ui.input.persona.PlantSeed) {
  if (reg0.seed == null) {
    // cancel@13499
    reg0.cancel();
  }
}

