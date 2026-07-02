// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugZone extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugZone;

  static function __constructor__(_: domkit.CompDebugZone) {
    // closure : <none>@22352
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugZone@14240(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22353
    }
    // __constructor__@3837
    __constructor__(this, "debug-zone", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugZone@14240(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugZone;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

