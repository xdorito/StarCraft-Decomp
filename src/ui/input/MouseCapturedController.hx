// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.MouseCapturedController extends ui.input.BaseController {
  var waitMouseClick: Bool;
  var autoReleaseMouse: Bool;
  var checkActiveMouse: Bool;

  static function __constructor__(_: ui.input.MouseCapturedController) {
    this.checkActiveMouse = true;
    this.autoReleaseMouse = true;
    this.waitMouseClick = false;
    // __constructor__@13214
    __constructor__(this);
  }

  function setCurrent() {
    // setCurrent@13172
    this.setCurrent();
    this.waitMouseClick = false;
    // captureMouse@13183
    this.captureMouse(null);
  }

  function onEvent(_: hxd.Event): Bool {
    if (this.waitMouseClick) {
      // isMouseCaptured@13184
      if (this.isMouseCaptured()) {
        this.waitMouseClick = false;
      }
    }
    if (e.kind == [unknown enum variant]) {
      if (e.button == 0) {
        if (this.waitMouseClick) {
          // captureMouse@13183
          this.captureMouse(null);
          this.waitMouseClick = false;
          return true;
        }
      }
    }
    // onEvent@13193
    return this.onEvent(e);
  }

  function isActive(): Bool {
    // isActive@13190
    if (this.isActive()) {
      if (this.checkActiveMouse) {
        // isMouseCaptured@13184
      }
    }
    if (this.isMouseCaptured()) {
    }
    return false;
  }

  function update(_: Float) {
    // update@13200
    this.update(dt);
    var prevControl = this.currentInput.allowControl;
    this.currentInput.allowControl = true;
    this.checkActiveMouse = false;
    // isActive@13217
    var active = this.isActive();
    this.checkActiveMouse = true;
    this.currentInput.allowControl = prevControl;
    if (!active) {
      // isOfType@387
    }
    if (isOfType(this.currentInput, ui.input.$LockedInput)) {
      if (!this.waitMouseClick) {
        // captureMouse@13183
        this.captureMouse(null);
      }
    } else {
      if (this.autoReleaseMouse) {
        // captureMouse@13183
        this.captureMouse(false);
      }
    }
  }

  function releaseMouse() {
    // isActive@13217
    if (this.isActive()) {
      // canCancelCurrentInput@13192
      this.waitMouseClick = !this.canCancelCurrentInput();
      // captureMouse@13183
      this.captureMouse(false);
    }
  }

  function getInputDirection(): other {
    if (!this.waitMouseClick) {
      // isActive@13217
    }
    if (!this.isActive()) {
      return {dx: 0, dy: 0, dz: 0};
    }
    // getInputDirection@13188
    return this.getInputDirection();
  }
}

class ui.input.$MouseCapturedController extends hl.Class {

  dynamic function __constructor__() {
    this.checkActiveMouse = true;
    this.autoReleaseMouse = true;
    this.waitMouseClick = false;
    // __constructor__@13214
    __constructor__(this);
  }
}

