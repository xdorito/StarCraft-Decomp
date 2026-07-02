// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.editor.Tool {
  var mouseSupport: Bool;
  var foreground: Bool;
  var enabled: Bool;
  var interactive: h2d.Interactive;
  var s3d: h3d.scene.Scene;
  var s2d: h2d.Scene;
  var ctx: hrt.prefab.EditContext2;
  var debugText: h2d.Text;

  static function __constructor__(ctx: hrt.prefab.editor.Tool, _: hrt.prefab.EditContext2) {
    this.foreground = true;
    this.mouseSupport = false;
    this.ctx = ctx;
  }

  function set_mouseSupport(_: Bool): Bool {
    this.mouseSupport = v;
    // syncInteractive@13412
    this.syncInteractive();
    return this.mouseSupport;
  }

  function enter() {
    if (this.foreground) {
      if (this.ctx.foregroundEditorTool != null) {
        // quit@13409
        this.ctx.foregroundEditorTool.quit();
      }
      this.ctx.foregroundEditorTool = this;
    } else {
      // contains@73
      if (this.ctx.otherEditorTools.contains(this)) {
        // quit@13409
        this.quit();
      }
      // push@64
    }
    this.enabled = true;
    // syncInteractive@13412
    this.syncInteractive();
    this.onEnter();
  }

  function onEnter() {
    this.debugText = new h2d.Text@1108(get(), [missing expr]);
    this.debugText.dropShadow = {alpha: 0.5, color: 0, dx: 1, dy: 1};
    // getClass@15771
    // getClassName@15770
  }

  function quit() {
    this.onQuit();
    this.enabled = false;
    // syncInteractive@13412
    this.syncInteractive();
    if (this.foreground) {
      if (this.ctx.foregroundEditorTool != this) {
        // thrown@23
        throw thrown("Trying to quit this tool while it was not the foreground tool of the editor")
      }
      this.ctx.foregroundEditorTool = null;
    } else {
      // remove@74
      var removed = this.ctx.otherEditorTools.remove(this);
      if (!removed) {
        // thrown@23
        throw thrown("Trying to quit this tool while it was not registered in the current context")
      }
    }
  }

  function onQuit() {
    if (this.debugText != null) {
      if (this.debugText.parent != null) {
        this.debugText.parent.visible(this.debugText);
      }
    }
  }

  function update(_: Float) {}

  function syncInteractive() {
    if (this.interactive != null) {
      if (this.interactive != null) {
        if (this.interactive.parent != null) {
          this.interactive.parent.visible(this.interactive);
        }
      }
    }
    this.interactive = null;
    if (this.mouseSupport) {
    }
    if (!this.enabled) {
      return;
    }
    this.interactive = new h2d.Interactive@1075(10000, 10000, [missing expr], null);
    this.postInitInteractive();
  }

  function postInitInteractive() {}
}

class hrt.prefab.editor.$Tool extends hl.Class {

  dynamic function __constructor__(_: hrt.prefab.EditContext2) {
    this.foreground = true;
    this.mouseSupport = false;
    this.ctx = ctx;
  }
}

