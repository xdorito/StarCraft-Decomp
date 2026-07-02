// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectCusto extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectCusto;

  static function __constructor__(_: domkit.CompSelectCusto) {
    // closure : <none>@26760
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectCusto cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26761
    }
    // __constructor__@3837
    __constructor__(this, "select-custo", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectCusto cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$SelectCusto;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

