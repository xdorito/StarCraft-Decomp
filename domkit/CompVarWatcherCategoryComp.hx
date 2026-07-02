// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompVarWatcherCategoryComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompVarWatcherCategoryComp;

  static function __constructor__(_: domkit.CompVarWatcherCategoryComp) {
    // closure : <none>@27538
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherCategoryComp@19606(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27539
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-category-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherCategoryComp@19606(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherCategoryComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

