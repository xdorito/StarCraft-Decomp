// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugTeleportTo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugTeleportTo;

  static function __constructor__(_: domkit.CompDebugTeleportTo) {
    // closure : <none>@22320
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugTeleportTo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22321
    }
    // __constructor__@3837
    __constructor__(this, "debug-teleport-to", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugTeleportTo cannot be constructed")
    }.<none>, domkit.$CompDebugTeleportFrame.inst);
    this.classValue = ui.win.debug.$DebugTeleportTo;
    this.parser = domkit.$CompDebugTeleportFrame.inst.parser;
  }
}

