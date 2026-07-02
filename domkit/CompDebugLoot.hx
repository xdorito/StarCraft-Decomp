// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugLoot extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugLoot;

  static function __constructor__(_: domkit.CompDebugLoot) {
    // closure : <none>@22110
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugLoot cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22111
    }
    // __constructor__@3837
    __constructor__(this, "debug-loot", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugLoot cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugLoot;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

