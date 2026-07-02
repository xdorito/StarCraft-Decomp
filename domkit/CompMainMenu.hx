// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMainMenu extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMainMenu;

  static function __constructor__(_: domkit.CompMainMenu) {
    // closure : <none>@24592
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMainMenu cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24593
    }
    // __constructor__@3837
    __constructor__(this, "main-menu", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMainMenu cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$MainMenu;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

