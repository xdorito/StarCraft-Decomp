// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRecipesList extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRecipesList;

  static function __constructor__(_: domkit.CompRecipesList) {
    // closure : <none>@26204
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.RecipesList@13697(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@26205
    }
    // __constructor__@3837
    __constructor__(this, "recipes-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.RecipesList@13697(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.comp.$RecipesList;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

