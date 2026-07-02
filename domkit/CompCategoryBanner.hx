// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCategoryBanner extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCategoryBanner;

  static function __constructor__(_: domkit.CompCategoryBanner) {
    // closure : <none>@20002
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CategoryBanner@12487(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20003
    }
    // __constructor__@3837
    __constructor__(this, "category-banner", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CategoryBanner@12487(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CategoryBanner;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

