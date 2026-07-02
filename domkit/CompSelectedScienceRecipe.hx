// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectedScienceRecipe extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectedScienceRecipe;

  static function __constructor__(_: domkit.CompSelectedScienceRecipe) {
    // closure : <none>@26820
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.SelectedScienceRecipe@18071(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26821
    }
    // __constructor__@3837
    __constructor__(this, "selected-science-recipe", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.SelectedScienceRecipe@18071(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$SelectedScienceRecipe;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

