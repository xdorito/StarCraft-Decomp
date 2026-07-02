// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCustomSelection extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCustomSelection;

  static function __constructor__(_: domkit.CompCustomSelection) {
    // closure : <none>@21730
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.CustomSelection@2925(parent);
    } == null) {
    } else {
      // closure : <none>@21731
    }
    // __constructor__@3837
    __constructor__(this, "custom-selection", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.CustomSelection@2925(parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$CustomSelection;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

