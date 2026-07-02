// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompIntercom extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompIntercom;

  static function __constructor__(_: domkit.CompIntercom) {
    // closure : <none>@24326
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompIntercom cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24327
    }
    // __constructor__@3837
    __constructor__(this, "intercom", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompIntercom cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Intercom;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

