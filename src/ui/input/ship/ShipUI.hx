// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.ship.ShipUI {
  var game: Game;
  var ship: ent.Ship;
  var ctrl: ui.input.ship.ShipController;
  var targetWindow: ui.win.ship.TargetLock;
  var hostileWindow: ui.win.ship.HostileLock;
  var hostileDelay: Float;
  var currentRegions: hl.types.ArrayObj;
  var currentRegion: ent.b.Region;

  static function __constructor__(ctrl: ui.input.ship.ShipUI, _: ui.input.ship.ShipController) {
    // alloc_array@333
    // <none>@334
    this.currentRegions = <none>(alloc_array([missing expr], 0));
    this.ctrl = ctrl;
    this.game = $Game._inst;
  }

  function showTargetWindow(_: ent.Unit) {
    // removeTargetWindow@13621
    this.removeTargetWindow();
    // closure capture
    <construct0>().0 = u;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42645
    // wait@10277
    this.game.globalEvents.wait(0, (_: other) -> {
      reg0.1.targetWindow = new ui.win.ship.TargetLock@2291(reg0.0);
    });
  }

  function removeTargetWindow() {
    if (this.targetWindow != null) {
      if (this.targetWindow != null) {
        if (this.targetWindow.parent != null) {
          this.targetWindow.parent.visible(this.targetWindow);
        }
      }
      this.targetWindow = null;
    }
  }

  function showHostileApproachWarning() {
    // closure : <none>@42646
    // wait@10277
    this.game.globalEvents.wait(0, this.<none>);
  }

  function isValidTarget(_: ent.Unit): Bool {
    if (u != this.ship) {
    }
    if (u.hull > 0) {
    }
    return false;
  }

  function updateRegions() {
    // closure : <none>@42647
    if (this.<none> == null) {
    } else {
      // closure : <none>@42648
    }
    // sort@68
    this.currentRegions.sort(this.<none>.<none>);
    var r = if (this.currentRegions.length <= 0) {
      null;
    } else {
      this.currentRegions.array[0];
    };
    if (r == this.currentRegion) {
      return;
    }
    if (r == null) {
      // clearRegion@13791
      this.game.ui.alerts.clearRegion();
    } else {
      // setRegion@13789
      this.game.ui.alerts.setRegion(r.inf.name, r.inf.visual.color);
    }
    this.currentRegion = r;
  }

  function update(_: Float) {
    if (this.hostileWindow != null) {
      this.hostileDelay = this.hostileDelay - dt;
      if (this.hostileWindow != null) {
        if (this.hostileWindow.parent != null) {
          this.hostileWindow.parent.visible(this.hostileWindow);
        }
      }
      this.hostileWindow = null;
    }
    // updateRegions@13624
    this.updateRegions();
    // isDown@15802
    if (isDown(17)) {
      // isPressed@15801
      if (isPressed(84)) {
        this.ctrl.cam.focusTarget = !this.ctrl.cam.focusTarget;
      }
    }
  }
}

class ui.input.ship.$ShipUI extends hl.Class {

  dynamic function __constructor__(_: ui.input.ship.ShipController) {
    // alloc_array@333
    // <none>@334
    this.currentRegions = <none>(alloc_array([missing expr], 0));
    this.ctrl = ctrl;
    this.game = $Game._inst;
  }
}

static function <none>(_: other) {
  reg0.1.targetWindow = new ui.win.ship.TargetLock@2291(reg0.0);
}

static function <none>(_: ui.input.ship.ShipUI) {
  if (reg0.hostileWindow == null) {
    reg0.hostileWindow = new ui.win.ship.HostileLock@2293();
  }
  reg0.hostileDelay = 5;
}

static function <none>(r1: ui.input.ship.ShipUI, r2: ent.b.Region, _: ent.b.Region): Int {
  // rawDistanceSq@5421
  // rawDistanceSq@5421
  // dyn_compare@16406
  return dyn_compare(r2.rawDistanceSq(r1.game.me.currentShip), reg2.rawDistanceSq(r1.game.me.currentShip));
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

