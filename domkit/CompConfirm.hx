// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompConfirm extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompConfirm;

  static function __constructor__(_: domkit.CompConfirm) {
    // closure : <none>@20671
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompConfirm cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20672
    }
    // __constructor__@3837
    __constructor__(this, "confirm", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompConfirm cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Confirm;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

