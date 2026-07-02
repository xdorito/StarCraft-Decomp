// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPathwayHolderView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPathwayHolderView;

  static function __constructor__(_: domkit.CompPathwayHolderView) {
    // closure : <none>@25768
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPathwayHolderView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25769
    }
    // __constructor__@3837
    __constructor__(this, "pathway-holder-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPathwayHolderView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$PathwayHolderView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

