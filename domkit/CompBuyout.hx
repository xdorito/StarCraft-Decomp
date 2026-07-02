// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBuyout extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBuyout;

  static function __constructor__(_: domkit.CompBuyout) {
    // closure : <none>@19833
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuyout cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19834
    }
    // __constructor__@3837
    __constructor__(this, "buyout", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuyout cannot be constructed")
    }.<none>, domkit.$CompTrade.inst);
    this.classValue = ui.win.elt.$Buyout;
    this.parser = domkit.$CompTrade.inst.parser;
  }
}

