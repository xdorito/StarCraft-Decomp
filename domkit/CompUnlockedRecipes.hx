// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompUnlockedRecipes extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompUnlockedRecipes;

  static function __constructor__(_: domkit.CompUnlockedRecipes) {
    // closure : <none>@27493
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompUnlockedRecipes cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27494
    }
    // __constructor__@3837
    __constructor__(this, "unlocked-recipes", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompUnlockedRecipes cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$UnlockedRecipes;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

