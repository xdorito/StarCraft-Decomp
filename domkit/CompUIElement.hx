// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompUIElement extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompUIElement;

  static function __constructor__(_: domkit.CompUIElement) {
    // closure : <none>@21728
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.UIElement@2913(parent);
    } == null) {
    } else {
      // closure : <none>@21729
    }
    // __constructor__@3837
    __constructor__(this, "u-i-element", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.UIElement@2913(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.$UIElement;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

