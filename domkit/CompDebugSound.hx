// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugSound extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugSound;

  static function __constructor__(_: domkit.CompDebugSound) {
    // closure : <none>@22242
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugSound cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22243
    }
    // __constructor__@3837
    __constructor__(this, "debug-sound", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugSound cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugSound;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

