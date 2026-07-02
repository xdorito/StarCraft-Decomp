// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$Deploy extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // __constructor__@20568
    __constructor__(this, inf);
    var win = new ui.win.b.SelectDeployBuilding@18780();
    // closure : cancel@13499
    win.onClose = this.cancel;
    // closure : <none>@42412
    win.onSelect = this.<none>;
    this.selectWindow = win;
  }
}

class ui.input.Deploy extends ui.input.SkillInput {
  var selectWindow: ui.Window;

  static function __constructor__(inf: ui.input.Deploy, _: ui.SkillInfo) {
    // __constructor__@20568
    __constructor__(this, inf);
    var win = new ui.win.b.SelectDeployBuilding@18780();
    // closure : cancel@13499
    win.onClose = this.cancel;
    // closure : <none>@42412
    win.onSelect = this.<none>;
    this.selectWindow = win;
  }

  function doRemove() {
    // doRemove@20566
    this.doRemove();
    // closure : <none>@42443
    this.selectWindow.onClose = () -> {
    };
    if (this.selectWindow != null) {
      if (this.selectWindow.parent != null) {
        this.selectWindow.parent.visible(this.selectWindow);
      }
    }
  }
}

static function <none>(it: ui.input.Deploy, opts: st.ItemBase, _: other) {
  // hasTag@6651
  if (!opts.hasTag("DepositExtractor")) {
    // hasTag@6651
  }
  if (opts.hasTag("LiquidExtractor")) {
    $Game._inst.ctrl.debugBox(new ui.input.ExtractorPlacement@38283(it.skill, opts));
  } else {
    // isType@6650
    if (opts.isType("BaseBuilding")) {
      if (reg2.forCorpo == null) {
      }
      $Game._inst.ctrl.debugBox(new ui.input.persona.BuildingPlacement@38281(it.skill, opts, reg2.forCorpo, null));
    }
  }
}

static function <none>() {}

