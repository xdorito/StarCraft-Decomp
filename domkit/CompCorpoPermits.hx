// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoPermits extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoPermits;

  static function __constructor__(_: domkit.CompCorpoPermits) {
    // closure : <none>@21350
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoPermits cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21351
    }
    // __constructor__@3837
    __constructor__(this, "corpo-permits", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoPermits cannot be constructed")
    }.<none>, domkit.$CompPermits.inst);
    this.classValue = ui.win.menu.$CorpoPermits;
    this.parser = domkit.$CompPermits.inst.parser;
  }
}

