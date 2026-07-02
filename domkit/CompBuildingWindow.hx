// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBuildingWindow extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBuildingWindow;

  static function __constructor__(_: domkit.CompBuildingWindow) {
    // closure : <none>@19750
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuildingWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19751
    }
    // __constructor__@3837
    __constructor__(this, "building-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuildingWindow cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$BuildingWindow;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

