// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGalaxy extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGalaxy;

  static function __constructor__(_: domkit.CompGalaxy) {
    // closure : <none>@23837
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxy cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23838
    }
    // __constructor__@3837
    __constructor__(this, "galaxy", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxy cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.galaxy.$Galaxy;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

