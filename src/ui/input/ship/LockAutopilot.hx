// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ui.input.ship.LockAutopilot>

class ui.input.ship.$LockAutopilot extends hl.Class {
  var DEBUG_NOCOLLIDE: Bool;

  dynamic function __constructor__(_: ent.Unit) {
    this.lastMaxSpeed = null;
    this.lastLockSpeed = null;
    this.prevPhase = [unknown enum variant];
    this.unit = unit;
    this.output = {maxSpeed: 0, pitch: 0, targetDir: null, yaw: 0};
    this.input = new dynobj@10325();
  }
}

