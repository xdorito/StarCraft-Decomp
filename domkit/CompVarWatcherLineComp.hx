// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompVarWatcherLineComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompVarWatcherLineComp;

  static function __constructor__(_: domkit.CompVarWatcherLineComp) {
    // closure : <none>@27550
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherLineComp@19613(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27551
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-line-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherLineComp@19613(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseInteractiveComp.inst);
    this.classValue = shiro.debug.$VarWatcherLineComp;
    this.parser = domkit.$CompDebugBaseInteractiveComp.inst.parser;
  }
}

