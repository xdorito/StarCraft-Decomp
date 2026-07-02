// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBatchHeader extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBatchHeader;

  static function __constructor__(_: domkit.CompBatchHeader) {
    // closure : <none>@18991
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchHeader@2375(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@18992
    }
    // __constructor__@3837
    __constructor__(this, "batch-header", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchHeader@2375(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$BatchHeader;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

