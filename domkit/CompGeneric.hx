// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGeneric extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGeneric;

  static function __constructor__(_: domkit.CompGeneric) {
    // closure : <none>@24233
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGeneric cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24234
    }
    // __constructor__@3837
    __constructor__(this, "generic", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGeneric cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Generic;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

