// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompVarWatcherEditCategoryComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompVarWatcherEditCategoryComp;

  static function __constructor__(_: domkit.CompVarWatcherEditCategoryComp) {
    // closure : <none>@27544
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherEditCategoryComp@2362(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27545
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-edit-category-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherEditCategoryComp@2362(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherEditCategoryComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

