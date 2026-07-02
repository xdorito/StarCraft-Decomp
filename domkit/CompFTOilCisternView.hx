// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFTOilCisternView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFTOilCisternView;

  static function __constructor__(_: domkit.CompFTOilCisternView) {
    // closure : <none>@23224
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFTOilCisternView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23225
    }
    // __constructor__@3837
    __constructor__(this, "f-t-oil-cistern-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFTOilCisternView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$FTOilCisternView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

