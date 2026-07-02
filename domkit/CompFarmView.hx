// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFarmView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFarmView;

  static function __constructor__(_: domkit.CompFarmView) {
    // closure : <none>@23260
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFarmView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23261
    }
    // __constructor__@3837
    __constructor__(this, "farm-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFarmView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$FarmView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

