// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.editor.$QuickTool extends hl.Class {

  dynamic function __constructor__(onEnter: hrt.prefab.EditContext2, onQuit: Function, update: Function, _: Function) {
    if (this.customOnEnter == null) {
      // closure : customOnEnter@31631
      this.customOnEnter = this.customOnEnter;
    }
    if (this.customOnQuit == null) {
      // closure : customOnQuit@31632
      this.customOnQuit = this.customOnQuit;
    }
    if (this.customUpdate == null) {
      // closure : customUpdate@31633
      this.customUpdate = this.customUpdate;
    }
    // __constructor__@13414
    __constructor__(this, ctx);
    if (onEnter != null) {
      this.customOnEnter = onEnter;
    }
    if (onQuit != null) {
      this.customOnQuit = onQuit;
    }
    if (update != null) {
      this.customUpdate = update;
    }
  }
}

class hrt.prefab.editor.QuickTool extends hrt.prefab.editor.Tool {

  dynamic function customOnEnter() {}

  dynamic function customOnQuit() {}

  dynamic function customUpdate(_: Float) {}

  static function __constructor__(ctx: hrt.prefab.editor.QuickTool, onEnter: hrt.prefab.EditContext2, onQuit: Function, update: Function, _: Function) {
    if (this.customOnEnter == null) {
      // closure : customOnEnter@31631
      this.customOnEnter = this.customOnEnter;
    }
    if (this.customOnQuit == null) {
      // closure : customOnQuit@31632
      this.customOnQuit = this.customOnQuit;
    }
    if (this.customUpdate == null) {
      // closure : customUpdate@31633
      this.customUpdate = this.customUpdate;
    }
    // __constructor__@13414
    __constructor__(this, ctx);
    if (onEnter != null) {
      this.customOnEnter = onEnter;
    }
    if (onQuit != null) {
      this.customOnQuit = onQuit;
    }
    if (update != null) {
      this.customUpdate = update;
    }
  }

  function onEnter() {
    this.customOnEnter();
  }

  function onQuit() {
    this.customOnQuit();
  }

  function update(_: Float) {
    this.customUpdate(dt);
  }
}

