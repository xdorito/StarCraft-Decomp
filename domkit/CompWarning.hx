// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompWarning extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompWarning;

  static function __constructor__(_: domkit.CompWarning) {
    // closure : <none>@27599
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWarning cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27600
    }
    // __constructor__@3837
    __constructor__(this, "warning", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWarning cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Warning;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

