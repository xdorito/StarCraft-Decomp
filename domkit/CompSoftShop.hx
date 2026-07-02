// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSoftShop extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSoftShop;

  static function __constructor__(_: domkit.CompSoftShop) {
    // closure : <none>@27098
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSoftShop cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27099
    }
    // __constructor__@3837
    __constructor__(this, "soft-shop", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSoftShop cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$SoftShop;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

