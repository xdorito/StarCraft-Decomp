// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompStateExchange extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompStateExchange;

  static function __constructor__(_: domkit.CompStateExchange) {
    // closure : <none>@27363
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompStateExchange cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27364
    }
    // __constructor__@3837
    __constructor__(this, "state-exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompStateExchange cannot be constructed")
    }.<none>, domkit.$CompExchange.inst);
    this.classValue = ui.win.$StateExchange;
    this.parser = domkit.$CompExchange.inst.parser;
  }
}

