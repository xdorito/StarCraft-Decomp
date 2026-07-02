// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugDockingPath extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugDockingPath;

  static function __constructor__(_: domkit.CompDebugDockingPath) {
    // closure : <none>@21791
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugDockingPath cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21792
    }
    // __constructor__@3837
    __constructor__(this, "debug-docking-path", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugDockingPath cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugDockingPath;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

