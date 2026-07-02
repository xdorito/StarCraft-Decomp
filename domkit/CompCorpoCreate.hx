// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoCreate extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoCreate;

  static function __constructor__(_: domkit.CompCorpoCreate) {
    // closure : <none>@21086
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoCreate cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21087
    }
    // __constructor__@3837
    __constructor__(this, "corpo-create", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoCreate cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$CorpoCreate;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

