// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCraftRecipe extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCraftRecipe;

  static function __constructor__(_: domkit.CompCraftRecipe) {
    // closure : <none>@21455
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftRecipe@13659(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@21456
    }
    // __constructor__@3837
    __constructor__(this, "craft-recipe", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftRecipe@13659(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$CraftRecipe;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@21457
    if ((o: ui.comp.CraftRecipe, v: Bool) -> {
      o.navigate = v;
    } == null) {
    } else {
      // closure : <none>@21458
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

