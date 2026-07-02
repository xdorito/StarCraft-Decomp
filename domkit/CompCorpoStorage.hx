// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoStorage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoStorage;

  static function __constructor__(_: domkit.CompCorpoStorage) {
    // closure : <none>@21409
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoStorage cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21410
    }
    // __constructor__@3837
    __constructor__(this, "corpo-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoStorage cannot be constructed")
    }.<none>, domkit.$CompTrade.inst);
    this.classValue = ui.win.elt.$CorpoStorage;
    this.parser = domkit.$CompTrade.inst.parser;
  }
}

