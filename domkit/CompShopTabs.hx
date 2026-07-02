// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShopTabs extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShopTabs;

  static function __constructor__(_: domkit.CompShopTabs) {
    // closure : <none>@26889
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShopTabs@18939(parent);
    } == null) {
    } else {
      // closure : <none>@26890
    }
    // __constructor__@3837
    __constructor__(this, "shop-tabs", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShopTabs@18939(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ShopTabs;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

