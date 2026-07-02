// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugResourceItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugResourceItem;

  static function __constructor__(_: domkit.CompDebugResourceItem) {
    // closure : <none>@22231
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugResourceItem@14052(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22232
    }
    // __constructor__@3837
    __constructor__(this, "debug-resource-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugResourceItem@14052(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugResourceItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

