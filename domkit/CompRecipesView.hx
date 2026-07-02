// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRecipesView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRecipesView;

  static function __constructor__(_: domkit.CompRecipesView) {
    // closure : <none>@26241
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesView@18069(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26242
    }
    // __constructor__@3837
    __constructor__(this, "recipes-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesView@18069(args.array(0), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.elt.$RecipesView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

