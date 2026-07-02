// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompProductionBuildingView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompProductionBuildingView;

  static function __constructor__(_: domkit.CompProductionBuildingView) {
    // closure : <none>@23114
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompProductionBuildingView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23115
    }
    // __constructor__@3837
    __constructor__(this, "production-building-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompProductionBuildingView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$ProductionBuildingView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

