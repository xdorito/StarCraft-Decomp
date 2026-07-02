// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShopCategories extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShopCategories;

  static function __constructor__(_: domkit.CompShopCategories) {
    // closure : <none>@26870
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShopCategories@18923(parent);
    } == null) {
    } else {
      // closure : <none>@26871
    }
    // __constructor__@3837
    __constructor__(this, "shop-categories", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShopCategories@18923(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ShopCategories;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

