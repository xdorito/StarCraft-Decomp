// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMarketplace extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMarketplace;

  static function __constructor__(_: domkit.CompMarketplace) {
    // closure : <none>@24636
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMarketplace cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24637
    }
    // __constructor__@3837
    __constructor__(this, "marketplace", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMarketplace cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$Marketplace;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

