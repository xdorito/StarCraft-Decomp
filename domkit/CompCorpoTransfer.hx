// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoTransfer extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoTransfer;

  static function __constructor__(_: domkit.CompCorpoTransfer) {
    // closure : <none>@21422
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoTransfer cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21423
    }
    // __constructor__@3837
    __constructor__(this, "corpo-transfer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoTransfer cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$CorpoTransfer;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

