// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTransferQuadrant extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTransferQuadrant;

  static function __constructor__(_: domkit.CompTransferQuadrant) {
    // closure : <none>@27482
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTransferQuadrant cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27483
    }
    // __constructor__@3837
    __constructor__(this, "transfer-quadrant", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTransferQuadrant cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$TransferQuadrant;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

