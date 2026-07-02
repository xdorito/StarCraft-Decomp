// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugHelp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugHelp;

  static function __constructor__(_: domkit.CompDebugHelp) {
    // closure : <none>@21999
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugHelp cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22000
    }
    // __constructor__@3837
    __constructor__(this, "debug-help", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugHelp cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugHelp;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

