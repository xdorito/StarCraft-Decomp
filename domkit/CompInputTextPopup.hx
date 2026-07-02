// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompInputTextPopup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompInputTextPopup;

  static function __constructor__(_: domkit.CompInputTextPopup) {
    // closure : <none>@24319
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompInputTextPopup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24320
    }
    // __constructor__@3837
    __constructor__(this, "input-text-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompInputTextPopup cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$InputTextPopup;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

