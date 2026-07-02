// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDialog extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDialog;

  static function __constructor__(_: domkit.CompDialog) {
    // closure : <none>@22662
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22663
    }
    // __constructor__@3837
    __constructor__(this, "dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Dialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

