// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompVarWatcherEditWatchComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompVarWatcherEditWatchComp;

  static function __constructor__(_: domkit.CompVarWatcherEditWatchComp) {
    // closure : <none>@27546
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherEditWatchComp@2354(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27547
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-edit-watch-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherEditWatchComp@2354(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherEditWatchComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

