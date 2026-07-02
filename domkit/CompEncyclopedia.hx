// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEncyclopedia extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEncyclopedia;

  static function __constructor__(_: domkit.CompEncyclopedia) {
    // closure : <none>@22864
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEncyclopedia cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22865
    }
    // __constructor__@3837
    __constructor__(this, "encyclopedia", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEncyclopedia cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$Encyclopedia;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

