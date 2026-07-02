// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRecipesFilteredView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRecipesFilteredView;

  static function __constructor__(_: domkit.CompRecipesFilteredView) {
    // closure : <none>@26206
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesFilteredView@13698(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26207
    }
    // __constructor__@3837
    __constructor__(this, "recipes-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesFilteredView@13698(args.array(0), parent);
    }.<none>, domkit.$CompRecipesList.inst);
    this.classValue = ui.win.elt.$RecipesFilteredView;
    this.parser = domkit.$CompRecipesList.inst.parser;
  }
}

