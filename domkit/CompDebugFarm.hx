// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugFarm extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugFarm;

  static function __constructor__(_: domkit.CompDebugFarm) {
    // closure : <none>@21994
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugFarm cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21995
    }
    // __constructor__@3837
    __constructor__(this, "debug-farm", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugFarm cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugFarm;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

