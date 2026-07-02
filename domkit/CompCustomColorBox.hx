// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCustomColorBox extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCustomColorBox;

  static function __constructor__(_: domkit.CompCustomColorBox) {
    // closure : <none>@21708
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CustomColorBox@12602(parent);
    } == null) {
    } else {
      // closure : <none>@21709
    }
    // __constructor__@3837
    __constructor__(this, "custom-color-box", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CustomColorBox@12602(parent);
    }.<none>, domkit.$CompColorBox.inst);
    this.classValue = ui.comp.$CustomColorBox;
    this.parser = domkit.$CompColorBox.inst.parser;
  }
}

