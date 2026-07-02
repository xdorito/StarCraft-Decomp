// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRecipesItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRecipesItem;

  static function __constructor__(_: domkit.CompRecipesItem) {
    // closure : <none>@26209
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesItem@18050(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26210
    }
    // __constructor__@3837
    __constructor__(this, "recipes-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesItem@18050(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$RecipesItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

