// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBetaFeedback extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBetaFeedback;

  static function __constructor__(_: domkit.CompBetaFeedback) {
    // closure : <none>@19549
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBetaFeedback cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19550
    }
    // __constructor__@3837
    __constructor__(this, "beta-feedback", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBetaFeedback cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$BetaFeedback;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

