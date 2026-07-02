// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompConnectingDialog extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompConnectingDialog;

  static function __constructor__(_: domkit.CompConnectingDialog) {
    // closure : <none>@20676
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompConnectingDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20677
    }
    // __constructor__@3837
    __constructor__(this, "connecting-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompConnectingDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$ConnectingDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

