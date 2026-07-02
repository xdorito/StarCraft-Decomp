// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFactoryView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFactoryView;

  static function __constructor__(_: domkit.CompFactoryView) {
    // closure : <none>@23254
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFactoryView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23255
    }
    // __constructor__@3837
    __constructor__(this, "factory-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFactoryView cannot be constructed")
    }.<none>, domkit.$CompProductionBuildingView.inst);
    this.classValue = ui.win.b.$FactoryView;
    this.parser = domkit.$CompProductionBuildingView.inst.parser;
  }
}

