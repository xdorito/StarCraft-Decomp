// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugCombats extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugCombats;

  static function __constructor__(_: domkit.CompDebugCombats) {
    // closure : <none>@21776
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugCombats cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21777
    }
    // __constructor__@3837
    __constructor__(this, "debug-combats", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugCombats cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugCombats;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

