// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugSpaceBaseContent extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugSpaceBaseContent;

  static function __constructor__(_: domkit.CompDebugSpaceBaseContent) {
    // closure : <none>@22269
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugSpaceBaseContent@14060(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22270
    }
    // __constructor__@3837
    __constructor__(this, "debug-space-base-content", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugSpaceBaseContent@14060(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugSpaceBaseContent;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

