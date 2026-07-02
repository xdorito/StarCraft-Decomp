// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$Scene extends hl.Class {

  dynamic function __constructor__(createLightSystem: other, _: other) {
    if (createRenderer == null) {
    }
    if (createLightSystem == null) {
    }
    if (this.mark == null) {
      // closure : mark@3981
      this.mark = this.mark;
    }
    this.prevEngine = null;
    this.interactiveOffset = 0;
    // __constructor__@3962
    __constructor__(this, null);
    this.window = getInstance();
    // alloc_array@333
    // <none>@334
    this.eventListeners = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.hitInteractives = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.interactives = <none>(alloc_array([missing expr], 0));
    this.camera = new h3d.Camera@693(null, null, null, null, null, null);
    var engine = h3d.$Engine.CURRENT;
    if (engine != null) {
    }
    this.ctx = new h3d.scene.RenderContext@902(this);
    if (true) {
    }
    if (true) {
      this.lightSystem = h3d.mat.$MaterialSetup.current.displayName();
    }
  }
}

// <failed to decompile class h3d.scene.Scene>

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

