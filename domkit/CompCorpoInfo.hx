// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoInfo;

  static function __constructor__(_: domkit.CompCorpoInfo) {
    // closure : <none>@21095
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoInfo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21096
    }
    // __constructor__@3837
    __constructor__(this, "corpo-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoInfo cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$CorpoInfo;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

