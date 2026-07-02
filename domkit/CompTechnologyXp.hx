// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTechnologyXp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTechnologyXp;

  static function __constructor__(_: domkit.CompTechnologyXp) {
    // closure : <none>@27413
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTechnologyXp cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27414
    }
    // __constructor__@3837
    __constructor__(this, "technology-xp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTechnologyXp cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$TechnologyXp;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

