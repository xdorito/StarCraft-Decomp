// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugStorage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugStorage;

  static function __constructor__(_: domkit.CompDebugStorage) {
    // closure : <none>@22301
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugStorage@10499(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22302
    }
    // __constructor__@3837
    __constructor__(this, "debug-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugStorage@10499(args.array(0), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.debug.$DebugStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

