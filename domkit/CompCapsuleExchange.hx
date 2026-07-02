// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCapsuleExchange extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCapsuleExchange;

  static function __constructor__(_: domkit.CompCapsuleExchange) {
    // closure : <none>@19978
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCapsuleExchange cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19979
    }
    // __constructor__@3837
    __constructor__(this, "capsule-exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCapsuleExchange cannot be constructed")
    }.<none>, domkit.$CompExchange.inst);
    this.classValue = ui.win.b.$CapsuleExchange;
    this.parser = domkit.$CompExchange.inst.parser;
  }
}

