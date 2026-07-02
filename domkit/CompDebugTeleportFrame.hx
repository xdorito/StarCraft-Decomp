// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugTeleportFrame extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugTeleportFrame;

  static function __constructor__(_: domkit.CompDebugTeleportFrame) {
    // closure : <none>@22311
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugTeleportFrame cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22312
    }
    // __constructor__@3837
    __constructor__(this, "debug-teleport-frame", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugTeleportFrame cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugTeleportFrame;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

