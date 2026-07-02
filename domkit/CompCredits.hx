// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCredits extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCredits;

  static function __constructor__(_: domkit.CompCredits) {
    // closure : <none>@21699
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCredits cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21700
    }
    // __constructor__@3837
    __constructor__(this, "credits", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCredits cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$Credits;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

