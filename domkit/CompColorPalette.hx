// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompColorPalette extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompColorPalette;

  static function __constructor__(_: domkit.CompColorPalette) {
    // closure : <none>@20261
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.ColorPalette@2923(parent);
    } == null) {
    } else {
      // closure : <none>@20262
    }
    // __constructor__@3837
    __constructor__(this, "color-palette", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.ColorPalette@2923(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$ColorPalette;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

