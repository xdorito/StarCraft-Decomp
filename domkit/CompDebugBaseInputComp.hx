// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugBaseInputComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugBaseInputComp;

  static function __constructor__(_: domkit.CompDebugBaseInputComp) {
    // closure : <none>@21755
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInputComp@2355(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@21756
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-input-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInputComp@2355(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseInputComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

