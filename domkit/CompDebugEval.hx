// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugEval extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugEval;

  static function __constructor__(_: domkit.CompDebugEval) {
    // closure : <none>@21809
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugEval cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21810
    }
    // __constructor__@3837
    __constructor__(this, "debug-eval", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugEval cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugEval;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

