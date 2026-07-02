// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTrade extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTrade;

  static function __constructor__(_: domkit.CompTrade) {
    // closure : <none>@19795
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTrade cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19796
    }
    // __constructor__@3837
    __constructor__(this, "trade", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTrade cannot be constructed")
    }.<none>, domkit.$CompExchange.inst);
    this.classValue = ui.win.$Trade;
    this.parser = domkit.$CompExchange.inst.parser;
  }
}

