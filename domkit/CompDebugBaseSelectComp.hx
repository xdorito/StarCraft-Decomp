// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugBaseSelectComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugBaseSelectComp;

  static function __constructor__(_: domkit.CompDebugBaseSelectComp) {
    // closure : <none>@21758
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseSelectComp@2356(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@21759
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-select-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseSelectComp@2356(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseSelectComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

