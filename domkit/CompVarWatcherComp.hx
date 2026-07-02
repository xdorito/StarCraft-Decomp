// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompVarWatcherComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompVarWatcherComp;

  static function __constructor__(_: domkit.CompVarWatcherComp) {
    // closure : <none>@27542
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherComp@2353(parent);
    } == null) {
    } else {
      // closure : <none>@27543
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-comp", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherComp@2353(parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

