// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompExchange extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompExchange;

  static function __constructor__(_: domkit.CompExchange) {
    // closure : <none>@19679
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompExchange cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19680
    }
    // __constructor__@3837
    __constructor__(this, "exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompExchange cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Exchange;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

