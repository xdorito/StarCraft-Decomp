// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugSpaceBaseItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugSpaceBaseItem;

  static function __constructor__(_: domkit.CompDebugSpaceBaseItem) {
    // closure : <none>@22271
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugSpaceBaseItem@14064(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22272
    }
    // __constructor__@3837
    __constructor__(this, "debug-space-base-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugSpaceBaseItem@14064(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugSpaceBaseItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

