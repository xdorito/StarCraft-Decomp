// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompExtractorView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompExtractorView;

  static function __constructor__(_: domkit.CompExtractorView) {
    // closure : <none>@23184
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompExtractorView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23185
    }
    // __constructor__@3837
    __constructor__(this, "extractor-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompExtractorView cannot be constructed")
    }.<none>, domkit.$CompProductionBuildingView.inst);
    this.classValue = ui.win.b.$ExtractorView;
    this.parser = domkit.$CompProductionBuildingView.inst.parser;
  }
}

