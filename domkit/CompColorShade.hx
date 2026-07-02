// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompColorShade extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompColorShade;

  static function __constructor__(_: domkit.CompColorShade) {
    // closure : <none>@20271
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorShade@12601(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20272
    }
    // __constructor__@3837
    __constructor__(this, "color-shade", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorShade@12601(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ColorShade;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

