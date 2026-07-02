// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBatchInspectorComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBatchInspectorComp;

  static function __constructor__(_: domkit.CompBatchInspectorComp) {
    // closure : <none>@18993
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchInspectorComp@2373(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@18994
    }
    // __constructor__@3837
    __constructor__(this, "batch-inspector-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchInspectorComp@2373(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$BatchInspectorComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

