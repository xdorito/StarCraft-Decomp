// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoSetup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoSetup;

  static function __constructor__(_: domkit.CompCorpoSetup) {
    // closure : <none>@21395
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoSetup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21396
    }
    // __constructor__@3837
    __constructor__(this, "corpo-setup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoSetup cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$CorpoSetup;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

