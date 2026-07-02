// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoRankings extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoRankings;

  static function __constructor__(_: domkit.CompCorpoRankings) {
    // closure : <none>@21381
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoRankings cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21382
    }
    // __constructor__@3837
    __constructor__(this, "corpo-rankings", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoRankings cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$CorpoRankings;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

