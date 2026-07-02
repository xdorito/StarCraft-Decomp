// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugBaseInputCheckboxComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugBaseInputCheckboxComp;

  static function __constructor__(_: domkit.CompDebugBaseInputCheckboxComp) {
    // closure : <none>@21749
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInputCheckboxComp@2359(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21750
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-input-checkbox-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInputCheckboxComp@2359(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseInputCheckboxComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

