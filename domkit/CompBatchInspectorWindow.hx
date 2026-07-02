// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBatchInspectorWindow extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBatchInspectorWindow;

  static function __constructor__(_: domkit.CompBatchInspectorWindow) {
    // closure : <none>@19000
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchInspectorWindow@2374(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19001
    }
    // __constructor__@3837
    __constructor__(this, "batch-inspector-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchInspectorWindow@2374(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$BatchInspectorWindow;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

