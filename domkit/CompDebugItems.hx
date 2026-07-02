// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugItems extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugItems;

  static function __constructor__(_: domkit.CompDebugItems) {
    // closure : <none>@22001
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugItems cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22002
    }
    // __constructor__@3837
    __constructor__(this, "debug-items", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugItems cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugItems;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

