// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGeneratorView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGeneratorView;

  static function __constructor__(_: domkit.CompGeneratorView) {
    // closure : <none>@24227
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGeneratorView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24228
    }
    // __constructor__@3837
    __constructor__(this, "generator-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGeneratorView cannot be constructed")
    }.<none>, domkit.$CompProductionBuildingView.inst);
    this.classValue = ui.win.b.$GeneratorView;
    this.parser = domkit.$CompProductionBuildingView.inst.parser;
  }
}

