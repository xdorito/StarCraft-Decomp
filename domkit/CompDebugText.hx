// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugText extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugText;

  static function __constructor__(_: domkit.CompDebugText) {
    // closure : <none>@22322
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugText@11713(parent);
    } == null) {
    } else {
      // closure : <none>@22323
    }
    // __constructor__@3837
    __constructor__(this, "debug-text", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugText@11713(parent);
    }.<none>, domkit.$CompText.inst);
    this.classValue = shiro.debug.$DebugText;
    this.parser = domkit.$CompText.inst.parser;
  }
}

