// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShopCredits extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShopCredits;

  static function __constructor__(_: domkit.CompShopCredits) {
    // closure : <none>@26876
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShopCredits cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26877
    }
    // __constructor__@3837
    __constructor__(this, "shop-credits", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShopCredits cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$ShopCredits;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

