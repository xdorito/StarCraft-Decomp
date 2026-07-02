// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.FxManager extends lib.GameAccess {
  var allHandler: hl.types.ArrayObj;

  static function __constructor__(_: gfx.FxManager) {
    // alloc_array@333
    // <none>@334
    this.allHandler = <none>(alloc_array([missing expr], 0));
  }

  function register(_: gfx.FxHandler) {
    // push@64
  }

  function unregister(_: gfx.FxHandler) {
    // remove@74
  }

  function isRegistered(_: gfx.FxHandler): Bool {
    // contains@73
    return this.allHandler.contains(handler);
  }

  function getFxHandler(res: ent.Entity, _: other): gfx.FxHandler {
    while (this.allHandler.length > 0) {
      if (this.allHandler.length <= 0) {
      }
      0++;
      if (this.allHandler.array[0].ent == e) {
        // get_source@28722
        // get_source@28722
        if (get_source(this.allHandler.array[0].res) == get_source(res)) {
          break;
        }
      }
    }
    return this.allHandler.array[0];
  }

  function dispose() {
    var i = this.allHandler.length;
    while (i > 0) {
      reg4--;
      // pop@63
      var fx = this.allHandler.pop();
      // remove@6022
      fx.remove(true);
    }
  }

  function update(_: Float) {
    var i = this.allHandler.length;
    while (i > 0) {
      reg5--;
      if (this.allHandler.length <= reg5) {
        var hdlr = null;
      }
      hdlr = this.allHandler.array[reg5];
      // canDelete@6024
      if (hdlr.canDelete()) {
        // remove@6022
        hdlr.remove(null);
        continue;
      }
      // isInViewRange@5995
      var inViewDist = hdlr.isInViewRange();
      if (inViewDist) {
        if (hdlr.obj == null) {
          // load@5997
          hdlr.load();
        }
      }
      if (!inViewDist) {
        if (hdlr.obj != null) {
          // unload@5998
          hdlr.unload();
        }
      }
      // sync@6025
      hdlr.sync(null);
    }
  }
}

class gfx.$FxManager extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.allHandler = <none>(alloc_array([missing expr], 0));
  }
}

