// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemCategories extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemCategories;

  static function __constructor__(_: domkit.CompItemCategories) {
    // closure : <none>@24329
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemCategories@13699(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24330
    }
    // __constructor__@3837
    __constructor__(this, "item-categories", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemCategories@13699(args.array(0), parent);
    }.<none>, domkit.$CompFilterCategories.inst);
    this.classValue = ui.comp.$ItemCategories;
    this.parser = domkit.$CompFilterCategories.inst.parser;
  }
}

