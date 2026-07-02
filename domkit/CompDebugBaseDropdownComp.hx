// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugBaseDropdownComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugBaseDropdownComp;

  static function __constructor__(_: domkit.CompDebugBaseDropdownComp) {
    // closure : <none>@21747
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseDropdownComp@2357(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21748
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-dropdown-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseDropdownComp@2357(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseDropdownComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

