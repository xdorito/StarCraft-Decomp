// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugBaseInteractiveComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugBaseInteractiveComp;

  static function __constructor__(_: domkit.CompDebugBaseInteractiveComp) {
    // closure : <none>@21742
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInteractiveComp@2358(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21743
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-interactive-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInteractiveComp@2358(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseInteractiveComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

