// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugBaseCheckboxComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugBaseCheckboxComp;

  static function __constructor__(_: domkit.CompDebugBaseCheckboxComp) {
    // closure : <none>@21744
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseCheckboxComp@2360(parent);
    } == null) {
    } else {
      // closure : <none>@21745
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-checkbox-comp", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseCheckboxComp@2360(parent);
    }.<none>, domkit.$CompDebugBaseInteractiveComp.inst);
    this.classValue = shiro.debug.$DebugBaseCheckboxComp;
    this.parser = domkit.$CompDebugBaseInteractiveComp.inst.parser;
  }
}

