// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugOptions extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugOptions;

  static function __constructor__(_: domkit.CompDebugOptions) {
    // closure : <none>@22121
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugOptions cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22122
    }
    // __constructor__@3837
    __constructor__(this, "debug-options", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugOptions cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugOptions;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

