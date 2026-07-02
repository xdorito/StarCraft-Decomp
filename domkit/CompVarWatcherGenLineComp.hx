// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompVarWatcherGenLineComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompVarWatcherGenLineComp;

  static function __constructor__(_: domkit.CompVarWatcherGenLineComp) {
    // closure : <none>@27548
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherGenLineComp@19612(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27549
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-gen-line-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherGenLineComp@19612(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherGenLineComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

