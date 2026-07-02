// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$LockedInput extends hl.Class {

  dynamic function __constructor__(_: other) {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = false;
    this.skillsVisibility = [unknown enum variant];
    this.autoStop = false;
    this.cancelOnMove = false;
    this.cameraMode = camera;
  }
}

class ui.input.LockedInput extends ui.input.Input {

  static function __constructor__(camera: ui.input.LockedInput, _: other) {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = false;
    this.skillsVisibility = [unknown enum variant];
    this.autoStop = false;
    this.cancelOnMove = false;
    this.cameraMode = camera;
  }

  function tryCancel(): Bool {
    return false;
  }
}

