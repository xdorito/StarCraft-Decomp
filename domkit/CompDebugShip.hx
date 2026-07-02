// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugShip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugShip;

  static function __constructor__(_: domkit.CompDebugShip) {
    // closure : <none>@22238
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugShip cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22239
    }
    // __constructor__@3837
    __constructor__(this, "debug-ship", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugShip cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugShip;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

