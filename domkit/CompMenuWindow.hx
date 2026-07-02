// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMenuWindow extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMenuWindow;

  static function __constructor__(_: domkit.CompMenuWindow) {
    // closure : <none>@21089
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMenuWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21090
    }
    // __constructor__@3837
    __constructor__(this, "menu-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMenuWindow cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$MenuWindow;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

