// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompKeyDialog extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompKeyDialog;

  static function __constructor__(_: domkit.CompKeyDialog) {
    // closure : <none>@24393
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompKeyDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24394
    }
    // __constructor__@3837
    __constructor__(this, "key-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompKeyDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$KeyDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

