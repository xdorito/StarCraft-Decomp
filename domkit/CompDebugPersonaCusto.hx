// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugPersonaCusto extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugPersonaCusto;

  static function __constructor__(_: domkit.CompDebugPersonaCusto) {
    // closure : <none>@22192
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugPersonaCusto cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22193
    }
    // __constructor__@3837
    __constructor__(this, "debug-persona-custo", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugPersonaCusto cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugPersonaCusto;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

