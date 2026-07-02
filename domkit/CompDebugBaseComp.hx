// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugBaseComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugBaseComp;

  static function __constructor__(_: domkit.CompDebugBaseComp) {
    // closure : <none>@18989
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseComp@2352(parent);
    } == null) {
    } else {
      // closure : <none>@18990
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-comp", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseComp@2352(parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = shiro.debug.$DebugBaseComp;
    this.parser = domkit.$CompFlow.inst.parser;
  }
}

