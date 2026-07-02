// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$MoveBuilding extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // __constructor__@22685
    __constructor__(this, inf);
    // alert@13736
    this.info = alert($Game._inst.ui, this.skill.kind, "ChooseTarget", null, null, [unknown enum variant]);
    // keep@13808
    this.info.keep();
  }
}

class ui.input.persona.MoveBuilding extends ui.input.persona.PersonaSkillInput {
  var currentTarget: ent.b.BaseBuilding;
  var hoverFx: gfx.FxHandler;
  var info: ui.win.OverlayAlert;

  static function __constructor__(inf: ui.input.persona.MoveBuilding, _: ui.SkillInfo) {
    // __constructor__@22685
    __constructor__(this, inf);
    // alert@13736
    this.info = alert($Game._inst.ui, this.skill.kind, "ChooseTarget", null, null, [unknown enum variant]);
    // keep@13808
    this.info.keep();
  }

  function allowInteract(_: ent.Entity): Bool {
    return false;
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // check@14
    var b = if (ent.b.$BaseBuilding.check(e)) {
      e;
    } else {
      null;
    };
    if (b == null) {
      return false;
    }
    return b.<field122>($Game._inst.me);
  }

  function setTarget(_: ent.Entity): Bool {
    if (this.currentTarget != e) {
      if (this.hoverFx != null) {
        // stop@6021
        this.hoverFx.stop();
        // canDelete@6024
        if (this.hoverFx.canDelete()) {
          // remove@6022
          this.hoverFx.remove(null);
        }
        // check@14
        if (ent.b.$BaseBuilding.check(this.currentTarget)) {
        }
        if (null != null) {
          // unlockBatch@5738
          null.unlockBatch();
        }
      }
      // check@14
      if (ent.b.$BaseBuilding.check(e)) {
      }
      this.currentTarget = null;
      if (this.currentTarget != null) {
        // lockBatch@5737
        this.currentTarget.lockBatch(false);
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        this.hoverFx = this.currentTarget.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Hover_Highlight.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
      }
    }
    return true;
  }

  function activate(): Bool {
    // activate@20564
    if (this.currentTarget == null) {
      return false;
    }
    if (!this.currentTarget.<field122>($Game._inst.me)) {
      return false;
    }
    // stop@13809
    this.info.stop();
    // check@14
    var building = if (ent.b.$BaseBuilding.check(this.currentTarget)) {
      this.currentTarget;
    } else {
      null;
    };
    var item = if (building.inf.id == null) {
      null;
    } else {
      // getCache@17608
      getCache(building.inf.id);
    };
    var placementInput = null;
    // hasTag@6651
    if (!item.hasTag("DepositExtractor")) {
      // hasTag@6651
    }
    if (item.hasTag("LiquidExtractor")) {
      placementInput = new ui.input.ExtractorPlacement@38283(this.skill, item);
    } else {
      // isType@6650
      if (item.isType("BaseBuilding")) {
        placementInput = new ui.input.persona.BuildingPlacement@38281(this.skill, item, null, null);
      }
    }
    if (placementInput != null) {
      new dynobj@10325()["loop"] = true;
      // closure capture
      <construct0>().0 = building;
      // closure capture
      <construct0>().1 = [missing expr];
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@42603
      $Game._inst.ctrl.debugBox(placementInput);
    }
    return true;
  }

  function doRemove() {
    // doRemove@22684
    this.doRemove();
    // stop@13809
    this.info.stop();
  }
}

static function <none>(_: other) {
  // unlockBatch@5738
  reg0.0.unlockBatch();
  // remove@6022
  reg0.1.remove(null);
  // stop@13809
  reg0.2.info.stop();
}

