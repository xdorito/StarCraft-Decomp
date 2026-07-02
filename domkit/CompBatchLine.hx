// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBatchLine extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBatchLine;

  static function __constructor__(_: domkit.CompBatchLine) {
    // closure : <none>@19022
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchLine@11718(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19023
    }
    // __constructor__@3837
    __constructor__(this, "batch-line", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchLine@11718(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$BatchLine;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

