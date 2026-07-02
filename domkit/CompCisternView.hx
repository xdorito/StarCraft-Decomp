// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCisternView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCisternView;

  static function __constructor__(_: domkit.CompCisternView) {
    // closure : <none>@20161
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCisternView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20162
    }
    // __constructor__@3837
    __constructor__(this, "cistern-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCisternView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$CisternView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

