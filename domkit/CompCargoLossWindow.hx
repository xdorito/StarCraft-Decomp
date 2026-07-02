// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCargoLossWindow extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCargoLossWindow;

  static function __constructor__(_: domkit.CompCargoLossWindow) {
    // closure : <none>@19998
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCargoLossWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19999
    }
    // __constructor__@3837
    __constructor__(this, "cargo-loss-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCargoLossWindow cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$CargoLossWindow;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

