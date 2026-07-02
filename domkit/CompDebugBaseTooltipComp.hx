// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugBaseTooltipComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugBaseTooltipComp;

  static function __constructor__(_: domkit.CompDebugBaseTooltipComp) {
    // closure : <none>@21761
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseTooltipComp@2367(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21762
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-tooltip-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseTooltipComp@2367(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompDebugBaseInteractiveComp.inst);
    this.classValue = shiro.debug.$DebugBaseTooltipComp;
    this.parser = domkit.$CompDebugBaseInteractiveComp.inst.parser;
  }
}

